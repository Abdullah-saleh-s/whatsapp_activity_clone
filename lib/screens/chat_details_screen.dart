import 'dart:async';
import 'package:flutter/material.dart';
import 'package:whats_app_clone/models/chat_data_model.dart';
import 'package:whats_app_clone/models/chat_message_model.dart';

class ChatDetailsScreen extends StatefulWidget {
  const ChatDetailsScreen({super.key, required this.chatData});
  final ChatDataModel chatData;

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen>
    with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessageModel> _messages = [];
  bool _isTyping = false;

  // Unique conversations for each contact
  Map<String, List<ChatMessageModel>> get _sampleConversations => {
        "Ahmed": [
          ChatMessageModel(
              sender: "Ahmed",
              message: "السلام عليكم يا عبدالله!",
              time: "9:00 ص",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "وعليكم السلام يا أحمد، كيف حالك؟",
              time: "9:01 ص",
              isMe: true),
          ChatMessageModel(
              sender: "Ahmed",
              message: "الحمدلله بخير، هل خلصت المشروع؟",
              time: "9:02 ص",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "تقريباً، باقي جزء بسيط وأخلصه اليوم إن شاء الله",
              time: "9:03 ص",
              isMe: true),
          ChatMessageModel(
              sender: "Ahmed",
              message: "ممتاز! إذا تحتاج مساعدة كلمني",
              time: "9:05 ص",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "شكراً لك يا بطل 💪",
              time: "9:06 ص",
              isMe: true),
        ],
        "Saeed": [
          ChatMessageModel(
              sender: "Saeed",
              message: "يا عبدالله وينك؟",
              time: "11:30 ص",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "في البيت، ليش؟",
              time: "11:32 ص",
              isMe: true),
          ChatMessageModel(
              sender: "Saeed",
              message: "نبي نتجمع اليوم في الكافيه الساعة 5",
              time: "11:33 ص",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "تمام أكون هناك إن شاء الله 👍",
              time: "11:35 ص",
              isMe: true),
          ChatMessageModel(
              sender: "Saeed",
              message: "لا تتأخر هالمرة 😂",
              time: "11:36 ص",
              isMe: false),
        ],
        "Ali": [
          ChatMessageModel(
              sender: "Ali",
              message: "شفت المباراة أمس؟ 🔥",
              time: "8:00 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "إيه والله كانت قوية!",
              time: "8:01 م",
              isMe: true),
          ChatMessageModel(
              sender: "Ali",
              message: "الهدف الثاني كان خيالي",
              time: "8:02 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "صح، والحارس ما قدر يسوي شي 😅",
              time: "8:03 م",
              isMe: true),
          ChatMessageModel(
              sender: "Ali",
              message: "المباراة الجاية نشوفها سوا؟",
              time: "8:05 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "أكيد! نتفق على المكان بكرة",
              time: "8:06 م",
              isMe: true),
        ],
        "Khalid": [
          ChatMessageModel(
              sender: "Khalid",
              message: "عبدالله، تصبح على خير",
              time: "11:30 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "وأنت من أهله يا خالد",
              time: "11:31 م",
              isMe: true),
          ChatMessageModel(
              sender: "Khalid",
              message: "لا تنسى الاجتماع بكرة الساعة 9",
              time: "11:32 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "إن شاء الله ما أنسى، شكراً للتذكير 🙏",
              time: "11:33 م",
              isMe: true),
        ],
        "Sara": [
          ChatMessageModel(
              sender: "Sara",
              message: "هلا عبدالله!",
              time: "2:00 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "هلا! كيفك؟",
              time: "2:01 م",
              isMe: true),
          ChatMessageModel(
              sender: "Sara",
              message: "ممكن تكلمني ضروري؟",
              time: "2:02 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "أكيد، دقيقة وأكلمك",
              time: "2:03 م",
              isMe: true),
          ChatMessageModel(
              sender: "Sara",
              message: "تمام، أنتظرك 📞",
              time: "2:04 م",
              isMe: false),
        ],
        "Liam": [
          ChatMessageModel(
              sender: "Liam",
              message: "Hey Abdullah! Ready for the gym? 💪",
              time: "4:00 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "Yeah! Give me 10 minutes",
              time: "4:01 م",
              isMe: true),
          ChatMessageModel(
              sender: "Liam",
              message: "Perfect, I'll warm up. See you there!",
              time: "4:02 م",
              isMe: false),
          ChatMessageModel(
              sender: "Me",
              message: "On my way! 🏋️",
              time: "4:05 م",
              isMe: true),
        ],
      };

  // Auto-reply messages per contact
  Map<String, List<String>> get _autoReplies => {
        "Ahmed": [
          "تمام 👍",
          "إن شاء الله",
          "أبشر يا عبدالله!",
          "ما عليك أمر",
        ],
        "Saeed": [
          "هههههه 😂",
          "تمام نتواصل",
          "أوكي",
          "لا تنسى!",
        ],
        "Ali": [
          "يا سلاااام 🔥",
          "هههههههه",
          "صح كلامك",
          "نتفق بعدين",
        ],
        "Khalid": [
          "تمام يا عبدالله",
          "أبشر",
          "الله يعطيك العافية",
          "👍",
        ],
        "Sara": [
          "شكراً! 🙏",
          "تمام",
          "أوكي أنتظرك",
          "الله يسعدك ❤️",
        ],
        "Liam": [
          "Let's gooo! 🔥",
          "Sure thing!",
          "Sounds good bro",
          "💪💪",
        ],
      };

  int _replyIndex = 0;

  @override
  void initState() {
    super.initState();
    final contactName = widget.chatData.name;
    if (_sampleConversations.containsKey(contactName)) {
      _messages.addAll(_sampleConversations[contactName]!);
    } else {
      // Default conversation for unknown contacts
      _messages.addAll([
        ChatMessageModel(
            sender: contactName,
            message: "مرحبا! 👋",
            time: "12:00 م",
            isMe: false),
        ChatMessageModel(
            sender: "Me",
            message: "هلا وغلا!",
            time: "12:01 م",
            isMe: true),
      ]);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final now = TimeOfDay.now();
    final timeStr =
        "${now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod}:${now.minute.toString().padLeft(2, '0')} ${now.period == DayPeriod.am ? 'ص' : 'م'}";

    setState(() {
      _messages.add(ChatMessageModel(
          sender: "Me", message: text, time: timeStr, isMe: true));
    });
    _controller.clear();

    // Scroll to bottom after sending
    Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);

    // Simulate typing indicator and auto-reply
    _simulateReply(timeStr);
  }

  void _simulateReply(String timeStr) {
    final contactName = widget.chatData.name;
    final replies = _autoReplies[contactName] ??
        ["👍", "تمام", "أوكي", "ما عليك أمر"];

    // Show typing indicator
    setState(() => _isTyping = true);

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _isTyping = false;
        _messages.add(ChatMessageModel(
            sender: contactName,
            message: replies[_replyIndex % replies.length],
            time: timeStr,
            isMe: false));
        _replyIndex++;
      });
      Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
    });
  }

  Widget _buildMessageBubble(ChatMessageModel msg, int index) {
    final isMe = msg.isMe;
    final alignment = isMe ? Alignment.centerRight : Alignment.centerLeft;
    final bubbleColor =
        isMe ? const Color(0xFF005C4B) : const Color(0xFF1F2C34);
    final radius = isMe
        ? const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(4),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          );

    return Align(
      alignment: alignment,
      child: Container(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        margin: EdgeInsets.only(
          left: isMe ? 60 : 12,
          right: isMe ? 12 : 60,
          top: 2,
          bottom: 2,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: radius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              msg.message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.3,
              ),
              textDirection: _isArabic(msg.message)
                  ? TextDirection.rtl
                  : TextDirection.ltr,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  msg.time,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    Icons.done_all,
                    size: 16,
                    color: Colors.lightBlueAccent.withOpacity(0.8),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  bool _isArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(left: 12, bottom: 4, top: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF1F2C34),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDot(0),
            const SizedBox(width: 4),
            _buildDot(1),
            const SizedBox(width: 4),
            _buildDot(2),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.3, end: 1.0),
      duration: Duration(milliseconds: 600 + (index * 200)),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.white54,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        elevation: 1,
        leadingWidth: 30,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(widget.chatData.imagePath),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chatData.name,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  _isTyping ? "يكتب..." : "متصل الآن",
                  style: TextStyle(
                    color: _isTyping ? Colors.greenAccent : Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isTyping && index == _messages.length) {
                  return _buildTypingIndicator();
                }
                return _buildMessageBubble(_messages[index], index);
              },
            ),
          ),

          // Input bar
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1F2C34),
            ),
            padding: EdgeInsets.only(
              left: 6,
              right: 6,
              top: 6,
              bottom: MediaQuery.of(context).padding.bottom + 6,
            ),
            child: Row(
              children: [
                // Message input field
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A3942),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.emoji_emotions_outlined,
                              color: Colors.white54),
                          onPressed: () {},
                        ),
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16),
                            textDirection: TextDirection.rtl,
                            decoration: const InputDecoration(
                              hintText: 'رسالة',
                              hintStyle: TextStyle(color: Colors.white54),
                              border: InputBorder.none,
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 10),
                            ),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.attach_file,
                              color: Colors.white54),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.camera_alt,
                              color: Colors.white54),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                // Send / Mic button
                CircleAvatar(
                  radius: 24,
                  backgroundColor: const Color(0xFF00A884),
                  child: IconButton(
                    icon: Icon(
                      _controller.text.isEmpty ? Icons.mic : Icons.send,
                      color: Colors.white,
                    ),
                    onPressed: _sendMessage,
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
