import 'package:flutter/material.dart';

class FutureChatScreen extends StatefulWidget {
  final String goal;

  const FutureChatScreen({
    super.key,
    required this.goal,
  });

  @override
  State<FutureChatScreen> createState() =>
      _FutureChatScreenState();
}

class _FutureChatScreenState
    extends State<FutureChatScreen> {

  final TextEditingController controller =
      TextEditingController();

  bool typing = false;

  final List<Map<String, dynamic>>
      messages = [];

  @override
  void initState() {
    super.initState();

    messages.add({
      "ai": true,
      "text":
          "🔮 I checked your future for '${widget.goal}'. What is stopping you right now?"
    });
  }

  String reply(String input) {

    final q =
        input.toLowerCase();

    if (q.contains("tired")) {
      return "Don't finish everything. Finish one important task.";
    }

    if (q.contains("exam")) {
      return "Study the highest scoring topic first.";
    }

    if (q.contains("project")) {
      return "Reduce scope and finish one complete feature.";
    }

    if (q.contains("deadline")) {
      return "Ignore low priority work and execute the next important task.";
    }

    if (q.contains("motivation")) {
      return "Start for 10 minutes. Momentum grows after action.";
    }

    if (q.contains("interview")) {
      return "Practice introduction → questions → final confidence round.";
    }

    return "Future You predicts success if you begin now.";
  }

  Future<void> send() async {

    if (controller.text.trim().isEmpty) {
      return;
    }

    final text =
        controller.text;

    setState(() {

      messages.add({
        "ai": false,
        "text": text,
      });

      typing = true;

      controller.clear();
    });

    await Future.delayed(
      const Duration(
        milliseconds: 900,
      ),
    );

    setState(() {

      messages.add({
        "ai": true,
        "text": reply(text),
      });

      typing = false;
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      backgroundColor:
          const Color(
        0xFF0B1020,
      ),

      appBar: AppBar(

        elevation: 0,

        title:
            const Text(
          "🔮 Talk To Future You",
        ),
      ),

      body: Column(

        children: [

          Expanded(

            child:
                ListView.builder(

              padding:
                  const EdgeInsets.all(
                16,
              ),

              itemCount:
                  messages.length,

              itemBuilder:
                  (
                context,
                index,
              ) {

                final msg =
                    messages[index];

                final isAi =
                    msg["ai"];

                return Align(

                  alignment:
                      isAi
                          ? Alignment
                              .centerLeft
                          : Alignment
                              .centerRight,

                  child:
                      Container(

                    constraints:
                        const BoxConstraints(
                      maxWidth:
                          320,
                    ),

                    margin:
                        const EdgeInsets.only(
                      bottom:
                          12,
                    ),

                    padding:
                        const EdgeInsets.all(
                      16,
                    ),

                    decoration:
                        BoxDecoration(

                      color:
                          isAi
                              ? Colors.white10
                              : Colors.deepPurple,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child:
                        Text(
                      msg["text"],
                    ),
                  ),
                );
              },
            ),
          ),

          if (typing)

            const Padding(

              padding:
                  EdgeInsets.only(
                bottom: 10,
              ),

              child:
                  Text(
                "Future Me is thinking...",
              ),
            ),

          Container(

            padding:
                const EdgeInsets.all(
              14,
            ),

            child:
                Row(

              children: [

                Expanded(

                  child:
                      TextField(

                    controller:
                        controller,

                    decoration:
                        InputDecoration(

                      hintText:
                          "Ask Future Me...",

                      filled:
                          true,

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),
                      ),
                    ),

                    onSubmitted:
                        (_) =>
                            send(),
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                CircleAvatar(

                  radius: 28,

                  child:
                      IconButton(

                    onPressed:
                        send,

                    icon:
                        const Icon(
                      Icons.send,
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