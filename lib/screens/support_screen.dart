import 'package:flutter/material.dart';
import '../widgets/app_button.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final subject = TextEditingController();
  final message = TextEditingController();

  void submit() {
    if (subject.text.isEmpty || message.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    subject.clear();
    message.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Support request submitted')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feedback & Support')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.support_agent, size: 90, color: Color(0xff2B59FF)),
          const SizedBox(height: 16),
          const Text(
            'How can we help you?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: subject,
            decoration: const InputDecoration(
              labelText: 'Subject',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: message,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Message',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          AppButton(
            text: 'Submit Feedback',
            icon: Icons.send,
            onPressed: submit,
          ),
          const SizedBox(height: 20),
          const Card(
            child: ListTile(
              leading: Icon(Icons.email_outlined),
              title: Text('support@laptopharbor.com'),
              subtitle: Text('Average response time: 24 hours'),
            ),
          ),
        ],
      ),
    );
  }
}
