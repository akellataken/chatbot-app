import 'dart:io';

import 'package:equatable/equatable.dart';

class Attachment extends Equatable {
  const Attachment({
    required this.filename,
    required this.type,
    required this.file,
  });

  final String filename;
  final FileType type;
  final File file;

  @override
  List<Object?> get props => [filename, type, file];

  Attachment copyWith({String? filename, FileType? type, File? file}) {
    return Attachment(
      filename: filename ?? this.filename,
      type: type ?? this.type,
      file: file ?? this.file,
    );
  }
}

enum FileType { image, pdf, audio, video, other }
