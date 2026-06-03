import 'package:flutter/material.dart';

class TextFormFieldWidget extends StatefulWidget {
  const TextFormFieldWidget({super.key});

  @override
  State<TextFormFieldWidget> createState() => _TextFormFieldWidgetState();
}

String? _validUserName(String? data) {
  String? msg;
  if (data!.isEmpty) {
    msg = "Field Can Not Bee Empty !";
  } else if (data.length > 10) {
    msg = "U-name Can Not Bee greater Than 10 !";
  }

  return msg;
}

String? _validEmail(String? email) {
  final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  String? msg;

  if (email!.isEmpty) {
    msg = "E-mail Can Not Bee Empty !";
  } else if (!emailRegex.hasMatch(email)) {
    msg = "Invalid E-mail !";
  }

  return msg;
}

class _TextFormFieldWidgetState extends State<TextFormFieldWidget> {
  // --- Controllers ---
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();

  // --- Keys ---
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // --- Valriabls ---
  String? _username;
  String? _email;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        autovalidateMode: AutovalidateMode.always,
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _usernameController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "U-name",
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ),
                border: const OutlineInputBorder(),
              ),
              validator: (value) => _validUserName(value),
              onSaved: (newValue) {
                _username = newValue;
              },
            ),

            SizedBox(height: 10),

            TextFormField(
              // autovalidateMode: AutovalidateMode.always,
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "E-mail",
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ),
                border: const OutlineInputBorder(),
              ),
              validator: (value) => _validEmail(value),
              onSaved: (newValue) {
                _email = newValue;
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();
                  debugPrint(
                    'Data Valide : \n U-name : $_username \n E-mail : $_email',
                  );
                }
              },
              child: const Text("Action"),
            ),
          ],
        ),
      ),
    );
  }
}
