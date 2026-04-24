import 'package:flutter/material.dart';
import 'Ai_chats.dart';
import 'No_activity.dart';
class NotFound extends StatefulWidget {
  const NotFound({super.key});

  @override
  State<NotFound> createState() => _NotFoundState();
}

class _NotFoundState extends State<NotFound> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade400),
                  color: Colors.white,
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AiChats()),
                    );
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 80),
            Image.asset('assets/images/not_found.png',
            width: 352,
              height: 352,
            ),
            const SizedBox(height: 10),
             const Text("Not Found",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.center,
              ),
            const SizedBox(height: 10),
            const Text("Hey you don’t have permission",
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF686868)
            ),
            ),
            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NoActivity()),
                );
              },
              icon: const Icon(Icons.support_agent, size: 16),
              label: const Text("Contact Support"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.withOpacity(0.08),
                foregroundColor: Colors.red,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: BorderSide(color: Colors.red.withOpacity(0.2)),
                ),
              ),
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: 345,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NoActivity()),
                  );
                },
                icon: const Text(
                  "Take me home",
                  style: TextStyle(
                    fontSize: 20,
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

    );
  }
}