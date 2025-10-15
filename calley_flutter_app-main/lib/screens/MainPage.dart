import 'package:flutter/gestures.dart';
import'package:flutter/material.dart';
import 'package:calley_app/screens/testlistscreen.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  Color containercolor=Color.fromARGB(255, 10, 17, 52);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // bottomNavigationBar: BottomNavigationBar(items:[
      //   BottomNavigationBarItem(icon: Icon(Icons.home),label: "home"),
      //   BottomNavigationBarItem(icon: Icon(Icons.add),label: "add")
      // ]),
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
                  ),child :Icon(Icons.settings),                  ),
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
        appBar: AppBar(
          title: Text("Dashboard",style: TextStyle(fontWeight: FontWeight.bold),),
          actions: [
            Icon(Icons.headset_mic),
            SizedBox(width: 25,),
            Icon(Icons.notifications_active),
            SizedBox(width: 20,),
          ],
        ),
        body: SingleChildScrollView(child: Column(
            children: [
              SizedBox(height: 10,),
              Padding(padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Center(
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            //
                            borderRadius: BorderRadius.circular(15
                            )
                        ),
                        child:const ListTile(
                          leading: CircleAvatar(
                            backgroundImage: AssetImage('assets/images/profile.png'),
                          ),
                          title: Text("Hello Swati",style: TextStyle(fontSize:14,color: Colors.white)),
                          subtitle: Text("Calley Personal",
                            style: TextStyle(fontSize:18,color: Colors.white),),
                        ),
                      )
                  )
              ),
              SizedBox(height:20,),
              Container(
                  padding: EdgeInsets.symmetric(horizontal: 106),
                  decoration: BoxDecoration(
                    // border: Border.all(width: 1),
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(5),
                          topRight: Radius.circular(5),
                          bottomRight: Radius.circular(0),
                          bottomLeft:Radius.circular(0) ),

                      color: containercolor),
                  child:Padding(padding: EdgeInsets.all(10),
                    child:Text("\nLOAD NUMBER TO CALL\n"
                      ,style: TextStyle(fontSize: 15,color: Colors.white,fontWeight: FontWeight.bold),),
                  )
              ),
              Card(
                  elevation: 5,
                  margin:const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: SizedBox(height: 400,
                      width: double.infinity,
                      child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            Column(children: [
                              Padding(padding: EdgeInsets.symmetric(
                                  horizontal:20,vertical:20),
                                child:Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(text: TextSpan(
                                        text: "Visit ",
                                        style: TextStyle(color: Colors.black,fontSize: 17),
                                        children: [

                                          TextSpan(

                                              text: "https://app.getcalley.com",style: TextStyle(color:Colors.blue,fontSize: 17 ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap=()
                                                {
                                                  print('Tapped the link!');
                                                },
                                              children: [
                                                TextSpan(
                                                    text: "  to upload \n"
                                                        "numbers that you wish to call "
                                                        "using Calley \n                       Mobile App.\n"
                                                        "\n"
                                                        "\n"
                                                        "",style: TextStyle(color: Colors.black)
                                                ),
                                              ]
                                          ),
                                        ]
                                    )),
                                  ],
                                ),

                              ),
                              Positioned(bottom:0,
                                left: 0,
                                child: Padding(padding: EdgeInsets.only(right: 120,)
                                  ,child: Image.asset("assets/images/man.png",
                                    width:260,
                                    height:225,),),
                              )

                            ]

                            )
                          ]
                      )
                  )
              ),
              SizedBox(height: 35,),
              Row(children: [
                Padding(padding: EdgeInsets.all(12),
                  child: Image.asset("assets/images/whatsapp.png",width:45,height:45,),
                ),
                SizedBox(width:330,
                  child: ElevatedButton(style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      )),
                      onPressed: (){
                        showModalBottomSheet(context: context,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(25))
                            ),
                            backgroundColor: Colors.blue[500],
                            builder: (context)
                            {
                              return Container(
                                height: 300,
                                width: 390,
                                padding: EdgeInsets.all(16),
                                color: Colors.white,
                                child: Column(
                                  children: [
                                    Container(
                                      child: Center(child: Text("Calling List",style: TextStyle(color: Colors.white),),),
                                      width: 360,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.blueAccent,
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                    ),
                                    SizedBox(height: 10,),
                                    SizedBox(height: 10,),
                                    ListTile(title: Text("Select Calling List"),trailing: ElevatedButton.icon(
                            onPressed: () {
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text("Refresh"),
                            ),
                            ),

                                const SizedBox(height: 20),
                                ListTile(
                                  title: const Text("Test List"),
                                  trailing: Icon(Icons.arrow_forward_ios),
                                  onTap: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>TestListScreen()));
                                    // Open selected list logic
                                  },
                                )

                                  ],
                                ),
                              );
                            });
                      },
                      child: Text("\nStar Calling Now\n",style: TextStyle(
                          color: Colors.white
                      ),)),
                )
              ]
              ),
              SizedBox(height: 0,),

              SizedBox(height: 69,),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(20),
                      topLeft: Radius.circular(20),
                    ),
                    child: BottomNavigationBar(
                      type: BottomNavigationBarType.fixed,
                      showSelectedLabels: false,
                      showUnselectedLabels: false,
                      backgroundColor: Colors.lightBlue[100],
                      currentIndex: 0,
                      items: const [
                        BottomNavigationBarItem(
                            icon: Icon(Icons.home, color: Colors.white), label: "home"),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.card_membership, color: Colors.white), label: "card"),
                        BottomNavigationBarItem(
                            icon: SizedBox(width: 40), // keep spacing for center button
                            label: "play"),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.phone_callback_rounded, color: Colors.white),
                            label: "call"),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.event, color: Colors.white), label: "event"),
                      ],
                    ),
                  ),

                  // Center Floating Play Button
                  Positioned(
                    bottom: 20,
                    left: MediaQuery.of(context).size.width / 2 - 30,
                    child: Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: IconButton(
                        onPressed: () {

                        },
                        icon: const Icon(
                          Icons.play_arrow,
                          color: Colors.white,
                          size: 45,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

            ]
        )
        )
    );
  }
}