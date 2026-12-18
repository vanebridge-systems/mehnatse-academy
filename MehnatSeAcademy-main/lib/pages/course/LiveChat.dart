import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:livekit_client/livekit_client.dart';

class LiveChat extends StatefulWidget {
  final Room room;

  const LiveChat({
    super.key,
    required this.room,
  });

  @override
  State<LiveChat> createState() => _LiveChatState();
}

class _ChatMessage {
  final String senderName;
  final String message;
  final bool isMe;

  _ChatMessage({
    required this.senderName,
    required this.message,
    required this.isMe,
  });
}

class _LiveChatState extends State<LiveChat> {
  final TextEditingController messageController =
  TextEditingController();

  final ScrollController scrollController =
  ScrollController();

  final List<_ChatMessage> messages = [];

  bool sending = false;

  // ==========================================================
  // SEND MESSAGE
  // ==========================================================

  Future<void> sendMessage() async {
    final message = messageController.text.trim();

    if (message.isEmpty) {
      return;
    }

    if (widget.room.localParticipant == null) {
      return;
    }

    setState(() {
      sending = true;
    });

    try {
      // ------------------------------------------------------
      // Message data
      // ------------------------------------------------------

      final data = jsonEncode({
        "type": "chat",
        "message": message,
        "senderName":
        widget.room.localParticipant!.name.isNotEmpty
            ? widget.room.localParticipant!.name
            : "Student",
      });

      // ------------------------------------------------------
      // SEND THROUGH LIVEKIT
      // ------------------------------------------------------

      await widget.room.localParticipant!.publishData(
        utf8.encode(data),
        reliable: true,
      );

      // ------------------------------------------------------
      // SHOW OWN MESSAGE
      // ------------------------------------------------------

      if (mounted) {
        setState(() {
          messages.add(
            _ChatMessage(
              senderName:
              widget.room.localParticipant!.name.isNotEmpty
                  ? widget.room.localParticipant!.name
                  : "Student",
              message: message,
              isMe: true,
            ),
          );
        });

        messageController.clear();

        _scrollToBottom();
      }

      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */
    } catch (e) {
      /* diagnostic logging removed for security */
    } finally {
      if (mounted) {
        setState(() {
          sending = false;
        });
      }
    }
  }

  // ==========================================================
  // SCROLL
  // ==========================================================

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!mounted) return;

      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();

    super.dispose();
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          // ==================================================
          // HEADER
          // ==================================================

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            decoration: const BoxDecoration(
              color: Color(0xff075e54),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.chat,
                  color: Colors.white,
                  size: 21,
                ),

                const SizedBox(width: 10),

                const Expanded(
                  child: Text(
                    'Live Chat',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'LIVE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==================================================
          // MESSAGES
          // ==================================================

          Expanded(
            child: messages.isEmpty
                ? const Center(
              child: Text(
                'No messages yet.\nStart the conversation!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            )
                : ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final item = messages[index];

                return Align(
                  alignment: item.isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: const BoxConstraints(
                      maxWidth: 280,
                    ),
                    margin: const EdgeInsets.only(
                      bottom: 10,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: item.isMe
                          ? const Color(0xff075e54)
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        if (!item.isMe)
                          Text(
                            item.senderName,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade700,
                            ),
                          ),

                        if (!item.isMe)
                          const SizedBox(height: 3),

                        Text(
                          item.message,
                          style: TextStyle(
                            color: item.isMe
                                ? Colors.white
                                : Colors.black87,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ==================================================
          // INPUT
          // ==================================================

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: Colors.grey.shade200,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => sendMessage(),
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding:
                      const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 11,
                      ),
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xff075e54),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed:
                    sending ? null : sendMessage,
                    icon: sending
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}