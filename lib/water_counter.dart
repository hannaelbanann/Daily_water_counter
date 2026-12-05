
import 'package:flutter/material.dart';

class WaterCounter extends StatefulWidget {
  const WaterCounter({super.key});

  @override
  State<WaterCounter> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<WaterCounter> {
  int count = 0;

  String getStatusMessage() {
    if (count == 0) {
      return "Start your first cup!";
    } else if (count < 3) {
      return "Keep going 💪";
    } else if (count <= 4) {
      return "Almost there! 🔥";
    } else {
      return "Daily Goal Reached! 🎉";
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isGoalReached = count == 5;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00897B),
        centerTitle: true,
        title: const Text("Daily Drink Counter",
            style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2F1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF80CBC4)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Daily Hydration Goal",
                          style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,
                              color: Color(0xFF00796B))),
                      SizedBox(height: 5),
                      Text("Target: 5 Cups per day",
                          style: TextStyle(fontSize: 13,color: Colors.black54)),
                    ],
                  ),
                  Icon(Icons.local_cafe,color: Color(0xFF00897B),size: 32),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isGoalReached ? const Color(0xFF00897B) :
                  Colors.grey.shade300,width: isGoalReached ? 2.5 : 1),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Cups Consumed",
                        style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500)),
                    Container(
                      width: 140,
                      height: 140,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isGoalReached ? const Color(0xFFE0F2F1) :
                        const Color(0xFFF2F2F2),
                        borderRadius: BorderRadius.circular(20),
                        border: isGoalReached ? Border.all(color: const Color(0xFF00897B),
                            width: 2) : null,
                      ),
                      child: Text("$count",style: TextStyle(fontSize: 55,
                          fontWeight: FontWeight.bold,color: Color(0xFF00897B))),
                    ),
                    Text(getStatusMessage(),style: TextStyle(fontSize: 18,
                        fontWeight: isGoalReached ? FontWeight.bold :
                        FontWeight.w500,color: isGoalReached ? const Color(0xFF00897B) :
                        Colors.black87)),
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(

                              child: ElevatedButton(
                                onPressed: () {
                                  if (count > 0) {
                                    setState(() {
                                      count--;
                                    });
                                  }
                                },
                                style: ElevatedButton.styleFrom(backgroundColor:
                                const Color(0xFFEF5350),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(borderRadius:
                                    BorderRadius.circular(30))),
                                child: Text("-1 Cup",style:
                                TextStyle(color: Colors.white,fontSize: 16,fontWeight:
                                FontWeight.bold)),
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  if (count < 5) {
                                    setState(() {
                                      count++;
                                    });
                                  }
                                },
                                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00897B),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                                child: Text("+1 Cup",style:
                                TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold)),
                              ),
                            ),


                          ],
                        ),
                        SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                count = 0;
                              });
                            },
                            style:
                            ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF5A623)
                                ,padding: const EdgeInsets.symmetric(vertical: 14)
                                ,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                            child: Text("Reset",style:
                            TextStyle(color: Colors.white,fontSize: 16,fontWeight:
                            FontWeight.bold))),
                        ),],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

