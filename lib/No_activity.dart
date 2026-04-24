import 'package:flutter/material.dart';
import 'activity_screen.dart';
class NoActivity extends StatefulWidget {
  const NoActivity({super.key});

  @override
  State<NoActivity> createState() => _NoActivityState();
}

class _NoActivityState extends State<NoActivity> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(
              'assets/images/man_run.jpg',
              fit: BoxFit.cover,
            ),
          ),
         const Positioned(
            bottom: 140,
            left: 20,
            right: 20,
            child: Column(
              children:  [
                Text(
                  "No Activities",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  "You have 0 activities. Create a new one and start tracking your fitness activity.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,

              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // const Text(
                  //   "No Activities",
                  //   style: TextStyle(
                  //     fontSize: 30,
                  //     fontWeight: FontWeight.w800,
                  //   ),
                  //   textAlign: TextAlign.center,
                  // ),
                  // const SizedBox(height: 10),
                  // const Text(
                  //   "You have 0 activities. Create a new one and start tracking your fitness activity.",
                  //   style: TextStyle(
                  //     fontSize: 16,
                  //     color: Color(0xFF686868),
                  //   ),
                  //   textAlign: TextAlign.center,
                  // ),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AddNewActivityScreen()),
                        );
                      },
                      icon: const Text(
                        "Add New Activity",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                      label: const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF7A1A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}