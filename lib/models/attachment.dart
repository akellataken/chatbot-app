import 'dart:io';

import 'package:equatable/equatable.dart';

class Attachment extends Equatable {
  const Attachment({
    required this.filename,
    required this.type,
    required this.filePath,
  });

  final String filename;
  final FileType type;
  final String filePath;

  File get file => File(filePath);

  @override
  List<Object?> get props => [filename, type, filePath];

  Attachment copyWith({
    String? filename,
    FileType? type,
    String? filePath,
  }) {
    return Attachment(
      filename: filename ?? this.filename,
      type: type ?? this.type,
      filePath: filePath ?? this.filePath,
    );
  }
}

enum FileType { image, pdf, audio, video, other }
