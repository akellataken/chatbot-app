import 'dart:io';

import 'package:chatbot_app/extensions/string_extension.dart';

class Attachment {
  Attachment({required this.filename, required this.file}) : type = filename.toFileType();

  final String filename;
  final FileType type;
  final File file;
}

enum FileType { image, pdf, audio, video, other }
