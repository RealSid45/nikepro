import 'package:flutter/material.dart';
import 'package:nikepro/signedIn.dart';

class Confirmation2 extends StatefulWidget {
  final String email;

  Confirmation2({super.key, required this.email});

  @override
  State<Confirmation2> createState() => _Confirmation2State();
}

class _Confirmation2State extends State<Confirmation2> {
  final TextEditingController passwordController = TextEditingController();
  bool obscureText1 = true;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      height: 75,
                      width: 75,
                      child: Image.asset("assets/images/NikeB.png"),
                    ),
                    SizedBox(width: 8),
                    SizedBox(
                      height: 50,
                      width: 50,
                      child: Image.asset("assets/images/JordanB.png"),
                    ),
                  ],
                ),
                SizedBox(height: 32),
                Text(
                  "What's your password?",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      widget.email,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                    SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Edit",
                        style: TextStyle(color: Colors.blueAccent),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                TextFormField(
                  controller: passwordController,
                  obscureText: obscureText1,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: "Password*",
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          obscureText1 = !obscureText1;
                        });
                      },
                      icon: Icon(
                        obscureText1
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter a valid password";
                    }
                    final hasUpper = RegExp(r'[A-Z]');
                    final hasLower = RegExp(r'[a-z]');
                    final hasDigit = RegExp(r'\d');
                    final hasSpecial = RegExp(r'[!@#$%^&*(),.?":{}|<>]');

                    if (value.length < 8) {
                      return "Password must be at least 8 characters";
                    } else if (!hasUpper.hasMatch(value)) {
                      return "Password must include an uppercase letter";
                    } else if (!hasLower.hasMatch(value)) {
                      return "Password must include a lowercase letter";
                    } else if (!hasDigit.hasMatch(value)) {
                      return "Password must include a number";
                    } else if (!hasSpecial.hasMatch(value)) {
                      return "Password must include a special character";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                TextButton(onPressed: () {}, child: Text("Forgot Password?")),
                SizedBox(height: 16),
                Center(
                  child: Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignedIn(
                                  password: passwordController.text.trim(),
                                  pin: "",
                                ),
                              ),
                            );
                          } else {
                            SnackBar snackBar = SnackBar(
                              duration: const Duration(seconds: 2),
                              backgroundColor: Colors.red,
                              content: const Text(
                                "Enter Complete And Valid Credentials",
                              ),
                              action: SnackBarAction(
                                label: "Ok",
                                textColor: Colors.white,
                                onPressed: () {},
                              ),
                            );
                            ScaffoldMessenger.of(context)
                                .showSnackBar(snackBar);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                          minimumSize: Size(350, 60),
                        ),
                        child: Text(
                          "Sign In",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                            side: BorderSide(color: Colors.black),
                          ),
                          minimumSize: Size(350, 60),
                        ),
                        child: Text(
                          "Use a One-Time Code",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
