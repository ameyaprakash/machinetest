import 'package:flutter/material.dart';

import 'package:sampleexam/view/screen/homescreen/home_screen.dart';
import 'package:sampleexam/view/screen/login/signup_page.dart';
import 'package:sampleexam/view/screen/login/widgets/textfiledinput.dart';
import 'package:sampleexam/view/services/authentication.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  void login() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    
    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Enter a valid email")));
      return;
    }
    if (password.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Enter password")));
      return;
    }

    setState(() => isLoading = true);

    String res = await AuthService().login(email, password);

    setState(() => isLoading = false);

    if (res == "success") {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(res)));
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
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
            "assets/images/weatherlogin.png", 
            fit: BoxFit.cover,
          ),
        ),

        
        SafeArea(
          child: SingleChildScrollView(
            child: SizedBox(
              height: height, 
              width: width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end, 
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        
                        TextFiledinpute(
                            textEditingController: emailController,
                            hintText: "Enter your email",
                            icon: Icons.email),
                        const SizedBox(height: 20),
                        TextFiledinpute(
                            textEditingController: passwordController,
                            hintText: "Enter your password",
                            icon: Icons.lock),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "Forgot Password?",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                 onPressed: isLoading ? null : login,
               style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
               padding: EdgeInsets.symmetric(horizontal: 80, vertical: 15), 
             shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(30),
    ),
    elevation: 5, 
  ),
          child: Text(
          isLoading ? "Loading..." : "Login",
          style: TextStyle(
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
                              "Don't have an account?",
                              
                              style: TextStyle(fontSize: 16,
                              color: Colors.white
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SignUpPage()),
                                );
                              },
                              child: Text(
                                " SignUp",
                                style: TextStyle(
                                  color: Colors.amber,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 100,)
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


