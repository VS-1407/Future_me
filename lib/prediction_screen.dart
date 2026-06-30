import 'package:flutter/material.dart';
import 'future_chat_screen.dart';

class PredictionScreen extends StatelessWidget {
  final String goal;
  final double progress;
  final double hours;
  

  const PredictionScreen({
    super.key,
    required this.goal,
    required this.progress,
    required this.hours,
  });

  int calculateScore() {
    return ((progress * 0.6) + (hours * 4))
        .clamp(0, 100)
        .toInt();
  }

  String getRisk(int score) {
    if (score >= 80) return "🟢 Safe";
    if (score >= 50) return "🟡 Medium Risk";
    return "🔴 Critical";
  }

  String getPrediction(int score) {
    if (score >= 80) {
      return "You are progressing well.";
    }

    if (score >= 50) {
      return "You still have time to recover.";
    }

    return "Immediate action recommended.";
  }

  List<String> getPlan(String goal) {
    final g = goal.toLowerCase();

    if (g.contains("interview")) {
      return [
        "Research company",
        "Practice questions",
        "Prepare introduction",
      ];
    }

    if (g.contains("exam")) {
      return [
        "Revise important chapters",
        "Solve one mock test",
        "Review mistakes",
      ];
    }

    if (g.contains("project")) {
      return [
        "Complete core feature",
        "Test workflow",
        "Prepare demo",
      ];
    }

    return [
      "Start now",
      "Remove distractions",
      "Track progress",
    ];
  }

  List<String> getTimeline() {
    return [
      "Now → Start highest priority task",
      "+30 min → Complete first milestone",
      "+1 hr → Review progress",
      "Final → Finish confidently",
    ];
  }

  Map<String, dynamic> emergencyMode(
    int score,
  ) {
    if (score >= 70) {
      return {
        "title": "You are Safe",
        "time": "0 mins",
        "action":
            "Maintain momentum",
      };
    }

    if (score >= 40) {
      return {
        "title": "Recovery Mode",
        "time": "45 mins",
        "action":
            "Deep work session",
      };
    }

    return {
      "title":
          "Emergency Rescue",

      "time":
          "25 mins",

      "action":
          "Ignore everything and execute only the next task",
    };
  }

  String nextBestAction(
    int score,
    double hours,
  ) {

    if (score < 40) {
      return "Complete ONE task now. Ignore everything else.";
    }

    if (hours < 3) {
      return "Use remaining time only for high-impact work.";
    }

    if (score < 70) {
      return "Split work into 30-minute sessions.";
    }

    return "Stay consistent and finish early.";
  }

  String futureImpact(
    int score,
  ) {

    if (score >= 80) {
      return "If you continue this pace, you'll likely finish before deadline.";
    }

    if (score >= 50) {
      return "Delaying today may reduce completion chances significantly.";
    }

    return "Skipping today's work creates a high risk of missing your deadline.";
  }

  String rescueTask(
    String goal,
    int score,
  ) {
    final g =
        goal.toLowerCase();

    if (g.contains("exam")) {
      return "Study the most repeated topic first";
    }

    if (g.contains("project")) {
      return "Build one feature completely";
    }

    if (g.contains("interview")) {
      return "Practice 5 questions now";
    }

    if (score < 50) {
      return "Finish one small task immediately";
    }

    return "Complete the highest priority task";
  }

  List<String> autoSchedule(
    double hours,
  ) {

    if (hours <= 2) {
      return [
        "00–25 min → Deep Work",
        "25–30 min → Break",
        "30–60 min → Finish Core Task",
      ];
    }

    if (hours <= 5) {
      return [
        "Hour 1 → High Priority",
        "Hour 2 → Execution",
        "Hour 3 → Review",
        "Hour 4 → Buffer",
      ];
    }

    return [
      "Morning → Build",
      "Afternoon → Complete",
      "Evening → Final Review",
    ];
  }

  Map<String, dynamic> aiInsights(
    int score,
    double hours,
  ) {

    int focus =
        (score + (hours * 5))
            .clamp(0, 100)
            .toInt();

    String result;

    if (focus >= 85) {
      result =
          "High probability of success";
    } else if (focus >= 60) {
      result =
          "Moderate probability";
    } else {
      result =
          "High deadline risk";
    }

    return {
      "focus": focus,
      "result": result,
    };
  }

  String finalVerdict(
    int score,
  ) {

    if (score >= 85) {
      return "You are ahead of schedule.";
    }

    if (score >= 65) {
      return "You can still finish successfully.";
    }

    if (score >= 40) {
      return "Recovery is possible if you start now.";
    }

    return "High risk of missing the deadline.";
  }
  

  @override
  Widget build(
    BuildContext context,
  ) {
    
    final score =
        calculateScore();

    final emergency =
        emergencyMode(
      score,
    );

    final action =
    nextBestAction(
      score,
      hours,
    );

    final impact =
    futureImpact(
      score,
    );

    final instantTask =
    rescueTask(
      goal,
      score,
    );

    final schedule =
    autoSchedule(
      hours,
    );

    final insights =
    aiInsights(
      score,
      hours,
    );

    final verdict =
    finalVerdict(
      score,
    );

    return Scaffold(
      backgroundColor:
          const Color(
        0xFF0B1020,
      ),

      body:
          SafeArea(

        child:
            SingleChildScrollView(

          child:
              Padding(

            padding:
                const EdgeInsets.all(
              24,
            ),

            child:
                Column(

              crossAxisAlignment:
                  CrossAxisAlignment
                      .stretch,

              children: [

                Align(
                  alignment:
                      Alignment.centerLeft,

                  child:
                      IconButton(

                    onPressed:
                        () {
                      Navigator.pop(
                        context,
                      );
                    },

                    icon:
                        const Icon(
                      Icons.arrow_back,
                    ),
                  ),
                ),

                const Text(

                  "🔮 Future Me AI",

                  textAlign:
                      TextAlign.center,

                  style:
                      TextStyle(
                    fontSize:
                        34,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                const Text(
                  "Predict • Prioritize • Execute",
                  textAlign: TextAlign.center,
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

                    gradient:
                        LinearGradient(

                      colors: [

                        Colors.deepPurple
                            .withOpacity(
                          .25,
                        ),

                        Colors.blue
                            .withOpacity(
                          .15,
                        ),
                      ],
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      24,
                    ),
                  ),

                  child:

                      Row(

                    children: [

                      const Icon(
                        Icons.auto_awesome,
                        size: 34,
                      ),

                      const SizedBox(
                        width: 14,
                      ),

                      Expanded(

                        child:

                            Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            const Text(

                              "AI Productivity Companion",

                              style:
                                  TextStyle(

                                fontSize:
                                    18,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 6,
                            ),

                            Text(
                              "Predicting your outcome and generating a rescue plan.",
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

                Center(

                  child: SizedBox(

                    width: 230,
                    height: 230,

                    child: Stack(

                      alignment:
                          Alignment.center,

                      children: [

                        SizedBox(

                          width: 180,
                          height: 180,

                          child:
                              TweenAnimationBuilder<double>(

                            duration:
                                const Duration(
                              seconds: 2,
                            ),

                            tween:
                                Tween(

                              begin: 0.0,

                              end:
                                  score / 100,
                            ),

                            builder:
                                (
                              context,
                              value,
                              child,
                            ) {

                              return CircularProgressIndicator(

                                value:
                                    value,

                                strokeWidth:
                                    16,

                                backgroundColor:
                                    Colors.white10,
                              );
                            },
                          ),
                        ),

                        Column(

                          mainAxisSize:
                              MainAxisSize.min,

                          children: [

                            Text(

                              "$score%",

                              style:
                                  const TextStyle(

                                fontSize:
                                    54,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 8,
                            ),

                            Text(
                              getRisk(
                                score,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            Container(

                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration:
                                  BoxDecoration(

                                color:
                                    Colors.green
                                        .withOpacity(
                                  .2,
                                ),

                                borderRadius:
                                    BorderRadius.circular(
                                  20,
                                ),
                              ),

                              child:
                                  const Text(

                                "AI ACTIVE",

                                style:
                                    TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                Container(

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration:
                      BoxDecoration(

                    color:
                        Colors.green
                            .withOpacity(
                      .2,
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),

                  child:
                      const Text(
                    "AI ACTIVE",
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                _card(
                  "Goal",
                  Text(goal),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(
                  "Prediction",
                  Text(
                    getPrediction(
                      score,
                    ),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(
                  "🚨 Rescue Mode",

                  Column(
                    children:
                        getPlan(goal)
                            .map(
                              (e) =>
                                  ListTile(
                                leading:
                                    const Icon(
                                  Icons
                                      .check_circle,
                                ),
                                title:
                                    Text(
                                  e,
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(
                  "⏳ Timeline",

                  Column(
                    children:
                        getTimeline()
                            .map(
                              (e) =>
                                  ListTile(
                                leading:
                                    const Icon(
                                  Icons
                                      .timeline,
                                ),
                                title:
                                    Text(
                                  e,
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                  "⚡ Emergency Mode",

                  Column(

                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        emergency[
                            "title"],
                      ),

                      const SizedBox(
                        height:
                            10,
                      ),

                      Text(
                        "Focus: ${emergency["time"]}",
                      ),

                      const SizedBox(
                        height:
                            10,
                      ),

                      Text(
                        emergency[
                            "action"],
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                  "🧠 AI Decision",

                  Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      const Text(

                        "Recommended Next Step",

                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Text(
                        action,
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                  "🕒 Future Impact",

                  Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      const Text(

                        "If You Delay Today",

                        style:
                            TextStyle(

                          fontWeight:
                              FontWeight.bold,

                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Text(
                        impact,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      LinearProgressIndicator(

                        value:
                            score / 100,

                        minHeight:
                            10,
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                "🚀 Instant Rescue",

                Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                const Text(

                "Do This Right Now",

                style: TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
                ),
                ),

                const SizedBox(
                height: 14,
                ),

                Container(

                width:
                double.infinity,

                padding:
                const EdgeInsets.all(
                16,
                ),

                decoration:
                BoxDecoration(

                color:
                Colors.blue
                .withOpacity(
                0.15,
                ),

                borderRadius:
                BorderRadius.circular(
                16,
                ),
                ),

                child:

                Text(
                instantTask,
                ),
                ),

                ],
                ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                "📅 Auto Rescue Schedule",

                Column(

                children:

                schedule
                .map(

                (e) => Padding(

                padding:
                const EdgeInsets.only(
                bottom: 12,
                ),

                child:

                Row(

                children: [

                const Icon(
                Icons.schedule,
                ),

                const SizedBox(
                width: 10,
                ),

                Expanded(
                child:
                Text(
                e,
                ),
                ),

                ],
                ),
                ),
                )

                .toList(),

                ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                "🧠 AI Insights",

                Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                Text(
                "Focus Score",
                style:
                const TextStyle(
                fontWeight:
                FontWeight.bold,
                ),
                ),

                const SizedBox(
                height: 12,
                ),

                LinearProgressIndicator(

                value:
                insights["focus"] /
                100,

                minHeight:
                12,
                ),

                const SizedBox(
                height: 14,
                ),

                Text(
                "${insights["focus"]}%"
                ),

                const SizedBox(
                height: 14,
                ),

                Text(
                insights["result"],
                ),

                ],
                ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                  "🏆 Productivity Summary",

                  Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Row(

                        children: [

                          const Icon(
                            Icons.flag,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Expanded(

                            child: Text(
                              "Goal: $goal",
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 14,
                      ),

                      Row(

                        children: [

                          const Icon(
                            Icons.analytics,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Text(
                            "Score: $score%",
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 14,
                      ),

                      Row(

                        children: [

                          const Icon(
                            Icons.psychology,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Expanded(
                            child:
                                Text(
                              action,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 14,
                      ),

                      Row(

                        children: [

                          const Icon(
                            Icons.bolt,
                          ),

                          const SizedBox(
                            width: 10,
                          ),

                          Expanded(
                            child:
                                Text(
                              instantTask,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                _card(

                  "🎯 Final Outcome",

                  Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(

                        verdict,

                        style:
                            const TextStyle(

                          fontSize: 24,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 14,
                      ),

                      ClipRRect(

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),

                        child:
                            LinearProgressIndicator(

                          value:
                              score / 100,

                          minHeight:
                              18,

                          backgroundColor:
                              Colors.white10,
                        ),
                      ),

                      const SizedBox(
                        height: 14,
                      ),

                     Container(

                    padding:
                    const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                    ),

                    decoration:
                    BoxDecoration(

                    color:
                    score >= 70
                    ? Colors.green.withOpacity(.2)

                    : score >= 40
                    ? Colors.orange.withOpacity(.2)

                    : Colors.red.withOpacity(.2),

                    borderRadius:
                    BorderRadius.circular(
                    30,
                    ),
                    ),

                    child:

                    Text(

                    "Execution Probability • $score%",

                    style:
                    const TextStyle(
                    fontWeight:
                    FontWeight.bold,
                    ),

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

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:
                            (_) =>
                                FutureChatScreen(
                          goal: goal,
                        ),
                      ),
                    );
                  },

                  child:
                      const Text(

                    "🚀 Execute My Rescue Plan",

                    style:
                        TextStyle(

                      fontSize: 18,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(
    String title,
    Widget child,
  ) {
    return Container(

      padding:
          const EdgeInsets.all(
        20,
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
          Column(

        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          Text(

            title,

            style:
                const TextStyle(
              fontSize:
                  20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          child,
        ],
      ),
    );
  }
}
