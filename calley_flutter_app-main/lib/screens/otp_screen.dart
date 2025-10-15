import 'package:flutter/gestures.dart';
import'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:calley_app/screens/LoginPage.dart';

class otppage extends StatefulWidget {
  const otppage({super.key});

  @override
  State<otppage> createState() => _otppageState();
}

class _otppageState extends State<otppage> {
  TextEditingController otpcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Column(
            children: [
              Padding(padding: EdgeInsets.only(top: 120,bottom: 20),
                child:Center(child:Image.asset('assets/images/calley1.png'),),
              ),
              Expanded(child:SingleChildScrollView(
                  child:Container(
                    width:414,
                    height: 619,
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
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 70,),

                        Text("Whatsapp OTP \n    Verfication",style: TextStyle(
                            fontSize:36
                        ),),
                        SizedBox(height: 10,),
                        Text("Please ensure that the email id mentioned is valid\n       as we have sent an OTP to your email."),
                        SizedBox(height: 10,),
                        Padding(padding: EdgeInsets.only(top:45,left: 45,right:45),
                            child:PinCodeTextField(appContext: context,
                              length:6,
                              controller: otpcontroller,
                              keyboardType: TextInputType.number,
                              autoFocus: true,
                              animationType: AnimationType.fade,
                              textStyle: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
                              pinTheme: PinTheme(
                                shape: PinCodeFieldShape.box,
                                borderRadius: BorderRadius.circular(5),
                                fieldHeight:35,
                                fieldWidth: 35,
                                inactiveColor: Colors.grey,
                              ),
                              onChanged: (value){
                                print("Current value:$value");
                              },
                              onCompleted: (value)
                              {
                                print("OTP entered:$value");
                              },)
                        ),
                        Text("+91 7676286822?"),
                        SizedBox(height: 200,),
                        RichText(text:TextSpan(
                            text: "Didn't recieve OTP code? ",style: TextStyle(color: Colors.black),
                            children: [
                              TextSpan(
                                  text: "Resend OTP",
                                  style: TextStyle(
                                      color: Colors.blueAccent
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap=(){

                                    }
                              ),
                            ]),
                        ),
                        SizedBox(height: 15,),
                        SizedBox(width:370,
                            child: ElevatedButton(style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(3))),
                              onPressed: (){
                                Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginPage()));
                              },
                              child:Padding(padding: EdgeInsets.all(18),
                                  child:Text("Verify",style: TextStyle(
                                      color: Colors.white
                                  ),)),)
                        )

                      ],
                    ),
                  )
              ),
              ),

            ]
        )
    );
  }
}