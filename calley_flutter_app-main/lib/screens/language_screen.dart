import'package:flutter/material.dart';
import 'package:calley_app/screens/register_screen.dart';
class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String? selectedLanguage = 'en';
  final List<Map<String, String>> languages = [
    {'name': 'English', 'native': 'Hi', 'code': 'en'},
    {'name': 'Hindi', 'native': 'नमस्ते', 'code': 'hi'},
    {'name': 'Bengali', 'native': 'হ্যালো', 'code': 'bn'},
    {'name': 'Kannada', 'native': 'ಹಾಯ್', 'code': 'kn'},
    {'name': 'Punjabi', 'native': 'ਸਤ ਸ੍ਰੀ ਅਕਾਲ', 'code': 'pa'},
    {'name': 'Tamil', 'native': 'வணக்கம்', 'code': 'ta'},
    {'name': 'Telugu', 'native': 'హలో', 'code': 'te'},
    {'name': 'French', 'native': 'Bonjour', 'code': 'fr'},
    {'name': 'Spanish', 'native': 'Hola', 'code': 'es'}
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Choose Your Language"),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(padding: EdgeInsets.symmetric(
        horizontal: 1,
      ),
          child: Column(
              children: [
                const SizedBox(height: 12,),
                Container(
                    height: 680,
                    width: 400,
                    margin: const EdgeInsets.only(top:12,left:12,right:12,bottom:60),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            spreadRadius: 2,
                          )
                        ]
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 30,),
                        Expanded(child:
                        Padding(padding: EdgeInsets.all(10),
                            child: ListView.builder(
                                itemCount: languages.length,
                                itemBuilder: (context, index) {
                                  final lang = languages[index];
                                  return
                                    Container(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 8,
                                          horizontal: 24,
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .spaceBetween,
                                          children: [
                                            Column(
                                                crossAxisAlignment: CrossAxisAlignment
                                                    .start,
                                                children: [
                                                  Text(
                                                    lang['name']!,
                                                    style: const TextStyle(
                                                        fontSize: 17,
                                                        fontWeight: FontWeight.w600
                                                    ),
                                                  ),
                                                  Text(lang['native']!,
                                                    style: const TextStyle(
                                                        fontSize: 15,
                                                        color: Colors.grey),
                                                  ),
                                                ]
                                            ),
                                            Radio<String>(
                                              value: lang['code']!,
                                              groupValue: selectedLanguage,
                                              activeColor: Colors.black,
                                              onChanged: (value) {
                                                setState(() {
                                                  selectedLanguage = value;
                                                });
                                              },
                                            )
                                          ],
                                        )
                                    );
                                })
                        )
                        ),

                      ],
                    )
                ),
                SizedBox(width: 400,
                    child:ElevatedButton(style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                        backgroundColor: Colors.blueAccent
                    ),onPressed: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context)=>RegisterScreen()));
                    },
                        child:Padding(padding: EdgeInsets.all(16),
                            child:Text(" Select",style: TextStyle(
                                fontSize:18,
                                color: Colors.white),))
                    )
                )

              ]
          )
      ),

    );
  }
}
