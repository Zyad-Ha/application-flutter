import 'package:flutter/material.dart';
import 'package:library_app/services/api_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    usernameController.dispose();
    passwordController.dispose();
  }

  void _login() async {
    final success = await ApiService.loginUser(
      userName: usernameController.text.trim(),
      password: passwordController.text,
    );
    if (!mounted) {
      return;
    }
    if (success) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 233, 233, 233),
      appBar: AppBar(
        backgroundColor: Colors.blueGrey.shade400,
        centerTitle: true,
        title: Text(
          'Login',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 80,
                  backgroundColor: Colors.blueGrey,
                  child: Icon(Icons.person, size: 80, color: Colors.black54),
                ),
                SizedBox(height: 10),
                Text('Welcome Back!', style: TextStyle(fontSize: 40)),
                Text(
                  'login to continue your journey',
                  style: TextStyle(fontSize: 19, color: Colors.black45),
                ),
                SizedBox(height: 12),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    label: Text('email'),
                  ),
                  controller: usernameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'This field is required';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 12),
                TextFormField(
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    label: Text('password'),
                  ),
                  obscureText: true,
                  controller: passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'This field is required';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushNamed(context, '/library');
                    }
                  },
                  child: Text('Login'),
                ),
                SizedBox(height: 6),
                TextButton(
                  onPressed: () => {Navigator.popAndPushNamed(context, '/')},
                  child: Text("Doesn't have an account? Register"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
