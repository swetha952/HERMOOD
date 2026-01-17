import 'package:flutter/material.dart';

void main() {
  runApp(const HerMoodApp());
}

class HerMoodApp extends StatelessWidget {
  const HerMoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HerMood',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const MoodHome(),
    );
  }
}

/* ---------------------------------------------------
   HOME SCREEN (STATEFUL)
--------------------------------------------------- */
class MoodHome extends StatefulWidget {
  const MoodHome({super.key});

  @override
  State<MoodHome> createState() => _MoodHomeState();
}

class _MoodHomeState extends State<MoodHome> {
  String currentImage = "assests/feelingseen.png";
  String currentMessage = "How are we feeling today?";
  Color backgroundColor = Colors.pink.shade50;

  void changeMood({
    required String image,
    required String message,
    required Color bgColor,
  }) {
    setState(() {
      currentImage = image;
      currentMessage = message;
      backgroundColor = bgColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "HerMood 🌸",
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      centerTitle: true,
      backgroundColor: Colors.pinkAccent,
    );
  }

  Widget _buildBody() {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildMoodImage(),
          const SizedBox(height: 24),
          _buildMessage(),
          const SizedBox(height: 36),
          _buildButtons(),
        ],
      ),
    );
  }

  Widget _buildMoodImage() {
    return SizedBox(
      height: 220,
      width: 220,
      child: Image.asset(
        currentImage,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        currentMessage,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildButtons() {
    return Wrap(
      spacing: 14,
      runSpacing: 14,
      alignment: WrapAlignment.center,
      children: [
        MoodButton(
          text: "Deadline Mode",
          color: Colors.redAccent,
          onTap: () => changeMood(
            image: "assests/deadline.png",
            message: "Deadlines everywhere. Brain not cooperating.",
            bgColor: Colors.red.shade50,
          ),
        ),
        MoodButton(
          text: "Feeling Seen",
          color: Colors.pinkAccent,
          onTap: () => changeMood(
            image: "assests/feelingseen.png",
            message: "Someone noticed my effort today.",
            bgColor: Colors.pink.shade100,
          ),
        ),
        MoodButton(
          text: "Burnt Out",
          color: Colors.blueGrey,
          onTap: () => changeMood(
            image: "assests/burnout3.png",
            message: "Physically here. Mentally asleep.",
            bgColor: Colors.blueGrey.shade50,
          ),
        ),
        MoodButton(
          text: "Main Character",
          color: Colors.deepPurple,
          onTap: () => changeMood(
            image: "assests/main.png",
            message: "Main character energy activated.",
            bgColor: Colors.purple.shade50,
          ),
        ),
      ],
    );
  }
}

class MoodButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onTap;

  const MoodButton({
    super.key,
    required this.text,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        elevation: 5,
        padding: const EdgeInsets.symmetric(
          horizontal: 22,
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}














