import 'package:flutter/material.dart';
import 'package:gemini_ai_integrated/gemini_service.dart';

void main() {
  runApp(const GeminiApp());
}

class GeminiApp extends StatefulWidget {
  const GeminiApp({super.key});

  @override
  State<GeminiApp> createState() => _GeminiAppState();
}

class _GeminiAppState extends State<GeminiApp> {
  final TextEditingController _controller = TextEditingController();
  String _response = "";
  late GeminiService _geminiService;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    const apiKey = "AIzaSyARPzFybR3ohtOr71zdsfefZYOVEEtOVMg";
    _geminiService = GeminiService(apiKey);
  }
  Future<void> _sendPrompt() async {
    final prompt = _controller.text;
    if(prompt.isEmpty) return;
    setState(() {
      _response = "Loading...";
    });
    final result = await _geminiService.generateText(prompt);
    setState(() {
      _response = result;
    });
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gemini Ai Integration',
      home: Scaffold(
        appBar: AppBar(title: Text("Gemini Ai in Flutter"),),
        body: Padding(
            padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Ask Gemini",
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(
                  onPressed: _sendPrompt,
                  child: Text("Send")
              ),
              SizedBox(height: 20,),
              Expanded(
                  child: SingleChildScrollView(
                    child: Text(_response),
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
}

