import 'package:flutter/material.dart';
import 'not_found.dart';
import 'activity_screen.dart';
class AiChats extends StatefulWidget {
  const AiChats({super.key});

  @override
  State<AiChats> createState() => _AiChatsState();
}

class _AiChatsState extends State<AiChats> {
  int selectedIndex = 0;

  Widget buildTab(String title, int index) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6B6F76) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
//////////////////////////////
  Widget buildChatItem({
    required Color color,
    required Color backgroundColor,
    required IconData icon,
    required String title,
    required String subtitle,
    required BuildContext context,
  }) {
    return
      InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NotFound(),
              ),
            );
          },
      child: Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2B2B2B),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8A8A8A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.arrow_forward,
            color: Color(0xFF6B6B6B),
          ),
        ],
      ),
      )
    );
  }


//////////////////////////////////



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 230,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFF1E1E1E),
                borderRadius: BorderRadius.all(
                  Radius.circular(40),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                  onTap: () {
                    Navigator.push(
                    context,
                    MaterialPageRoute(
                    builder: (context) => const AddNewActivityScreen(),
                    ),
                    );
                    },
                 child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                  ),
                  ),


                  const SizedBox(height: 20),
                  const Text(
                    "My AI Chats",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3A3A3A),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildTab("AI", 0),
                        buildTab("Archieved", 1),
                        buildTab("Deleted", 2),
                      ],
                    ),
                  ),
                ],
              ),

            ),

///////////////////////
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              children: [
               const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Earlier Today",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFFF7A1A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView(
                    children: [
                      buildChatItem(
                        context: context,
                        backgroundColor: Colors.white,
                        color: Colors.black,
                        icon: Icons.notifications_none,
                        title: "How to bulk faster?",
                        subtitle: "8 new messages from Uplift.ai",
                      ),
                      buildChatItem(
                        context: context,
                        backgroundColor:const Color(0xFFFF7A1A),
                        color: Colors.white,
                        icon: Icons.fitness_center,
                        title: "Optimal Fitness Sch...",
                        subtitle: "Uplift Score is 87",
                      ),
                      buildChatItem(
                        context: context,
                        backgroundColor: const Color(0xFF2E6BFF),
                        color: Colors.white,
                        icon: Icons.water_drop,
                        title: "How much water daily?",
                        subtitle: "You need to drink 1500ml left.",
                      ),
                      buildChatItem(
                        context: context,
                        backgroundColor: const Color(0xFF84C814),
                        color: Colors.white,
                        icon: Icons.sports_gymnastics,
                        title: "Gaining muscle fast",
                        subtitle: "Upper Body Set Completed",
                      ),
                      buildChatItem(
                        context: context,
                        backgroundColor: const Color(0xFF8E35F6),
                        color: Colors.white,
                        icon: Icons.restaurant,
                        title: "Nutrition Upgrade",
                        subtitle: "Take 87g of protein!",
                      ),
                      buildChatItem(
                        context: context,
                        backgroundColor: const Color(0xFFF34A4A),
                        color: Colors.white,
                        icon: Icons.accessibility_new,
                        title: "Fitness Data Ready!",
                        subtitle: "Here’s fitness data for November",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )


          ],
        ),
      ),
    );
  }
}