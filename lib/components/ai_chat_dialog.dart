import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:skillsync/globals/app_state.dart';

@NowaGenerated()
class AiChatDialog extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const AiChatDialog({super.key});

  @override
  State<AiChatDialog> createState() {
    return _AiChatDialogState();
  }
}

@NowaGenerated()
class _AiChatDialogState extends State<AiChatDialog> {
  final _controller = TextEditingController();

  final List<Map<String, String>> _messages = [];

  bool _isTyping = false;

  Future<void>? _sendMessage() async {
    if (_controller.text.isEmpty) {
      return;
    }
    final query = _controller.text;
    setState(() {
      _messages.add({'role': 'user', 'content': query});
      _controller.clear();
      _isTyping = true;
    });
    final response = await AppState.of(context, listen: false).askAi(query);
    setState(() {
      _isTyping = false;
      _messages.add({
        'role': 'ai',
        'content':
            response?.answer ??
            'Sorry, I am having trouble connecting to the brain.',
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 400,
        height: 600,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'SkillSync AI Assistant',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  final isUser = msg['role'] == 'user';
                  return Align(
                    alignment: isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isUser
                            ? Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.1)
                            : Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(msg['content']!),
                    ),
                  );
                },
              ),
            ),
            if (_isTyping)
              const Padding(
                padding: EdgeInsets.all(8),
                child: LinearProgressIndicator(),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Ask anything...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
