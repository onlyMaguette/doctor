import 'dart:io';

import 'package:fc_native_video_thumbnail/fc_native_video_thumbnail.dart';

/// Génère une miniature JPEG de la vidéo [videoPath] dans le même dossier que la
/// vidéo et renvoie son chemin, ou `null` si aucune miniature n'a pu être créée.
///
/// Remplace `video_thumbnail` (abandonné, incompatible avec Gradle 9 / AGP 9).
Future<String?> generateVideoThumbnail(String videoPath) async {
  final File video = File(videoPath);
  final String name = video.uri.pathSegments.last;
  final String baseName =
      name.contains('.') ? name.substring(0, name.lastIndexOf('.')) : name;
  final String destFile =
      '${video.parent.path}${Platform.pathSeparator}${baseName}_${DateTime.now().millisecondsSinceEpoch}_thumb.jpg';
  try {
    final bool created = await FcNativeVideoThumbnail().saveThumbnailToFile(
      srcFile: videoPath,
      destFile: destFile,
      width: 1280,
      height: 1280,
      format: 'jpeg',
      quality: 85,
    );
    return created ? destFile : null;
  } catch (_) {
    return null;
  }
}
