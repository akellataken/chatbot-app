import 'package:flutter/material.dart';

class ChatInputBox extends StatefulWidget {
  const ChatInputBox({super.key, required this.onInputSent});

  final void Function(String) onInputSent;

  @override
  State<ChatInputBox> createState() => _ChatInputBoxState();
}

class _ChatInputBoxState extends State<ChatInputBox> {
  final _inputTextController = TextEditingController();

  String _selectedModel = 'GPT 5.4';
  final Map<IconData, String> _models = {
    Icons.auto_awesome: 'GPT 5.4',
    Icons.bolt: 'Sonnet 4.6',
    Icons.memory: 'Gemini 3 Flash',
  };

  @override
  void dispose() {
    _inputTextController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final bottomPadding = bottomInset > 0 ? bottomInset + 8.0 : 22.0;

    return Container(
      padding: EdgeInsets.fromLTRB(12, 8, 12, bottomPadding),
      color: const Color(0xFF121212),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.purple.withValues(alpha: .3),
                width: 1,
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedModel,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.purpleAccent,
                ),
                dropdownColor: const Color(0xFF1E1E1E),
                style: const TextStyle(color: Colors.white, fontSize: 14),
                borderRadius: BorderRadius.circular(16),
                isDense: true,
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      _selectedModel = newValue;
                    });
                  }
                },
                items: _models.entries.map<DropdownMenuItem<String>>((entry) {
                  return DropdownMenuItem<String>(
                    value: entry.value,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          entry.key,
                          size: 16,
                          color: Colors.purpleAccent.withValues(alpha: .8),
                        ),
                        const SizedBox(width: 8),
                        Text(entry.value),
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
                onPressed: () => {},
                icon: Icon(Icons.attach_file, size: 30),
              ),

              Expanded(
                child: TextField(
                  controller: _inputTextController,
                  style: const TextStyle(color: Colors.white),
                  cursorColor: Colors.purpleAccent,
                  decoration: InputDecoration(
                    hintText: 'Message...',
                    hintStyle: TextStyle(color: Colors.grey[500]),
                    filled: true,
                    fillColor: const Color(0xFF1E1E1E),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: Colors.purple.withValues(alpha: .3),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: Colors.purpleAccent,
                        width: 2,
                      ),
                    ),
                  ),
                  minLines: 1,
                  maxLines: 5,
                ),
              ),

              const SizedBox(width: 10),

              Container(
                decoration: const BoxDecoration(
                  color: Colors.purpleAccent,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purpleAccent,
                      blurRadius: 8,
                      spreadRadius: -2,
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.send_rounded, color: Colors.white),
                  onPressed: onPressedSend,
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
    if (text.isNotEmpty) {
      widget.onInputSent(text);
      _inputTextController.clear();
      FocusScope.of(context).unfocus();
    }
  }
}
