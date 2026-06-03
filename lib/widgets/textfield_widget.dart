import 'package:flutter/material.dart';

class TextFieldWidget extends StatefulWidget {
  const TextFieldWidget({super.key});

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  // --- Controllers ---
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // --- Username Field ---
          TextField(
            controller: _usernameController,
            decoration: const InputDecoration(
              labelText: "Username",
              filled: true,
              fillColor: Colors.grey,
              icon: Icon(Icons.import_contacts),
              suffixIcon: Icon(Icons.person_2_outlined),
              prefixIcon: Icon(Icons.mode_edit_outlined),
              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
          ),
          const SizedBox(height: 20),

          // --- Email Field ---
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: "E-mail",
              hintStyle: const TextStyle(color: Colors.indigo),
              border: const OutlineInputBorder(),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green, width: 2),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.red, width: 2),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // --- Message Field ---
          TextField(
            controller: _messageController,
            keyboardType: TextInputType.text,
            maxLength: 250,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: "Message",
              helperText: "Write your message here",
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => setState(() {}),
          ),
          const SizedBox(height: 40),

          // --- Button ---
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: () {
              debugPrint("E-mail: ${_emailController.text}");
            },
            child: const Text("Print E-mail Field"),
          ),
          const SizedBox(height: 20),

          // --- Display Message ---
          Text("Message: ${_messageController.text}"),
        ],
      ),
    );
  }
}
