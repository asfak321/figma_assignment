import 'package:flutter/material.dart';

class UpgradeHomescreen extends StatefulWidget {
  const UpgradeHomescreen({super.key});

  @override
  State<UpgradeHomescreen> createState() => _UpgradeHomescreenState();
}

class _UpgradeHomescreenState extends State<UpgradeHomescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mixer', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(icon: Icon(Icons.tune, color: Colors.black), onPressed: () {}),
          IconButton(icon: Icon(Icons.notifications_none, color: Colors.black), onPressed: () {}),
        ],
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 50,),
                          FilterChip(
                            avatar: ImageIcon(
                              AssetImage("assets/images/filter_icon.png"),
                              color: Color(0xFF8F2986),
                              size: 18,
                            ),
                            label: Text('Filters', style: TextStyle(color: Color(0xFF8F2986))),
                            selected: false,
                            onSelected: (_) {},
                          ),
                          SizedBox(width: 8),
                          FilterChip(
                            label: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Age'),
                                SizedBox(width: 4),
                                Icon(Icons.keyboard_arrow_down_outlined, size: 18),
                              ],
                            ),
                            selected: false,
                            onSelected: (_) {},
                          ),
                          SizedBox(width: 8),
                          FilterChip(
                            label: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Height'),
                                SizedBox(width: 4),
                                Icon(Icons.keyboard_arrow_down_outlined, size: 18),
                              ],
                            ),
                            selected: false,
                            onSelected: (_) {},
                          ),
                          SizedBox(width: 8),
                          FilterChip(label: Text('Hab'), selected: false, onSelected: (_) {}),
                        ],
                      ),
                    ),
                    SizedBox(height: 100,),
                    Center(
                      child: Container(
                        width: 360,
                        padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 100,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Positioned(
                                    left: 70,
                                    top: 10,
                                    child: CircleAvatar(
                                      radius: 40,
                                      backgroundImage: AssetImage("assets/images/Avatar.png"),
                                    ),
                                  ),
                                  Positioned(
                                    right: 70,
                                    top: 10,
                                    child: CircleAvatar(
                                      radius: 40,
                                      backgroundImage: AssetImage("assets/images/Avatar (2).png"),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    child: CircleAvatar(
                                      radius: 41,
                                      backgroundImage: AssetImage("assets/images/Avatar (1).png"),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 24),
                            Text(
                              "You’ve seen them all",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "No more profiles match your filters. Update your preferences to find more people.",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey[600], fontSize: 14),
                            ),
                            SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => UpgradeHomescreen()),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF8F2986),
                                shape: StadiumBorder(),
                              ),
                              child: Text('Adjust Location', style: TextStyle(fontSize: 15, color: Colors.white)),
                            ),
                            SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),


      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/switch_off.png", width: 24, height: 24),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/heart_icon3.png", width: 24, height: 24),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/events.png", width: 24, height: 24),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/eye_image.png", width: 24, height: 24),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/profile-circle.png", width: 24, height: 24),
            label: '',
          ),
        ],
      ),

      backgroundColor: Colors.white,
    );
  }
}
