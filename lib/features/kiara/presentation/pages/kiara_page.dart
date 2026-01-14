import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/features/kiara/presentation/bloc/kiara_bloc.dart';
import 'package:my_flutter_app/features/kiara/presentation/bloc/kiara_event.dart';
import 'package:my_flutter_app/features/kiara/presentation/bloc/kiara_state.dart';
import 'package:my_flutter_app/features/kiara/presentation/widgets/chat_input_field.dart';
import 'package:my_flutter_app/features/kiara/presentation/widgets/kiara_message_bubble.dart';
import 'package:my_flutter_app/features/kiara/presentation/widgets/recommendation_section.dart';
import 'package:my_flutter_app/features/kiara/presentation/widgets/staggered_entry.dart';
import 'package:my_flutter_app/features/kiara/presentation/widgets/suggested_response_chip.dart';
import 'package:my_flutter_app/features/kiara/presentation/widgets/typing_indicator.dart';
import 'package:my_flutter_app/injection_container.dart';

class KiaraPage extends StatelessWidget {
  const KiaraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<KiaraBloc>(),
      child: const KiaraView(),
    );
  }
}

class KiaraView extends StatefulWidget {
  const KiaraView({super.key});

  @override
  State<KiaraView> createState() => _KiaraViewState();
}

class _KiaraViewState extends State<KiaraView> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    context.read<KiaraBloc>().add(SendMessageEvent(text));
    _controller.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<KiaraBloc, KiaraState>(
      listener: (context, state) {
        if (state is KiaraLoaded) {
          _scrollToBottom();
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            // Subtle Background Stars/Dots
            ...List.generate(20, (index) {
              final top = (index * 120) % 800.0;
              final left = (index * 85) % 400.0;
              return Positioned(
                top: top,
                left: left,
                child: Container(
                  width: 2,
                  height: 2,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                ),
              );
            }),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
                  child: StaggeredEntry(
                    index: 0,
                    child: const Text(
                      'Kiara',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // Chat Content Area
                Expanded(child: _buildChatContent(state)),

                // Suggested Responses
                StaggeredEntry(
                  index: 2,
                  child: SizedBox(
                    height: 50,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      children: [
                        SuggestedResponseChip(
                          label: 'I\'m feeling anxious',
                          onTap: () =>
                              _handleSuggestedResponse('I\'m feeling anxious'),
                        ),
                        const SizedBox(width: 12),
                        SuggestedResponseChip(
                          label: 'Help me relax',
                          onTap: () =>
                              _handleSuggestedResponse('Help me relax'),
                        ),
                        const SizedBox(width: 12),
                        SuggestedResponseChip(
                          label: 'I need to talk',
                          onTap: () =>
                              _handleSuggestedResponse('I need to talk'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Input Field
                StaggeredEntry(
                  index: 3,
                  child: ChatInputField(
                    controller: _controller,
                    onSendMessage: _sendMessage,
                  ),
                ),
                const SizedBox(height: 40), // Space for floating bottom nav
              ],
            ),
          ],
        );
      },
    );
  }

  void _handleSuggestedResponse(String label) {
    context.read<KiaraBloc>().add(SendMessageEvent(label));
  }

  Widget _buildChatContent(KiaraState state) {
    if (state is KiaraLoaded) {
      final messages = state.messages;
      final showRecommendations =
          messages.isNotEmpty && state.recommendations.isNotEmpty;

      return ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount:
            messages.length +
            (state.isTyping ? 1 : 0) +
            (showRecommendations ? 1 : 0),
        itemBuilder: (context, index) {
          // 1. Show Messages
          if (index < messages.length) {
            final message = messages[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: KiaraMessageBubble(message: message),
            );
          }

          // 2. Show Typing Indicator (if typing)
          if (state.isTyping && index == messages.length) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: TypingIndicator(),
            );
          }

          // 3. Show Recommendations (at the very bottom)
          if (showRecommendations &&
              index == (messages.length + (state.isTyping ? 1 : 0))) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: RecommendationSection(
                recommendations: state.recommendations,
              ),
            );
          }

          return const SizedBox.shrink();
        },
      );
    } else if (state is KiaraError) {
      return Center(
        child: Text(
          state.message,
          style: const TextStyle(color: Colors.redAccent),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
