import 'package:comfomed/pages/login_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ResendPassword extends StatefulWidget {
  const ResendPassword({super.key});

  @override
  State<ResendPassword> createState() => _ResendPasswordState();
}

class _ResendPasswordState extends State<ResendPassword> {

  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  final key = GlobalKey<FormState>();
  bool isValid = false;
  bool isValid1 = false;
  bool isPasswordHidden = true;
  bool isPasswordHidden1 = true;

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
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            Text(
              "Paro'lni unutdingizmi?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Elektron pochtangizni yoki telefon raqamingizni kiriting, biz sizga tasdiqlash kodini yuboramiz", style: TextStyle(color: Colors.grey),
            ),
            Form(
              key: key,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 20),
                  TextFormField(
                    controller: passwordController,
                    obscureText: isPasswordHidden,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Yangi parol kiriting';
                      }
                      if (value.length < 8) {
                        return "Parol kamida 8 ta bo‘lishi kerak";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: isValid ? Color(0xFF199A8E) : Colors.grey,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: isValid ? Color(0xFF199A8E) : Colors.grey,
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
                  SizedBox(height: 15),
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: isPasswordHidden1,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Parolni qayta kiriting';
                      }
                      if (value.length < 8) {
                        return "Parol kamida 8 ta bo‘lishi kerak";
                      }
                      if (value != passwordController.text) {
                        return "Parollar bir xil emas";
                      }
                      return null;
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
                          isPasswordHidden1
                              ? CupertinoIcons.eye_slash
                              : CupertinoIcons.eye,
                        ),
                        onPressed: () {
                          setState(() {
                            isPasswordHidden1 = !isPasswordHidden1;
                          });
                        },
                      ),
                      hintText: "Parolni qayta kiriting",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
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
                                          "Muvaffaqiyatli kirildi",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 10,),
                                        Text(
                                          "Siz parolingizni muvaffaqiyatli tikladingiz",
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
                                              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                                            },
                                            child: Text(
                                              "Login",
                                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
          ],
        ),
      ),
    );
  }
}
