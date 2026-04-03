import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessage> _messages = [
    ChatMessage(
      text: 'Hello, How can i help you?',
      isMe: false,
      time: '10 min ago',
      senderName: 'Dr. Marcus Horizon',
      isTyping: false,
    ),
    ChatMessage(
      text: 'I have suffering from headache and cold for 3 days, I took 2 tablets of dolo, but still pain',
      isMe: true,
      time: '8 min ago',
      senderName: 'Me',
      isTyping: false,
    ),
    ChatMessage(
      text: 'Ok, Do you have fever? is the headchace severe',
      isMe: false,
      time: '5 min ago',
      senderName: 'Dr. Marcus Horizon',
      isTyping: false,
    ),
    ChatMessage(
      text: 'I don,t have any fever, but headchace is painful',
      isMe: true,
      time: '3 min ago',
      senderName: 'Me',
      isTyping: false,
    ),
    ChatMessage(
      text: '',
      isMe: false,
      time: 'Online',
      senderName: 'Dr. Marcus Horizon',
      isTyping: true,
    ),
  ];

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    // Typing indicator ni o'chirish
    setState(() {
      _messages.removeWhere((m) => m.isTyping);
      _messages.add(ChatMessage(
        text: text,
        isMe: true,
        time: 'Hozir',
        senderName: 'Me',
        isTyping: false,
      ));
      _controller.clear();
    });

    _scrollToBottom();

    // Doktor typing ko'rsatish
    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      setState(() {
        _messages.add(ChatMessage(
          text: '',
          isMe: false,
          time: 'Online',
          senderName: 'Dr. Marcus Horizon',
          isTyping: true,
        ));
      });
      _scrollToBottom();

      // Doktor javobi
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        setState(() {
          _messages.removeWhere((m) => m.isTyping);
          _messages.add(ChatMessage(
            text: _getDoctorReply(text),
            isMe: false,
            time: 'Hozir',
            senderName: 'Dr. Marcus Horizon',
            isTyping: false,
          ));
        });
        _scrollToBottom();
      });
    });
  }

  String _getDoctorReply(String msg) {
    final lower = msg.toLowerCase();
    if (lower.contains('og\'riq') || lower.contains('pain') || lower.contains('ауру'))
      return 'Tushundim. Og\'riqning joyi va kuchini aniqroq ayta olasizmi?';
    if (lower.contains('isitma') || lower.contains('fever') || lower.contains('температура'))
      return 'Isitma qancha? Termometr bilan o\'lchab ko\'ring.';
    if (lower.contains('bosh') || lower.contains('head'))
      return 'Bosh og\'rig\'i qaysi tomondan? Yoki butun bosh og\'riyaptimi?';
    if (lower.contains('yo\'tal') || lower.contains('cough'))
      return 'Yo\'tal quruqmi yoki balg\'amli? Qachondan beri?';
    if (lower.contains('salom') || lower.contains('hello') || lower.contains('hi'))
      return 'Salom! Sizga qanday yordam bera olaman?';
    if (lower.contains('rahmat') || lower.contains('thanks') || lower.contains('thank'))
      return 'Iltimos! Sog\'lig\'ingizga e\'tibor bering. Boshqa savollar bo\'lsa yozing.';
    return 'Tushundim. Iltimos, batafsil aytib bering — qachondan beri va qanday his qilyapsiz?';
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // ── Konsultatsiya banner ──────────────────────────────────────
          _buildConsultationBanner(),

          // ── Xabarlar ro'yxati ─────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _messages.length,
              itemBuilder: (context, i) {
                final msg = _messages[i];
                if (msg.isTyping) return _buildTypingIndicator(msg);
                return _buildMessageBubble(msg, i);
              },
            ),
          ),

          // ── Input qismi ───────────────────────────────────────────────
          _buildInputBar(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: Colors.black87, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text(
        'Dr. Marcus Horizon',
        style: TextStyle(
          color: Colors.black87,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.videocam_outlined, color: Colors.black87),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.call_outlined, color: Colors.black87),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.black87),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildConsultationBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
      ),
      child: const Column(
        children: [
          Text(
            'Consultion Start',
            style: TextStyle(
              color: Color(0xFF1ABC9C),
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'You can consult your problem to the doctor',
            style: TextStyle(
              color: Color(0xFFAAAAAA),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage msg, int index) {
    // Oldingi xabar bilan bir xil jo'natuvchimi?
    final showHeader = index == 0 ||
        _messages[index - 1].isMe != msg.isMe ||
        _messages[index - 1].isTyping;

    if (msg.isMe) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.65,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF1ABC9C),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    msg.text,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        msg.time,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.done_all,
                          size: 14, color: Colors.white.withOpacity(0.8)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            if (showHeader)
              Container(
                width: 36,
                height: 36,
                margin: const EdgeInsets.only(right: 8, top: 20),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFB2DFDB),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://randomuser.me/api/portraits/men/32.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.person,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            else
              const SizedBox(width: 44),

            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showHeader) ...[
                    Text(
                      msg.senderName,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    Text(
                      msg.time,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFFAAAAAA),
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                  Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.65,
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF0FAF7),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(4),
                        topRight: Radius.circular(18),
                        bottomLeft: Radius.circular(18),
                        bottomRight: Radius.circular(18),
                      ),
                    ),
                    child: Text(
                      msg.text,
                      style: const TextStyle(
                        color: Color(0xFF1A1A1A),
                        fontSize: 14,
                        height: 1.4,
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

  Widget _buildTypingIndicator(ChatMessage msg) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            margin: const EdgeInsets.only(right: 8, top: 20),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFB2DFDB),
            ),
            child: ClipOval(
              child: Image.network(
                'https://randomuser.me/api/portraits/men/32.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                const Icon(Icons.person, size: 20, color: Colors.white),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                msg.senderName,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              Text(
                msg.time,
                style: const TextStyle(fontSize: 10, color: Color(0xFFAAAAAA)),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: const BoxDecoration(
                  color: Color(0xFFF0FAF7),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(4),
                    topRight: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  ),
                ),
                child: const _TypingDots(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          // TextField
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(50),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => _sendMessage(),
                      textInputAction: TextInputAction.send,
                      decoration: const InputDecoration(
                        hintText: 'Type message ...',
                        hintStyle: TextStyle(
                            color: Color(0xFFAAAAAA), fontSize: 14),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.attach_file,
                        color: Color(0xFFAAAAAA), size: 20),
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 10),

          // Send tugmasi
          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              height: 50,
              width: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF1ABC9C),
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Center(
                child: Text(
                  'Send',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Chat xabar modeli ────────────────────────────────────────────────────
class ChatMessage {
  final String text;
  final bool isMe;
  final String time;
  final String senderName;
  final bool isTyping;

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
    required this.senderName,
    required this.isTyping,
  });
}

// ── Typing animatsiyasi ──────────────────────────────────────────────────
class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      3,
          (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 400),
      ),
    );
    _animations = _controllers
        .map((c) => Tween<double>(begin: 0, end: -6).animate(
      CurvedAnimation(parent: c, curve: Curves.easeInOut),
    ))
        .toList();

    _startAnimation();
  }

  void _startAnimation() async {
    while (mounted) {
      for (int i = 0; i < 3; i++) {
        if (!mounted) return;
        _controllers[i].forward();
        await Future.delayed(const Duration(milliseconds: 150));
      }
      await Future.delayed(const Duration(milliseconds: 300));
      for (final c in _controllers) {
        if (!mounted) return;
        c.reverse();
      }
      await Future.delayed(const Duration(milliseconds: 400));
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        return AnimatedBuilder(
          animation: _animations[i],
          builder: (_, __) => Transform.translate(
            offset: Offset(0, _animations[i].value),
            child: Container(
              width: 7,
              height: 7,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF1ABC9C),
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      }),
    );
  }
}