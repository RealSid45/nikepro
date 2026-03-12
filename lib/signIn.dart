import 'package:flutter/material.dart';
import 'package:nikepro/confirmation.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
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
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 50,
                      width: 50,
                      child: Image.asset("assets/images/JordanB.png"),
                    ),
                  ],
                ),

                const SizedBox(height: 32),


                const Text(
                  "Enter your email to join\nus or sign in.",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                ),

                const SizedBox(height: 8),


                Row(
                  children: [
                    const Text("India"),
                    const SizedBox(width: 8),
                    TextButton(onPressed: () {}, child: const Text("Change")),
                  ],
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: "Email*",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter a valid email";
                    } else if (!RegExp(
                      r'^[^@]+@[^@]+\.[^@]+',
                    ).hasMatch(value)) {
                      return "Please enter a valid email address";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 40),

                const Text("By continuing, I agree to Nike's"),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: const Text("Privacy Policy"),
                    ),
                    const Text("and"),
                    TextButton(
                      onPressed: () {},
                      child: const Text("Terms of Use"),
                    ),
                  ],
                ),

                const SizedBox(height: 24),


                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Confirmation(
                              email: emailController.text.trim(),
                            ),
                          ),
                        );
                      } else{
                      SnackBar snackBar = SnackBar(
                      duration: const Duration(seconds: 2),
                      backgroundColor: Colors.red,
                      content: const Text("Enter Complete And Valid Credentials"),
                      action: SnackBarAction(
                      label: "Ok",
                      textColor: Colors.white,
                      onPressed: () {},
                      ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                      minimumSize: const Size(120, 50),
                    ),
                    child: const Text("Continue"),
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
