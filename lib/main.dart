import 'package:flutter/material.dart';
import 'prediction_screen.dart';

void main() {
  runApp(const FutureMe());
}

class FutureMe extends StatelessWidget {
  const FutureMe({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        brightness: Brightness.dark,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),

      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final goalController =
      TextEditingController();

  double progress = 20;

  double hours = 2;

  int successChance() {
    return (
      (progress * .7) +
      (hours * 4)
    )
        .clamp(
          0,
          100,
        )
        .toInt();
  }

  @override
  void initState() {
    super.initState();

    Future.delayed(

      const Duration(
        milliseconds: 500,
      ),

      () {

        if (!mounted) {
          return;
        }

        showDialog(

          context: context,

          builder: (_) {

            return AlertDialog(

              title:
                  const Text(
                "🔮 Welcome",
              ),

              content:
                  const Text(
                "Future Me predicts deadline risk and helps you recover before time runs out.",
              ),

              actions: [

                TextButton(

                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },

                  child:
                      const Text(
                    "Start",
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    final chance =
        successChance();

    return Scaffold(

      backgroundColor:
          const Color(
        0xFF0B1020,
      ),

      body:
          SafeArea(

        child:
            SingleChildScrollView(

          padding:
              const EdgeInsets.all(
            24,
          ),

          child:
              Column(

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              const SizedBox(
                height: 20,
              ),

              const Text(

                "🔮 Future Me",

                style:
                    TextStyle(

                  fontSize: 36,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              const Text(
                "Predict your future before deadlines hit",
              ),

              const SizedBox(
                height: 30,
              ),

              Container(

                padding:
                    const EdgeInsets.all(
                  20,
                ),

                decoration:
                    BoxDecoration(

                  gradient:
                      LinearGradient(

                    colors: [

                      Colors
                          .deepPurple
                          .withOpacity(
                        .3,
                      ),

                      Colors.blue
                          .withOpacity(
                        .2,
                      ),
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(
                    24,
                  ),
                ),

                child:
                    Column(

                  children: [

                    TextField(

                      controller:
                          goalController,

                      decoration:
                          InputDecoration(

                        labelText:
                            "Enter Goal",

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
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                      children: [

                        const Text(
                          "Progress",
                        ),

                        Chip(
                          label:
                              Text(
                            "${progress.toInt()}%",
                          ),
                        ),
                      ],
                    ),

                    Slider(

                      value:
                          progress,

                      max:
                          100,

                      onChanged:
                          (
                        value,
                      ) {

                        setState(
                          () {

                            progress =
                                value;
                          },
                        );
                      },
                    ),

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                      children: [

                        const Text(
                          "Hours Available",
                        ),

                        Chip(
                          label:
                              Text(
                            "${hours.toInt()} hrs",
                          ),
                        ),
                      ],
                    ),

                    Slider(

                      value:
                          hours,

                      min:
                          1,

                      max:
                          12,

                      onChanged:
                          (
                        value,
                      ) {

                        setState(
                          () {

                            hours =
                                value;
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 24,
              ),

              Container(

                padding:
                    const EdgeInsets.all(
                  18,
                ),

                decoration:
                    BoxDecoration(

                  color:
                      Colors.white10,

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),

                child:
                    Row(

                  children: [

                    const Icon(
                      Icons.bolt,
                      size: 34,
                    ),

                    const SizedBox(
                      width: 16,
                    ),

                    Expanded(

                      child:
                          Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          const Text(

                            "Today's Success Chance",

                            style:
                                TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                            height: 6,
                          ),

                          Text(

                            "$chance%",

                            style:
                                const TextStyle(

                              fontSize: 28,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  minimumSize:
                      const Size(
                    double.infinity,
                    70,
                  ),

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),
                ),

                onPressed: () {

                  if (goalController
                      .text
                      .trim()
                      .isEmpty) {

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(

                      const SnackBar(

                        content:
                            Text(
                          "Enter a goal first",
                        ),
                      ),
                    );

                    return;
                  }

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:
                          (_) {

                        return PredictionScreen(

                          goal:
                              goalController.text,

                          progress:
                              progress,

                          hours:
                              hours,
                        );
                      },
                    ),
                  );
                },

                child:
                    const Text(

                  "🚀 Predict My Future",

                  style:
                      TextStyle(

                    fontSize:
                        18,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(
                height: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}