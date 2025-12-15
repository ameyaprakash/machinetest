
import 'package:flutter/material.dart';
import 'package:sampleexam/view/services/authentication.dart';
import 'package:sampleexam/view/screen/login/login_screen.dart';
import 'package:sampleexam/view/screen/login/widgets/textfiledinput.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isLoading = false;

  Future<void> signUp() async {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields are required")),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    setState(() => isLoading = true);

    String res = await AuthService().signUp(name, email, password);

    setState(() => isLoading = false);

    if (res == "success") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res)));
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          
          SizedBox(
            height: height,
            width: width,
            child: Image.asset(
              "assets/images/sunnyweather.png", 
              fit: BoxFit.cover,
            ),
          ),

          
          SafeArea(
            child: SingleChildScrollView(
              child: SizedBox(
                height: height,
                width: width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center, 
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Column(
                        children: [
                          TextFiledinpute(
                            textEditingController: nameController,
                            hintText: "Name",
                            icon: Icons.person,
                          ),
                          const SizedBox(height: 10),
                          TextFiledinpute(
                            textEditingController: emailController,
                            hintText: "Email",
                            icon: Icons.email,
                          ),
                          const SizedBox(height: 10),
                          TextFiledinpute(
                            textEditingController: passwordController,
                            hintText: "Password",
                            icon: Icons.lock,
                            isPass: true,
                          ),
                          const SizedBox(height: 10),
                          TextFiledinpute(
                            textEditingController: confirmPasswordController,
                            hintText: "Confirm Password",
                            icon: Icons.lock,
                            isPass: true,
                          ),
                          const SizedBox(height: 20),

                          
                          ElevatedButton(
                            onPressed: isLoading ? null : signUp,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 5,
                            ),
                            child: Text(
                              isLoading ? "Loading..." : "Sign Up",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                            
                            const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account?",
                              
                              style: TextStyle(fontSize: 16,
                              color: Colors.black
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => LoginPage()),
                                );
                              },
                              child: Text(
                                " Login",
                                style: TextStyle(
                                  color: Colors.amber,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            )
                          ],
                        ),

                          // const SizedBox(height: 20),
                          // TextButton(
                          //   onPressed: () {
                          //     Navigator.pushReplacement(
                          //       context,
                          //       MaterialPageRoute(builder: (_) => const LoginPage()),
                          //     );
                          //   },
                          //   child: const Text(
                          //     "Already have an account? Login",
                          //     style: TextStyle(color: Colors.white), 
                          //   ),
                          // ),
                        ],
                      ),
                    ),

                    
                   SizedBox(height: 100,),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
