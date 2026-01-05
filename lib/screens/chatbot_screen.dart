import 'package:flutter/material.dart';
import '../widgets/chat_bubble.dart';

class ChatbotContent extends StatefulWidget {
  const ChatbotContent({super.key});

  @override
  State<ChatbotContent> createState() => _ChatbotContentState();
}

class _ChatbotContentState extends State<ChatbotContent> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> _messages = [];
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _addMessage('bot', 'Welcome 👋 How can I assist you today?');
    _messageController.addListener(_updateSendButton);
  }

  void _updateSendButton() {
    setState(() {});
  }

  void _addMessage(String sender, String text) {
    setState(() {
      _messages.add({'sender': sender, 'text': text});
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSend() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    _addMessage('user', text);
    _messageController.clear();
    FocusScope.of(context).unfocus();

    setState(() => _isTyping = true);
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() => _isTyping = false);
        _sendBotResponse(text);
      }
    });
  }

  void _sendBotResponse(String message) {
    final lower = message.toLowerCase();
    String reply = 'Hmm... I\'m still learning! 😅 Try asking about products, cart, favorites, navigation, or 3D view.';

    if (lower.contains('hi') || lower.contains('hello') || lower.contains('hey')) {
      reply = 'Hey there! 👋 Ready to explore some 3D furniture?';
    } else if (lower.contains('how') && (lower.contains('use') || lower.contains('work') || lower.contains('app'))) {
      reply = 'This app lets you browse furniture, view them in interactive 3D, add to cart, save favorites, and chat with me! 😊 Tap any product to see it in 3D!';
    } else if (lower.contains('product') || lower.contains('item') || lower.contains('furniture')) {
      reply = 'Head to the Products tab to see everything, or check Home for trending picks. Tap a card to view in 3D!';
    } else if (lower.contains('cart') || lower.contains('buy') || lower.contains('purchase')) {
      reply = 'Add items from the details screen. Your cart is saved even if you log out — check the Cart tab for your items!';
    } else if (lower.contains('favorite') || lower.contains('like') || lower.contains('heart') || lower.contains('save')) {
      reply = 'Tap the ❤️ heart on any product to save it to favorites. They\'ll show up in your Profile tab!';
    } else if (lower.contains('navigate') || lower.contains('go to') || lower.contains('tab') || lower.contains('switch')) {
      reply = 'Use the bottom navigation bar: Home • Products • Cart • Profile. Just tap any icon to switch!';
    } else if (lower.contains('3d') || lower.contains('view') || lower.contains('model') || lower.contains('rotate')) {
      reply = 'In the product details screen, drag to rotate, pinch to zoom, and use the control buttons. Super fun!';
    } else if (lower.contains('logout') || lower.contains('sign out')) {
      reply = 'Go to Profile tab → tap Logout. Your cart & favorites stay safe for when you come back!';
    }

    _addMessage('bot', reply);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true, // ← Ensures keyboard pushes content
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(Icons.support_agent, color: theme.colorScheme.onPrimaryContainer),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Furniture Assistant',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: theme.colorScheme.onSurface),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // Messages - This is the key fix
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.only(
                left: 16,
                top: 16,
                right: 16,
                bottom: keyboardHeight + 80, // ← Input height + buffer
              ),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Icon(Icons.support_agent, size: 20, color: theme.colorScheme.onPrimaryContainer),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(3, (i) => Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            )),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final msg = _messages[index];
                return ChatBubble(text: msg['text']!, isBot: msg['sender'] == 'bot');
              },
            ),
          ),

          // Input bar - Always at bottom, no extra gap
          Container(
            padding: EdgeInsets.fromLTRB(16, 12, 16, keyboardHeight > 0 ? 12 : 24),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    minLines: 1,
                    maxLines: 4,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: 'Ask me anything...',
                      hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    ),
                    onSubmitted: (_) => _handleSend(),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: Icon(
                    Icons.send,
                    color: _messageController.text.trim().isEmpty
                        ? theme.colorScheme.onSurfaceVariant
                        : theme.colorScheme.primary,
                  ),
                  onPressed: _messageController.text.trim().isEmpty ? null : _handleSend,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}