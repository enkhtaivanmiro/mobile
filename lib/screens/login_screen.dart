import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'prescription_form_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String username = '';
  String password = '';

  // Mocked user database (in-memory)
  final Map<String, String> _mockUsers = {
    'doctor1': 'password123'
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column( // Level 3 nesting visible here
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Дижитал Эмийн Жор', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      Text('Нэвтрэх', style: TextStyle(color: Color(0xFF555555))),
                      SizedBox(height: 16),
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Хэрэглэгчийн нэр'),
                        onSaved: (v) => username = v ?? '',
                        validator: (v) => (v == null || v.isEmpty) ? 'Оруулна уу' : null,
                      ),
                      SizedBox(height: 12),
                      TextFormField(
                        decoration: InputDecoration(labelText: 'Нууц үг'),
                        obscureText: true,
                        onSaved: (v) => password = v ?? '',
                        validator: (v) => (v == null || v.isEmpty) ? 'Оруулна уу' : null,
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _formKey.currentState!.save();
                                  // mock login
                                  if (_mockUsers.containsKey(username) && _mockUsers[username] == password) {
                                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PrescriptionFormScreen(doctorName: username)));
                                  } else {
                                    // show error
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Нэвтрэл амжилтгүй. (Mock)')));
                                  }
                                }
                              },
                              child: Text('Нэвтрэх'),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen()));
                        },
                        child: Text('Шинээр бүртгүүлэх'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
