import 'package:comfomed/pages/forgot_password.dart';
import 'package:comfomed/pages/home_page.dart';
import 'package:comfomed/pages/profile_sign_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final key = GlobalKey<FormState>();
  bool isValid = false;
  bool isValid1 = false;
  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(
          "Login",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26),
        child: Column(
          children: [
            Form(
              key: key,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 20),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          isValid = false;
                        });
                        return 'Iltimos, email kiriting';
                      }
                      if (!value.contains("@")) {
                        return "Email xato kiritildi";
                      } else {
                        setState(() {
                          isValid = true;
                        });
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: isValid ? Color(0xFF199A8E) : Colors.grey,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: isValid ? Color(0xFF199A8E) : Colors.grey,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      prefixIcon: Icon(CupertinoIcons.mail),
                      suffixIcon: isValid
                          ? Icon(
                              CupertinoIcons.checkmark_alt_circle,
                              color: Color(0xFF199A8E),
                            )
                          : null,
                      hintText: "Email kiriting",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    obscureText: isPasswordHidden,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          isValid1 = false;
                        });
                        return 'Parolni kiriting';
                      }
                      if (value.length <= 7) {
                        setState(() {
                          isValid1 = false;
                        });
                        return "parol sakkizta belgidan iborat bolishi kerak";
                      } else {
                        setState(() {
                          isValid1 = true;
                        });
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: isValid1 ? Color(0xFF199A8E) : Colors.grey,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: isValid1 ? Color(0xFF199A8E) : Colors.grey,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      prefixIcon: Icon(CupertinoIcons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isPasswordHidden
                              ? CupertinoIcons.eye_slash
                              : CupertinoIcons.eye,
                        ),
                        onPressed: () {
                          setState(() {
                            isPasswordHidden = !isPasswordHidden;
                          });
                        },
                      ),
                      hintText: "Parolni kiriting",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassword()));
                    },
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Parolni unutdingizmi?",
                        style: TextStyle(color: Color(0xFF199A8E)),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF199A8E),
                      ),
                      onPressed: () {
                        if (key.currentState!.validate()) {
                          showDialog(
                            context: context,
                            builder: (context) => Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                height: 360,
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(height: 15,),
                                        Icon(
                                          CupertinoIcons.check_mark_circled_solid,
                                          color: Color(0xFF199A8E),
                                          size: 70,
                                        ),
                                        SizedBox(height: 40,),
                                        Text(
                                          "Xush kelibsiz",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 10,),
                                        Text(
                                          "Siz yana NeoMed ilovasiga muvaffaqiyatli kirdingiz",
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 25,),
                                        SizedBox(
                                          width: 160,
                                          height: 50,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                                backgroundColor: Color(0xFF199A8E)
                                            ),
                                            onPressed: () {
                                              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>HomePage()), (route) => false, );
                                            },
                                            child: Text(
                                              "Bosh sahifa",
                                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                        setState(() {
                          if (key.currentState!.validate()) {
                            setState(() {
                              isValid = true;
                            });
                          } else {
                            setState(() {
                              isValid = false;
                            });
                          }
                        });
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Hisobingiz mavjud emasmi?",
                    style: TextStyle(color: Colors.grey),
                  ),
                  TextSpan(
                    text: " Ro'yxatdan o'tish",
                    style: TextStyle(
                      color: Color(0xFF199A8E),
                      // decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileSignPage()));
                      },
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Text("YOKI", style: TextStyle(color: Colors.grey, fontSize: 18)),
            SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                onPressed: () {},
                child: Row(
                  children: [
                    Image.asset("assets/images/Google.png"),
                    SizedBox(width: 40),
                    Text(
                      "Google orqali ro'yxatdan o'tish",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                onPressed: () {},
                child: Row(
                  children: [
                    Image.asset("assets/images/Apple.png"),
                    SizedBox(width: 40),
                    Text(
                      "Aplle orqali ro'yxatdan o'tish",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                onPressed: () {},
                child: Row(
                  children: [
                    Image.asset("assets/images/Facebook.png"),
                    SizedBox(width: 40),
                    Text(
                      "Facebook orqali ro'yxatdan o'tish",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
