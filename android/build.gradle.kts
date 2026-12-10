allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Valeurs lues par certains plugins (agora_rtc_engine, iris_method_channel) via
// rootProject.ext.compileSdkVersion ; sinon ils compilent en API 31, refusé par AndroidX.
extra["compileSdkVersion"] = 37
extra["targetSdkVersion"] = 36

subprojects {
    afterEvaluate {
        if (!plugins.hasPlugin("com.android.library")) return@afterEvaluate
        val android = extensions.findByName("android") ?: return@afterEvaluate
        // Namespace obligatoire depuis AGP 8 pour les anciens plugins qui n'en déclarent pas.
        val namespace = android.withGroovyBuilder { getProperty("namespace") } as String?
        if (namespace.isNullOrEmpty()) {
            android.withGroovyBuilder { setProperty("namespace", project.group.toString()) }
        }
        // Plusieurs plugins compilent encore contre une API ancienne (31 à 35) alors que
        // leurs dépendances AndroidX exigent 34+ (erreur checkDebugAarMetadata).
        // On aligne tous les plugins sur la même API de compilation que l'application.
        // (compileSdk n'a aucun effet sur le comportement à l'exécution.)
        val compileSdk = android.withGroovyBuilder { getProperty("compileSdk") } as Int?
        if (compileSdk == null || compileSdk < 37) {
            android.withGroovyBuilder { setProperty("compileSdk", 37) }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
