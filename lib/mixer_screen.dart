import 'package:flutter/material.dart';
import 'mixer_vip_screen.dart';

class MixerScreen extends StatefulWidget {
  const MixerScreen({super.key});

  @override
  State<MixerScreen> createState() => _MixerScreenState();
}

class _MixerScreenState extends State<MixerScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final width = constraints.maxWidth;

        return Scaffold(
          body: Container(
            width: width,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFF1F6), Color(0xFFFFFFFF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Mixer",
                          style: TextStyle(
                            fontSize: width * 0.06,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const Icon(Icons.close, color: Colors.black87),
                      ],
                    ),
                    SizedBox(height: height * 0.02),
                    Text(
                      "Level Up Your Mixer Experience",
                      style: TextStyle(
                        fontSize: width * 0.05,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple.shade700,
                      ),
                    ),
                    SizedBox(height: height * 0.03),
                    Text(
                      "Select a plan",
                      style: TextStyle(
                        fontSize: width * 0.045,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: height * 0.02),

                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: planCard(
                              "Mixer",
                              "\$24.99",
                              Colors.purple.shade700,
                              "assets/images/heart_icon.png",
                              width,
                            ),
                          ),
                          SizedBox(width: width * 0.04), // gap between cards
                          Expanded(
                            child: planCard(
                              "Mixer VIP",
                              "\$99.99",
                              Colors.orange.shade700,
                              "assets/images/heart_icon2.png",
                              width,
                              subText: "All 3 + VIP seating, food & beverages",
                            ),
                          ),
                        ],
                      ),
                    ),


                    SizedBox(height: height * 0.04),
                    Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: height * 0.025),
                          padding: EdgeInsets.all(width * 0.04),
                          decoration: BoxDecoration(
                            border:
                            Border.all(color: Colors.purple.shade200),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                spreadRadius: 1,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              featureItem("Unlimited Likes"),
                              const SizedBox(height: 8),
                              featureItem("See who liked you"),
                              const SizedBox(height: 8),
                              featureItem("Find people with wide range"),
                              const SizedBox(height: 8),
                              featureItem("Access to events"),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.05,
                            vertical: height * 0.008,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border:
                            Border.all(color: Colors.purple.shade200),
                            color: Colors.white,
                          ),
                          child: Text(
                            "Included with Mixer VIP",
                            style: TextStyle(
                              fontSize: width * 0.035,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 80),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MixerVipScreen(),
                          ),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        margin: EdgeInsets.only(top: height * 0.01),
                        padding: EdgeInsets.symmetric(
                          vertical: height * 0.015,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF9C27B0), Color(0xFFE91E63)],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/heart_icon.png"),
                            const SizedBox(width: 8),
                            Text(
                              "Continue – \$24.99 total",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.045,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                    Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: width * 0.02),
                      child: Text(
                        "By continuing, you agree to be charged, with auto-renewal until canceled in App Store settings, under Mixer’s Terms.",
                        style: TextStyle(
                          fontSize: width * 0.028,
                          color: Colors.grey[600],
                          height: 1.3,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget planCard(String title, String price, Color color, String icon,
      double width,
      {String subText = "All of the below"}) {
    return Container(
      padding: EdgeInsets.all(width * 0.04),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Image.asset(icon, width: 20, height: 20),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            price,
            style: TextStyle(
              fontSize: width * 0.065,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subText,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: width * 0.035,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget featureItem(String text) {
    return Row(
      children: [
        Icon(Icons.check, color: Colors.purple.shade700, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
