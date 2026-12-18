import java.io.File
import java.io.RandomAccessFile
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.util.Properties

plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// ─── Version de l'application ───────────────────────────────────────────────
// À incrémenter ICI uniquement avant chaque nouvelle publication sur Google Play.
// (le champ « version » de pubspec.yaml est ignoré pour Android ; il reste la
// source de la version iOS)
val appVersionCode = 5       // doit être supérieur au dernier versionCode publié
val appVersionName = "1.0.0" // version visible par les utilisateurs

// ─── Signature release ──────────────────────────────────────────────────────
// android/key.properties (storePassword, keyPassword, keyAlias, storeFile) et la
// clé d'importation qu'il désigne (storeFile est relatif à android/app, ici
// ../app/upload-keystore.jks). Ces deux fichiers sont secrets : jamais dans Git
// (voir android/.gitignore). En garder une copie de sauvegarde : sans cette clé,
// plus aucune mise à jour ne peut être signée.
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.reader(Charsets.UTF_8).use { keystoreProperties.load(it) }
}
fun cleSignature(nom: String): String? = keystoreProperties.getProperty(nom)?.trim()?.takeIf { it.isNotEmpty() }

android {
    namespace = "com.docpatcare.doctor"
    // 37 : minimum exigé par flutter_local_notifications 23 et permission_handler_android
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // Requis par flutter_local_notifications
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Identifiant de l'application publié sur Google Play (ne plus le modifier après publication).
        applicationId = "com.docpatcare.doctor"
        minSdk = flutter.minSdkVersion
        // Google Play exige l'API 36 (Android 16) pour les nouvelles applis et mises à jour.
        targetSdk = 36
        versionCode = appVersionCode
        versionName = appVersionName
        multiDexEnabled = true

        ndk {
            // Architectures prises en charge par Flutter en release.
            abiFilters += listOf("armeabi-v7a", "arm64-v8a", "x86_64")
        }
    }

    signingConfigs {
        create("release") {
            keyAlias = cleSignature("keyAlias")
            keyPassword = cleSignature("keyPassword")
            storeFile = cleSignature("storeFile")?.let { file(it) }
            storePassword = cleSignature("storePassword")
        }
    }

    buildTypes {
        release {
            // Toujours la clé d'importation : un paquet signé avec la clé de debug
            // serait refusé par Google Play (voir le contrôle plus bas).
            signingConfig = signingConfigs.getByName("release")

            // Symboles de débogage natifs inclus dans l'AAB : la Play Console les lit
            // automatiquement (plus d'avertissement « fichier de symboles manquant »).
            ndk {
                debugSymbolLevel = "FULL"
            }
        }
    }

    // ─── Pages mémoire de 16 Ko (exigence Google Play, Android 15+) ─────────────
    // - Bibliothèques .so stockées NON compressées : AGP les aligne alors sur 16 Ko
    //   dans l'APK/AAB (zipalign -P 16).
    // - Les .so embarquées sont compatibles 16 Ko : moteur Flutter 3.44, Agora 4.6 / iris
    //   (agora_rtc_engine 6.6.4), jni (compilé avec le NDK 28 + « -z max-page-size=16384 »).
    // - La tâche « verifier16Ko » (en bas du fichier) revérifie chaque build release.
    packaging {
        jniLibs {
            useLegacyPackaging = false
        }
        resources {
            excludes += listOf(
                "META-INF/DEPENDENCIES",
                "META-INF/LICENSE",
                "META-INF/LICENSE.txt",
                "META-INF/license.txt",
                "META-INF/NOTICE",
                "META-INF/NOTICE.txt",
                "META-INF/notice.txt",
                "META-INF/ASL2.0",
            )
        }
    }

    // Lint « vital » désactivé pour la release : plusieurs plugins anciens
    // (flutter_app_badger, video_thumbnail…) font échouer lintVitalAnalyzeRelease.
    lint {
        checkReleaseBuilds = false
        abortOnError = false
    }

    bundle {
        abi {
            // Google Play ne livre à chaque appareil que les .so de son architecture.
            enableSplit = true
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

// ─── Contrôle de la signature release ────────────────────────────────────────
// Un build release (flutter build appbundle / apk --release) s'arrête avec un
// message clair si la signature est incomplète, au lieu d'un échec obscur ou
// d'un paquet que le Play Store refuserait. Les builds debug n'en ont pas besoin.
gradle.taskGraph.whenReady {
    val releaseDemande = allTasks.any { t ->
        t.project == project && Regex("(bundle|assemble|package|sign)Release.*").matches(t.name)
    }
    if (!releaseDemande) return@whenReady
    if (!keystorePropertiesFile.exists()) {
        throw GradleException("Signature release : fichier android/key.properties introuvable.")
    }
    val manquantes = listOf("storePassword", "keyPassword", "keyAlias", "storeFile").filter { cleSignature(it) == null }
    if (manquantes.isNotEmpty()) {
        throw GradleException(
            "Signature release : valeur(s) manquante(s) dans android/key.properties : ${manquantes.joinToString(", ")}.")
    }
    val cle = file(cleSignature("storeFile")!!)
    if (!cle.exists()) {
        throw GradleException("Signature release : clé introuvable : ${cle.absolutePath} (storeFile est relatif à android/app).")
    }
}

// ─── Contrôle automatique 16 Ko ──────────────────────────────────────────────
// Lancé après chaque « flutter build appbundle / apk --release ».
// Lit l'en-tête ELF de chaque bibliothèque 64 bits (arm64-v8a, x86_64) et vérifie que
// tous les segments PT_LOAD sont alignés sur au moins 16 Ko (16384 octets).
fun alignementMinLoad(fichier: File): Long {
    RandomAccessFile(fichier, "r").use { raf ->
        val entete = ByteArray(64)
        if (raf.read(entete) < 64) return -1L
        if (entete[0] != 0x7F.toByte() || entete[1] != 'E'.code.toByte() ||
            entete[2] != 'L'.code.toByte() || entete[3] != 'F'.code.toByte()) return -1L
        val est64 = entete[4].toInt() == 2
        val ordre = if (entete[5].toInt() == 1) ByteOrder.LITTLE_ENDIAN else ByteOrder.BIG_ENDIAN
        val buf = ByteBuffer.wrap(entete).order(ordre)
        val phOff = if (est64) buf.getLong(32) else (buf.getInt(28).toLong() and 0xFFFFFFFFL)
        val phEntSize = (if (est64) buf.getShort(54) else buf.getShort(42)).toInt() and 0xFFFF
        val phNum = (if (est64) buf.getShort(56) else buf.getShort(44)).toInt() and 0xFFFF
        var minimum = Long.MAX_VALUE
        val ph = ByteArray(phEntSize)
        for (i in 0 until phNum) {
            raf.seek(phOff + i.toLong() * phEntSize)
            raf.readFully(ph)
            val pb = ByteBuffer.wrap(ph).order(ordre)
            if (pb.getInt(0) == 1) { // PT_LOAD
                val align = if (est64) pb.getLong(48) else (pb.getInt(28).toLong() and 0xFFFFFFFFL)
                if (align < minimum) minimum = align
            }
        }
        return if (minimum == Long.MAX_VALUE) -1L else minimum
    }
}

val verifier16Ko = tasks.register("verifier16Ko") {
    group = "verification"
    description = "Vérifie l'alignement 16 Ko des bibliothèques natives 64 bits (release)."
    val dossierIntermediaires = layout.buildDirectory.dir("intermediates")
    doLast {
        val bibliotheques = dossierIntermediaires.get().asFile
            .walkTopDown()
            .filter { f ->
                val chemin = f.invariantSeparatorsPath
                f.isFile && f.name.endsWith(".so") &&
                    chemin.contains("/stripped_native_libs/") &&
                    chemin.contains("release", ignoreCase = true) &&
                    (chemin.contains("/arm64-v8a/") || chemin.contains("/x86_64/"))
            }
            .toList()
        val nonAlignees = bibliotheques.filter { val a = alignementMinLoad(it); a in 1 until 16384 }
        println("\n=== Vérification pages mémoire 16 Ko ===")
        println("Bibliothèques 64 bits contrôlées : ${bibliotheques.size}")
        if (nonAlignees.isEmpty()) {
            println("Compatible pages de 16 Ko : OUI\n")
        } else {
            nonAlignees.forEach { println("NON ALIGNÉE : ${it.parentFile.name}/${it.name} (${alignementMinLoad(it)} octets)") }
            throw GradleException(
                "${nonAlignees.size} bibliothèque(s) native(s) non alignée(s) sur 16 Ko : Google Play refusera l'AAB.")
        }
    }
}

tasks.matching { it.name == "bundleRelease" || it.name == "assembleRelease" }.configureEach {
    finalizedBy(verifier16Ko)
}
