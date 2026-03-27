
// @dart=2.9
import 'package:flutter/material.dart';


import 'package:pidgin/widet.dart';

import 'package:unity_ads_plugin/unity_ads.dart';

import 'Screens.dart';








void main() {
  WidgetsFlutterBinding.ensureInitialized();


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Start(),
    );
  }
}


class Start extends StatefulWidget {
  const Start({Key key}) : super(key: key);


  @override
  _StartState createState() => _StartState();
  static var poverbe='';
}

class _StartState extends State<Start> {
  void rootm(){
    Navigator.of(context).push(MaterialPageRoute(builder: (context){
    return const Search();
    }));
  }

  void rootms(){
    Navigator.of(context).push(MaterialPageRoute(builder: (context){
      return const Histry();
    }));
  }








  @override
  void initState() {

    print('am working fin');


    super.initState();




    // Unity ads

    UnityAds.init(
      gameId: "4496657",

      listener: (state, args) => print('Init Listener: $state => $args'),
    );
  }








  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        centerTitle: true,

        title: const Text("Ghana Pidgin",

        style: TextStyle(
          color: Colors.black,
        ),),
        backgroundColor: Colors.amberAccent,
        actions: [
          IconButton(
              onPressed: (){
                rootm();
              },
              icon: const Icon(Icons.search),
              color: Colors.black,
          ),
          IconButton(
              onPressed: (){
                rootms();
              },
              icon: const Icon(Icons.history),
            color: Colors.black,
          ),
        ],
      ),

      body: WillPopScope(
        onWillPop: ()async{
          setState(() {
            UnityAds.showVideoAd(placementId: 'Interstitial_Android');
          });
          return true;
        },
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                child: Center(
                  child: const Text("Random Word",
                    style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey
                    ),
                  ),


                ),
              ),
              const RandomShow(),
              SizedBox(height: 20.0),








            ],
          ),
        ),
      ),

    );
  }



  //void showing()=>_showNotification();


}

