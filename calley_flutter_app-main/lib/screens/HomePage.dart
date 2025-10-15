import'package:flutter/material.dart';
import 'package:calley_app/screens/MainPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
        children: [
          SizedBox(height: 70,),
          Padding(padding: EdgeInsets.only(left: 10,right: 10),
              child: Center(
                child: Container(
                    decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        border: Border.all(width: 1),
                        borderRadius: BorderRadius.circular(15
                        )
                    ),
                    child:ListTile(
                        title: Text("\nHello Swati",style: TextStyle(fontSize:14,color: Colors.white)),
                        subtitle: Text("Calley Personal\n",
                          style: TextStyle(fontSize:18,color: Colors.white),),
                        leading: Padding(padding: EdgeInsets.all(0),
                          child: CircleAvatar(
                            backgroundImage: AssetImage('assets/images/profile.png'),

                          ),
                        )
                    )
                ),
              )
          ),
          SizedBox(height: 15,),
          Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5),
                    topRight: Radius.circular(5),
                    bottomRight: Radius.circular(0),
                    bottomLeft:Radius.circular(0) ),

                color: Color(0xFF0A1134,),),
              child:Padding(padding: EdgeInsets.only(right: 15,left: 15),
                child:Text("\nIf you are here for the first time then ensure that\n"
                    "you have uploaded the list to call from calley Web\n"
                    "Panel hosted on https://app.getcalley.com\n"
                    "   "
                  ,style: TextStyle(fontSize: 18,color: Colors.white),),
              )
          ),
          Padding(padding: EdgeInsets.only(left:10,right: 10),
              child:ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset("assets/images/youtube.png",width:700),

              )

          ),
          SizedBox(height: 280,),
          Row(children: [
            SizedBox(width: 20,),
            Padding(padding: EdgeInsets.all(4),
              child: Image.asset("assets/images/whatsapp.png",width:42,height:42,),
            ),
            SizedBox(width:10,),
            SizedBox(width:330,
                child: ElevatedButton(style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3))),
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>MainPage()));
                  },
                  child: Padding(padding: EdgeInsets.all(12),
                      child:Text("Star Calling Now",style: TextStyle(
                          fontSize: 15,
                          color: Colors.white
                      ),)),)
            )
          ],)
        ],
      ),
      )
    );
  }
}