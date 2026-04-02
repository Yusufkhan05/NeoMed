import 'dart:io';

import 'package:comfomed/pages/home_page.dart';
import 'package:comfomed/pages/resend_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:async';

import 'package:sms_autofill/sms_autofill.dart';

class VerificationPage extends StatefulWidget {
  String text;

  VerificationPage({super.key, required this.text});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {

  String otpCode = "";
  late final SmsAutoFill smsController;

  @override
  void initState() {
    super.initState();
    initSmsController();
  }

  @override
  void dispose() {
    smsController.unregisterListener();
    super.dispose();
  }

  void initSmsController() async {
    smsController = SmsAutoFill();
    if (Platform.isAndroid) {
      await getAppSignature();
    }
    listenCode();
  }

  Future<void> getAppSignature() async {
    await smsController.getAppSignature.then((id) {
      // send server :id
      debugPrint("SignatureId: $id");
    });
  }

  Future<void> listenCode() async {
    smsController.listenForCode();

    // qachonki o'zimiz custom pinkod kiritsh yasagan bo'lsak
    smsController.code.listen((code) {
      if (kDebugMode) {
        print("SmsCode: $code");
      }
    });
  }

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
              "Enter Verification Code",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(text: "Enter code that we have sent to your number ", style: TextStyle(color: Colors.grey)),
                  TextSpan(text: widget.text, style: TextStyle(color: Colors.black)),
                ],
              ),
            ),
            SizedBox(height: 30,),
            PinFieldAutoFill(
              keyboardType: TextInputType.numberWithOptions(),
              currentCode: otpCode,
              codeLength: 6,
              onCodeChanged: (code) {
                if (kDebugMode) {
                  print("on CodeChanged called: $code");
                }
                otpCode = code.toString();
                setState(() {});
              },
              decoration: BoxLooseDecoration(
                strokeColorBuilder: PinListenColorBuilder(
                  Color(0xFF199A8E),
                  Colors.grey,
                ),
                bgColorBuilder: FixedColorBuilder(Colors.white),
                strokeWidth: 2,
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (otpCode.length == 6) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResendPassword(),
                      ),
                    );
                  }
                },
                child: Text(
                  "Verify",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF199A8E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Didn’t receive the code? ",
                      style: TextStyle(color: Colors.black.withOpacity(0.5)),
                    ),
                    TextSpan(
                      text: "Resend",
                      style: TextStyle(color: Color(0xFF199A8E)),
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
