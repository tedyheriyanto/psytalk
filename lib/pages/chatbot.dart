import 'package:flutter/material.dart';
import 'package:firebase_ai/firebase_ai.dart';

class Chatbot extends StatefulWidget {
  const Chatbot({Key? key, this.title}) : super(key: key);
  final String? title;

  @override
  _ChatbotState createState() => _ChatbotState();
}

class _ChatbotState extends State<Chatbot> {
  final List<ChatMessage> _messages = <ChatMessage>[];
  final TextEditingController _textController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  late final GenerativeModel _model;
  late final ChatSession _chat;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _initGeminiAI();
  }

  void _initGeminiAI() {
    _model = FirebaseAI.googleAI().generativeModel(
      model: 'gemini-3.5-flash-lite', // <-- Ubah dari 'gemini-2.5-flash' ke ini
      systemInstruction: Content.system(
        'Kamu adalah asisten virtual yang empatik, hangat, dan suportif di aplikasi kesehatan mental bernama Psytalk. '
        'Jawablah selalu dalam bahasa Indonesia yang ramah, menenangkan, dan tidak menghakimi. '
        'Dengarkan cerita pengguna dengan baik, berikan dukungan emosional singkat, dan saran relaksasi ringan jika relevan.',
      ),
    );
    _chat = _model.startChat();

    // Pesan sambutan awal dari AI
    _messages.insert(
      0,
      const ChatMessage(
        text:
            "Halo! Aku teman ceritamu di Psytalk. Ada yang sedang kamu pikirkan atau rasakan hari ini?",
        name: "Bot",
        type: false,
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Widget _buildTextComposer() {
    return IconTheme(
      data: const IconThemeData(color: Colors.black),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          children: <Widget>[
            Flexible(
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Form(
                  key: formKey,
                  child: TextFormField(
                    validator: (String? value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Chat tidak dapat kosong';
                      }
                      return null;
                    },
                    controller: _textController,
                    onFieldSubmitted: (_) => _submit(),
                    decoration: const InputDecoration.collapsed(
                      hintText: "Kirim Pesan",
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.arrow_circle_up,
                size: 34,
                color: _isTyping ? Colors.grey : Colors.green,
              ),
              onPressed: _isTyping ? null : _submit,
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    final form = formKey.currentState;
    if (form != null && form.validate()) {
      _handleSubmitted(_textController.text.trim());
    }
  }

  Future<void> response(String query) async {
    setState(() {
      _isTyping = true;
    });

    try {
      // Mengirim pesan beserta konteks obrolan sebelumnya ke Gemini
      final res = await _chat.sendMessage(Content.text(query));
      final replyText = res.text ??
          "Maaf, aku sedang kesulitan merespons saat ini. Coba ceritakan lagi ya.";

      if (!mounted) return;
      setState(() {
        _messages.insert(
          0,
          ChatMessage(
            text: replyText.trim(),
            name: "Bot",
            type: false,
          ),
        );
      });
    } catch (e) {
      debugPrint("ERROR GEMINI AI: $e");
      if (!mounted) return;
      setState(() {
        _messages.insert(
          0,
          const ChatMessage(
            text:
                "Maaf, koneksi ke AI sedang terganggu. Pastikan internet aktif dan coba lagi.",
            name: "Bot",
            type: false,
          ),
        );
      });
    } finally {
      if (mounted) {
        setState(() {
          _isTyping = false;
        });
      }
    }
  }

  void _handleSubmitted(String text) {
    _textController.clear();
    ChatMessage message = ChatMessage(
      text: text,
      type: true,
    );
    setState(() {
      _messages.insert(0, message);
    });
    response(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[600],
      appBar: AppBar(
        backgroundColor: const Color(0xFF557A8C),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: Image.asset(
          'assets/images/logo2.png',
          fit: BoxFit.contain,
          height: 26,
        ),
      ),
      body: Column(
        children: <Widget>[
          Flexible(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              reverse: true,
              itemBuilder: (_, int index) => _messages[index],
              itemCount: _messages.length,
            ),
          ),
          if (_isTyping)
            const Padding(
              padding: EdgeInsets.only(left: 16, bottom: 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "AI sedang mengetik...",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),
          const Divider(height: 1.0),
          Padding(
            padding: const EdgeInsets.only(
                left: 15.0, right: 15, bottom: 20, top: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: _buildTextComposer(),
            ),
          ),
        ],
      ),
    );
  }
}

class ChatMessage extends StatelessWidget {
  const ChatMessage({
    Key? key,
    required this.text,
    this.name,
    required this.type,
  }) : super(key: key);

  final String text;
  final String? name;
  final bool type;

  List<Widget> otherMessage(BuildContext context) {
    return <Widget>[
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              margin: const EdgeInsets.only(top: 5.0),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontFamily: 'Roboto',
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> myMessage(BuildContext context) {
    return <Widget>[
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Container(
              decoration: const BoxDecoration(
                color: Color(0XFF6CB28E),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              margin: const EdgeInsets.only(top: 5.0),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontFamily: 'Roboto',
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: type ? myMessage(context) : otherMessage(context),
      ),
    );
  }
}
