import 'package:comfomed/pages/login_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class ProfileSignPage extends StatefulWidget {
  const ProfileSignPage({super.key});

  @override
  State<ProfileSignPage> createState() => _ProfileSignPageState();
}

class _ProfileSignPageState extends State<ProfileSignPage> {
  final key = GlobalKey<FormState>();
  bool isValid = false;
  bool isValid1 = false;
  bool isPasswordHidden = true;
  bool isChecked = false;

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
          "Ro'xatdan o'tish",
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
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        setState(() {
                          isValid = false;
                        });
                        return 'Ismingizni kiriting';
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
                      prefixIcon: Icon(CupertinoIcons.person),
                      suffixIcon: isValid
                          ? Icon(
                              CupertinoIcons.checkmark_alt_circle,
                              color: Color(0xFF199A8E),
                            )
                          : null,
                      hintText: "Ismingizni kiriting",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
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
                        return "Paro'lni kiriting";
                      }
                      if (value.length <= 7) {
                        setState(() {
                          isValid1 = false;
                        });
                        return "Paro'l sakkizta belgidan iborat bolishi kerak";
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
                      hintText: "Paro'lni kiriting",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Checkbox(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        side: BorderSide(color: Colors.grey),
                        value: isChecked,
                        activeColor: Color(0xFF199A8E),
                        checkColor: Colors.white,
                        focusColor: Colors.red,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value ?? false;
                          });
                        },
                      ),
                      SizedBox(height: 80),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "I agree to the medidoc ",
                                style: TextStyle(color: Colors.grey),
                              ),
                              TextSpan(
                                text: "Terms of service ",
                                style: TextStyle(color: Color(0xFF199A8E)),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileSignPage()));
                                  },
                              ),
                              TextSpan(
                                text: "and ",
                                style: TextStyle(color: Colors.grey),
                              ),
                              TextSpan(
                                text: "Privacy Policy",
                                style: TextStyle(color: Color(0xFF199A8E)),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileSignPage()));
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF199A8E),
                        disabledBackgroundColor: Colors.grey.shade400
                      ),
                      onPressed: isChecked
                          ? () {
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
                                              SizedBox(height: 15),
                                              Icon(
                                                CupertinoIcons
                                                    .check_mark_circled_solid,
                                                color: Color(0xFF199A8E),
                                                size: 70,
                                              ),
                                              SizedBox(height: 40),
                                              Text(
                                                "Success",
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              Text(
                                                "Your account has been successfuly registered",
                                                textAlign: TextAlign.center,
                                              ),
                                              SizedBox(height: 25),
                                              SizedBox(
                                                width: 160,
                                                height: 50,
                                                child: ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            30,
                                                          ),
                                                    ),
                                                    backgroundColor: Color(
                                                      0xFF199A8E,
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            LoginPage(),
                                                      ),
                                                    );
                                                  },
                                                  child: Text(
                                                    "Login",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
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
                            }
                          : null,
                      child: Text(
                        "Ro'yxatdan o'tish",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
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
                              // Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileSignPage()));
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
