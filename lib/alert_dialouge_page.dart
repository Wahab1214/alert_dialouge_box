import 'package:flutter/material.dart';

class AlertDialougePage extends StatefulWidget {
  const AlertDialougePage({super.key});

  @override
  State<AlertDialougePage> createState() => _AlertDialougePageState();
}

class _AlertDialougePageState extends State<AlertDialougePage> {
  Future<void> showAlertDialoge() async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[800],
          title: Text(
            'Simple Alert Dialog Box',
            style: TextStyle(color: Colors.white),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                Text('Welcome to frova', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                'Ok',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Alert Dialogs'),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showAlertDialoge();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: Text('Display Simple Alert dialog'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return DisplayAdvanceCustomAlertDialog();
                  },
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: Text('Display Custom Alert Dialog'),
            ),
          ],
        ),
      ),
    );
  }
}

class DisplayAdvanceCustomAlertDialog extends StatelessWidget {
  const DisplayAdvanceCustomAlertDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.grey[800],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      // Ye zaroori hai taaki CircleAvatar dialog ke bahar dikhe
      clipBehavior: Clip.none,
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          // Container ki height remove kar di hai taaki overflow na ho
          Container(
            padding: const EdgeInsets.fromLTRB(20, 70, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Content ke hisaab se height lega
              children: [
                const Text(
                  'Welcome to frova',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Your custom alert is now fixed!',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff2f8d46),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Ok', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
          // CircleAvatar with working Image Link
          Positioned(
            top: -50,
            child: CircleAvatar(
              backgroundColor: const Color(0xff2f8d46),
              radius: 50,
              child: Padding(
                padding: const EdgeInsets.all(5), // Border effect ke liye
                child: ClipOval(
                  child: Image.network(
                    'https://cdn-icons-png.flaticon.com/512/4712/4712035.png', // Working Robot/Assistant Icon
                    height: 80,
                    width: 80,
                    fit: BoxFit.cover,
                    // Error handling agar internet na ho
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.person, size: 50, color: Colors.white);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}