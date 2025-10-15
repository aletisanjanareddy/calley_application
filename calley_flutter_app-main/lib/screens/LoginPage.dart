import 'package:flutter/gestures.dart';
import 'package:calley_app/screens/register_screen.dart';
import'package:flutter/material.dart';
import 'package:calley_app/screens/HomePage.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final List<Map<String,dynamic>> fields2=[
    {"label":"Email address","icon":Icons.mail},
    {"label":"Password","icon":Icons.lock},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Padding(padding: EdgeInsets.only(top:120)
                ,
                child: Image.asset('assets/images/calley1.png',
                  // width: 228,
                  // height: 60.04,)
                  // ,),
                )
            ),
            Expanded(child:
            Center(
              child: Container(
                width:900,
                height: 600,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey,width:2,
                    ),
                    left: BorderSide(color: Colors.grey,width:2,
                    ),
                    right: BorderSide(color: Colors.grey,width:2,
                    ),
                  ),
                  color: Colors.white,
                  borderRadius:BorderRadius.only(
                      bottomRight: Radius.circular(0),
                      bottomLeft: Radius.circular(0),
                      topRight: Radius.circular(10),
                      topLeft: Radius.circular(10)

                  ),
                  // boxShadow:const
                  //     [
                  //       BoxShadow(
                  //         color: Colors.grey,
                  //         spreadRadius: 2,
                  //       )
                  // ]
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal:45,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 50,
                      ),
                      Text("Welcome",
                        style: TextStyle(
                            fontSize: 30
                        ),),
                      SizedBox(height:10,),
                      Text("Please sign-in to continue",
                      ),
                      SizedBox(height:10,),
                      ...fields2.map((field)=>
                          Padding(padding: EdgeInsets.only(bottom: 15),
                            child: TextField(
                              obscureText: field['label']=='Password',
                              decoration: InputDecoration(
                                labelText: field['label'],
                                suffixIcon: Icon(field['icon']),
                                border: const OutlineInputBorder(),
                              ),
                            ),)
                      ),
                      TextButton(style: TextButton.styleFrom(

                      ),onPressed: (){},
                          child:Text("                                                  Forgot Password?",style: TextStyle(color: Colors.black),)),


                      SizedBox(height: 140,)                    ,
                      RichText(text: TextSpan(
                          text: "Don't have an account?",
                          style:const TextStyle(
                            color: Colors.black,
                          ) ,
                          children:[TextSpan(
                            text:"Sign Up",
                            style:TextStyle(
                                color: Colors.deepPurple
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap=(){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));

                              },
                          ),
                          ]
                      )
                      ),
                      SizedBox(height: 15,),
                      SizedBox(width: double.infinity,
                          child:Padding(padding: EdgeInsets.all(0),
                              child:ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(vertical:1),
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5)
                                      ),
                                      backgroundColor: Colors.blueAccent
                                  ),onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                              },
                                  child:Padding(padding: EdgeInsets.all(18),
                                    child: Text("Sign in",style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14),),
                                  )
                              )
                          )
                      )
                    ],
                  ),
                ),
              ),
            )),

          ],
        ),
      ),
    );
  }
}
