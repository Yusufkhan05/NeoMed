import 'package:comfomed/pages/verification_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {

  late TextEditingController emailController;
  late TextEditingController phoneController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController();
    phoneController = TextEditingController();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    phoneController.dispose();
  }

  final key = GlobalKey<FormState>();
  bool isValid = false;
  bool isEmail = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              "Parolingizni unutdingizmi?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Elektron pochtangizni yoki telefon raqamingizni kiriting, biz sizga tasdiqlash kodini yuboramiz", style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 25),
            Container(
              height: 50,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isEmail = true;
                          phoneController.clear();
                        });
                      },
                      child: Container(
                        height: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isEmail ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          "Email",
                          style: TextStyle(
                            color: isEmail ? const Color(0xFF199A8E) : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isEmail = false;
                          emailController.clear();
                        });
                      },
                      child: Container(
                        height: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: !isEmail ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          "Phone",
                          style: TextStyle(
                            color: !isEmail ? const Color(0xFF199A8E) : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Form(
              key: key,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 20),
                  isEmail ? TextFormField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (value) {
                      setState(() {
                        isValid = value.contains("@gmail.com") && value.contains(".");
                      });
                    },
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
                      hintText: "Emailingizni kiriting",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ) : TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    onChanged: (value) {
                      setState(() {
                        isValid = false;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Telefon raqam kiriting";
                      }

                      if (!(value.startsWith("+998") && value.length == 13)) {
                        return "Telefon raqam xato kiritildi";
                      }
                      return null;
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
                      prefixIcon: Icon(CupertinoIcons.phone),
                      suffixIcon: isValid
                          ? Icon(
                        CupertinoIcons.checkmark_alt_circle,
                        color: Color(0xFF199A8E),
                      )
                          : null,
                      hintText: "Telefon raqamingizni kiriting",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF199A8E),
                ),
                onPressed: () {
                  if (key.currentState!.validate()) {
                    String value = isEmail
                        ? emailController.text.trim()
                        : phoneController.text.trim();

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VerificationPage(text: value),
                      ),
                    );
                    setState(() {
                      isValid = true;
                    });
                  } else {
                    setState(() {
                      isValid = false;
                    });
                  }
                },
                child: Text(
                  "Paro'lni yangilash",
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
    );
  }
}
