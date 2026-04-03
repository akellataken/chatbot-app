import 'package:chatbot_app/models/attachment.dart';

extension StringTruncate on String {
  /// Cuts the string to [maxLength] and adds [suffix] if it exceeds the limit.
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) {
      return this;
    }
    
    int end = maxLength - suffix.length;
    if (end < 0) end = 0; 
    
    return "${substring(0, end)}$suffix";
  }
}

extension FileTypeParser on String {
  static const _extMap = <String, FileType>{
    // Images
    'jpg': FileType.image, 'jpeg': FileType.image, 'png': FileType.image,
    'gif': FileType.image, 'webp': FileType.image, 'bmp': FileType.image,
    'svg': FileType.image, 'heic': FileType.image, 'tiff': FileType.image,

    // PDF
    'pdf': FileType.pdf,

    // Audio
    'mp3': FileType.audio, 'wav': FileType.audio, 'aac': FileType.audio,
    'ogg': FileType.audio, 'flac': FileType.audio, 'm4a': FileType.audio,

    // Video
    'mp4': FileType.video, 'mov': FileType.video, 'avi': FileType.video,
    'mkv': FileType.video, 'webm': FileType.video, 'wmv': FileType.video,
  };

  FileType toFileType() {
    final ext = split('.').last.toLowerCase();
    return _extMap[ext] ?? FileType.other;
  }
}