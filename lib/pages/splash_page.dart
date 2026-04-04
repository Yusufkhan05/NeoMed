import 'package:comfomed/pages/sign_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Color(0xFF199A8E)),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DoctorPage()),
              );
            },
            child: Center(child: Image.asset("assets/images/logo.png")),
          ),
        ],
      ),
    );
  }
}

class DoctorPage extends StatefulWidget {

  DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  List<Rasmlar> list = [
    Rasmlar(image: "assets/images/doctor1.png"),
    Rasmlar(image: "assets/images/doctor2.png", title: "To’liq Suniy Intelekt tavsiyalari(Integratsiya)"),
    Rasmlar(image: "assets/images/doctor3.png", title: "Bizning onlayn konsultatsiyamizga ulaning"),
  ];

  PageController pageController = PageController();

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        onPageChanged: (index){
          setState(() {
            currentPage = index;
          });
        },
        itemCount: list.length,
        controller: pageController,
        itemBuilder: (context, index) {
          Rasmlar rasmlar = list[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(rasmlar.image),
                Text(rasmlar.title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmoothPageIndicator(
                      controller: pageController,
                      count: 3,
                      effect: WormEffect(
                        dotHeight: 4,
                        activeDotColor: Color(0xFF199A8E),
                      ),
                    ),
                    Positioned(
                      bottom: 40,
                      left: 100,
                      right: 30,
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Color(0xFF199A8E),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: IconButton(onPressed: (){
                          if(index<=1){
                            pageController.jumpToPage(currentPage+1);
                          }else{
                            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>SignPage()), (route) => false, );
                          }
                        }, icon: Icon(Icons.arrow_forward, color: Colors.white,)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
class Rasmlar{
  String image;
  String title;
  Color color;

  Rasmlar({required this.image, this.title = "", this.color=Colors.white});


}

