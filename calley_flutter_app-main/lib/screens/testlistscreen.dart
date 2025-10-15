import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:calley_app/screens/settings.dart';

class TestListScreen extends StatefulWidget {
  const TestListScreen({super.key});

  @override
  State<TestListScreen> createState() => _TestListScreenState();
}

class _TestListScreenState extends State<TestListScreen> {
  int totalCalls = 2;
  int pending = 28;
  int done = 2;
  int scheduled = 9;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),child:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Row(children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage("assets/images/profile.png"),),
                SizedBox(width: 10,),
                Column(children: [
                  Row(children: [
                    Text("Swati",style: TextStyle(color: Colors.white,fontSize: 19),),
                    Text(".Personal",style: TextStyle(color: Colors.orange),),

                  ]
                  ) ,Text("   swathi@cstech.in"),
                ]
                )
              ]
              ),
                SizedBox(height: 10,),
              ],
            )),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.rocket_launch_outlined),                  ),
              title: Text("Getting Started"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.cloud_download_outlined),                  ),
              title: Text("Sync Data"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.dashboard_sharp),                  ),
              title: Text("Gamification"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.perm_phone_msg_outlined),                  ),
              title: Text("Send Logs"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :IconButton(onPressed: (){
              },
                  icon: Icon(Icons.settings)),                  ),
              title: Text("Settings"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.headset_mic),                  ),
              title: Text("Help?"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.person_remove_outlined),                  ),
              title: Text("Cancel Subscription"),
            ),
            Divider(),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.perm_contact_calendar_outlined),                  ),
              title: Text("About Us"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.policy_sharp),                  ),
              title: Text("Privacy Policy"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.library_add_check_sharp),                  ),
              title: Text("Version 1.01.52"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.share),                  ),
              title: Text("Share App"),
            ),
            ListTile(
              leading:Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white,
                    borderRadius: BorderRadius.circular(20)
                ),child :Icon(Icons.logout_sharp),                  ),
              title: Text("Logout"),
            ),



          ],
        ),
        backgroundColor: Colors.lightBlue[100],

      ),
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black87),
          onPressed: () {},
        ),
        title: const Text(
          "Dashboard",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Icon(Icons.notifications_none, color: Colors.black54),
          SizedBox(width: 12),
          Icon(Icons.cloud_queue, color: Colors.black54),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Top Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Test List",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "$totalCalls CALLS",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Center(
                        child: Text(
                          "S",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // Donut chart
              CircularPercentIndicator(
                radius: 100.0,
                lineWidth: 16.0,
                animation: true,
                percent: 0.75,
                center: const Text(
                  "75%",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24.0,
                  ),
                ),
                circularStrokeCap: CircularStrokeCap.round,
                progressColor: Colors.blueAccent,
                backgroundColor: Colors.grey.shade200,
              ),
              const SizedBox(height: 30),

              // Status cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _statusCard("Pending", pending, Colors.orange.shade200),
                  _statusCard("Done", done, Colors.green.shade200),
                  _statusCard("Schedule", scheduled, Colors.purple.shade200),
                ],
              ),
              const SizedBox(height: 30),

              // Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Start Calling Now",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusCard(String label, int count, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              "$count",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "Calls",
              style: TextStyle(color: Colors.grey.shade800),
            ),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
