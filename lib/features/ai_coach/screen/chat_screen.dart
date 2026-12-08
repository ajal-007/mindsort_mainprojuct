import 'package:flutter/material.dart';
import 'package:mainsupabase_projuct/features/ai_coach/provider/chat_provider.dart';
import 'package:mainsupabase_projuct/features/ai_coach/widgets/chat_drawer.dart';
import 'package:mainsupabase_projuct/features/ai_coach/widgets/chat_input_field.dart';
import 'package:mainsupabase_projuct/features/ai_coach/widgets/chat_message_list.dart';
import 'package:mainsupabase_projuct/features/ai_coach/widgets/empty_chat.dart';
import 'package:mainsupabase_projuct/features/ai_coach/widgets/typing_indicator.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _wasLoading = false;
  bool _wasSending = false;
  String? _lastSessionId;
  int _lastMessageCount = 0;
  String? _lastMessageId;

  void _scrollToBottom({bool animate = true}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;

      final maxExtent = _scrollController.position.maxScrollExtent;
      if (!animate) {
        _scrollController.jumpTo(maxExtent);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_scrollController.hasClients) return;
          final updatedExtent = _scrollController.position.maxScrollExtent;
          if (_scrollController.position.pixels < updatedExtent) {
            _scrollController.jumpTo(updatedExtent);
          }
        });
        return;
      }

      _scrollController
          .animateTo(
            maxExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          )
          .then((_) {
            if (!mounted || !_scrollController.hasClients) return;
            final updatedExtent = _scrollController.position.maxScrollExtent;
            if (updatedExtent > maxExtent) {
              _scrollController.jumpTo(updatedExtent);
            }
          });
    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ChatProvider>().initialize();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MindSort AI")),

      drawer: const ChatDrawer(),

      body: Column(
        children: [
          Expanded(
            child: Consumer<ChatProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  _wasLoading = true;
                  _lastMessageCount = 0;
                  _lastMessageId = null;
                  return const Center(child: CircularProgressIndicator());
                }
                if (provider.messages.isEmpty) {
                  _wasLoading = false;
                  _wasSending = provider.isSending;
                  _lastSessionId = provider.currentSession?.id;
                  _lastMessageCount = 0;
                  _lastMessageId = null;
                  return const EmptyChat();
                }

                final currentSessionId = provider.currentSession?.id;
                final lastMessageId = provider.messages.last.id;
                final sessionLoaded =
                    _wasLoading || _lastSessionId != currentSessionId;
                final messagesChanged =
                    provider.messages.length != _lastMessageCount ||
                        lastMessageId != _lastMessageId;
                final sendingChanged = _wasSending != provider.isSending;

                _wasLoading = false;
                _wasSending = provider.isSending;
                _lastSessionId = currentSessionId;
                _lastMessageCount = provider.messages.length;
                _lastMessageId = lastMessageId;

                if (sessionLoaded) {
                  _scrollToBottom(animate: false);
                } else if (messagesChanged || sendingChanged) {
                  _scrollToBottom(animate: true);
                }

                return ChatMessageList(
                  messages: provider.messages,
                  scrollController: _scrollController,
                );
              },
            ),
          ),

          Consumer<ChatProvider>(
            builder: (context, provider, child) {
              if (provider.isSending) {
                return const TypingIndicator();
              }
              return const SizedBox.shrink();
            },
          ),

          Consumer<ChatProvider>(
            builder: (context, provider, child) {
              return ChatInputField(
                key: const ValueKey('chat_input_field'),
                isSending: provider.isSending,
                onSend: provider.sendMessage,
              );
            },
          ),
        ],
      ),
    );
  }
}
