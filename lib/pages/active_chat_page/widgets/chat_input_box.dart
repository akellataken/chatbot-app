import 'package:chatbot_app/extensions/string_extension.dart';
import 'package:chatbot_app/models/attachment.dart';
import 'package:flutter/material.dart';
import 'package:chatbot_app/constants/themes.dart';
import 'package:chatbot_app/models/enums/ai_models.dart';
import 'package:file_picker/file_picker.dart' hide FileType;
import 'package:image_picker/image_picker.dart';

class ChatInputBox extends StatefulWidget {
  const ChatInputBox({
    super.key,
    required this.onInputSent,
    required this.isGenerating,
    required this.onStopGeneration,
  });

  final void Function(String, AiModel, List<Attachment>) onInputSent;
  final bool isGenerating;
  final VoidCallback onStopGeneration;

  @override
  State<ChatInputBox> createState() => _ChatInputBoxState();
}

class _ChatInputBoxState extends State<ChatInputBox> {
  final _inputTextController = TextEditingController();
  final _imagePicker = ImagePicker();
  final _attachmentButtonKey = GlobalKey();

  AiModel _selectedModel = AiModel.gpt54;
  List<Attachment> _attachments = const [];

  @override
  void dispose() {
    _inputTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final chatTheme = theme.extension<ChatThemeExtension>()!;

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = bottomInset > 0 ? bottomInset + 8.0 : 22.0;

    return Container(
      padding: EdgeInsets.fromLTRB(12, 8, 12, bottomPadding),
      color: chatTheme.inputAreaBackground,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_attachments.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final attachment in _attachments)
                  InputChip(
                    avatar: Icon(_iconForType(attachment.type), size: 18),
                    label: Text(
                      attachment.filename,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onDeleted: () => _removeAttachment(attachment),
                  ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: chatTheme.inputFieldFillColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colorScheme.outlineVariant, width: 1),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<AiModel>(
                value: _selectedModel,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: colorScheme.primary,
                ),
                dropdownColor: chatTheme.inputFieldFillColor,
                style: TextStyle(color: colorScheme.onSurface, fontSize: 14),
                borderRadius: BorderRadius.circular(16),
                isDense: true,
                onChanged: (AiModel? newValue) {
                  if (newValue != null) {
                    setState(() {
                      _selectedModel = newValue;
                    });
                  }
                },
                items: AiModel.values.map<DropdownMenuItem<AiModel>>((model) {
                  return DropdownMenuItem<AiModel>(
                    value: model,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          model.icon,
                          size: 16,
                          color: colorScheme.primary.withValues(alpha: .8),
                        ),
                        const SizedBox(width: 8),
                        Text(model.displayName),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              IconButton(
                key: _attachmentButtonKey,
                onPressed: widget.isGenerating ? null : _showAttachmentMenu,
                icon: const Icon(Icons.add, size: 30),
              ),

              Expanded(
                child: TextField(
                  controller: _inputTextController,
                  style: TextStyle(color: colorScheme.onSurface),
                  cursorColor: colorScheme.primary,
                  decoration: const InputDecoration(hintText: 'Message...'),
                  minLines: 1,
                  maxLines: 5,
                ),
              ),

              const SizedBox(width: 10),

              Container(
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.primary,
                      blurRadius: 8,
                      spreadRadius: -2,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        },
                    child: widget.isGenerating
                        ? Icon(
                            Icons.stop_rounded,
                            key: const ValueKey('stop_icon'),
                            color: colorScheme.onPrimary,
                          )
                        : Icon(
                            Icons.send_rounded,
                            key: const ValueKey('send_icon'),
                            color: colorScheme.onPrimary,
                          ),
                  ),
                  onPressed: widget.isGenerating
                      ? widget.onStopGeneration
                      : onPressedSend,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void onPressedSend() {
    final text = _inputTextController.text.trim();
    if (text.isNotEmpty || _attachments.isNotEmpty) {
      widget.onInputSent(text, _selectedModel, _attachments);
      _inputTextController.clear();
      setState(() {
        _attachments = const [];
      });
      FocusScope.of(context).unfocus();
    }
  }

  Future<void> _showAttachmentMenu() async {
    final button =
        _attachmentButtonKey.currentContext?.findRenderObject() as RenderBox?;
    final overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    if (button == null || overlay == null) {
      return;
    }

    final buttonTopLeft = button.localToGlobal(Offset.zero, ancestor: overlay);
    final buttonBottomRight = button.localToGlobal(
      button.size.bottomRight(Offset.zero),
      ancestor: overlay,
    );

    final selectedAction = await showMenu<_AttachmentAction>(
      context: context,
      position: RelativeRect.fromLTRB(
        buttonTopLeft.dx,
        buttonTopLeft.dy - 180,
        overlay.size.width - buttonBottomRight.dx,
        overlay.size.height - buttonTopLeft.dy,
      ),
      items: const [
        PopupMenuItem<_AttachmentAction>(
          value: _AttachmentAction.camera,
          child: _AttachmentMenuItem(
            icon: Icons.photo_camera_outlined,
            label: 'Camera',
          ),
        ),
        PopupMenuItem<_AttachmentAction>(
          value: _AttachmentAction.photos,
          child: _AttachmentMenuItem(
            icon: Icons.photo_library_outlined,
            label: 'Photos',
          ),
        ),
        PopupMenuItem<_AttachmentAction>(
          value: _AttachmentAction.documents,
          child: _AttachmentMenuItem(
            icon: Icons.insert_drive_file_outlined,
            label: 'Documents',
          ),
        ),
      ],
    );

    if (!mounted || selectedAction == null) {
      return;
    }

    switch (selectedAction) {
      case _AttachmentAction.camera:
        await _pickFromCamera();
        break;
      case _AttachmentAction.photos:
        await _pickPhotos();
        break;
      case _AttachmentAction.documents:
        await _pickDocuments();
        break;
    }
  }

  Future<void> _pickFromCamera() async {
    final photo = await _imagePicker.pickImage(source: ImageSource.camera);
    if (!mounted || photo == null) {
      return;
    }

    _addAttachments([
      Attachment(
        filename: photo.name,
        type: photo.name.toFileType(),
        filePath: photo.path,
      ),
    ]);
  }

  Future<void> _pickPhotos() async {
    final photos = await _imagePicker.pickMultiImage();
    if (!mounted || photos.isEmpty) {
      return;
    }

    _addAttachments(
      photos
          .map(
            (photo) => Attachment(
              filename: photo.name,
              type: FileType.image,
              filePath: photo.path,
            ),
          )
          .toList(),
    );
  }

  Future<void> _pickDocuments() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      withData: false,
    );
    if (!mounted || result == null) {
      return;
    }

    final nextAttachments = result.files
        .where((file) => file.path != null)
        .map(
          (file) => Attachment(
            filename: file.name,
            type: file.name.toFileType(),
            filePath: file.path!,
          ),
        )
        .toList();

    if (nextAttachments.isEmpty) {
      return;
    }

    _addAttachments(nextAttachments);
  }

  void _addAttachments(List<Attachment> nextAttachments) {
    if (nextAttachments.isEmpty) {
      return;
    }

    setState(() {
      final existingPaths = _attachments.map((file) => file.filePath).toSet();
      _attachments = [
        ..._attachments,
        ...nextAttachments.where(
          (file) => !existingPaths.contains(file.filePath),
        ),
      ];
    });
  }

  void _removeAttachment(Attachment attachment) {
    setState(() {
      _attachments = _attachments
          .where((file) => file.filePath != attachment.filePath)
          .toList();
    });
  }

  IconData _iconForType(FileType type) {
    return switch (type) {
      FileType.image => Icons.image_outlined,
      FileType.pdf => Icons.picture_as_pdf_outlined,
      FileType.audio => Icons.audio_file_outlined,
      FileType.video => Icons.video_file_outlined,
      FileType.other => Icons.insert_drive_file_outlined,
    };
  }
}

enum _AttachmentAction { camera, photos, documents }

class _AttachmentMenuItem extends StatelessWidget {
  const _AttachmentMenuItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [Icon(icon, size: 20), const SizedBox(width: 12), Text(label)],
    );
  }
}
