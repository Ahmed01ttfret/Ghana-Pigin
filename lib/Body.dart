import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pidgin/Database.dart';
import 'package:pidgin/NewMeaning.dart';

import 'package:pidgin/showtoasts.dart';
import 'package:pidgin/variables.dart';
import 'package:pidgin/words.dart';
import 'package:unity_ads_plugin/unity_ads.dart';
import 'Screens.dart';
import 'edittext.dart';


var x='jjj';
var et='';
var wod='';


class searchbody extends StatefulWidget {
  const searchbody({Key? key}) : super(key: key);

  @override
  _searchbodyState createState() => _searchbodyState();

}

class _searchbodyState extends State<searchbody> {
  final _controller= TextEditingController();
  var Lists=[];


  void exp(){
    Navigator.of(context).push(MaterialPageRoute(builder: (context){
      return Explain();
    }));
  }

  ontext(String text){
    setState(() {
      Lists=[];
      int len=text.length;
      var wrd= Words().Meaning('keywords');
      for(var x in wrd){

        var lens=x.length;
        if(len <=lens ){
          if(text == x.substring(0,len)){
            if(text !=''){
              Lists.add(x);
            }

          }

        }
      }
    }

    );
  }
  @override
  void initState() {
    super.initState();

    UnityAds.init(
      gameId: "4496657",
      testMode: false,
      listener: (state, args) => print('Init Listener: $state => $args'),
    );
  }

    @override
    Widget build(BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(0.0),
        child: (Column(
          children: [
            Container(
              padding:const EdgeInsets.fromLTRB(10.0, 1.5, 10.0, 1.5),
              height:95.0,
              color:Colors.amberAccent,
              width:double.infinity,
              child: TextField(
                onChanged: ontext,
                controller:_controller,
                decoration: InputDecoration(
                    hintText:"Enter Word to search",
                    border:OutlineInputBorder(
                        borderRadius:BorderRadius.circular(30),
                        borderSide:BorderSide(
                          color:Colors.amberAccent,
                        )

                    ),
                    filled:true,
                    fillColor:Colors.white,
                    suffixIcon: Icon(Icons.search),

                    hintStyle: TextStyle(

                    )

                ),



              ),
            ),
            Divider(),
            Expanded(
              child: Container(
                width: double.infinity,

                child: ListView.builder(
                    itemCount: Lists.length,
                    itemBuilder: (BuildContext context,int index){
                      return Container(

                        child: Column(

                          children: [


                            ElevatedButton(

                                onPressed: (){
                                  exp();

                                  setState(() {

                                    wod=Lists[index];
                                    x=removeB(Words().Meaning(Lists[index]));
                                    et=Words().Etymology(Lists[index]);
                                    SavedWords().SaveData(Lists[index]);
                                    myWord=x;






                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                    primary: Colors.white,
                                    maximumSize: Size(500,50),
                                    fixedSize: Size(double.infinity,50)

                                ),
                                //minWidth: double.infinity,
                                child: Text(Lists[index],
                                  style: TextStyle(
                                      color: Colors.black
                                  ),
                                )),
                            Divider()
                          ],
                        ),
                      );
                    }),
              ),
            ),
            UnityBannerAd(placementId: "Banner_Android"),

          ],
        )),
      );
    }
  }





class More extends StatefulWidget {
  const More({Key? key}) : super(key: key);

  @override
  _MoreState createState() => _MoreState();
}

class _MoreState extends State<More> {
  String meaning=x;

  String etymology=et;
  String word=wod;
  Widget Rich(String txt,List l){
    List <EasyRichTextPattern>t=[];
    for(String x in l){
      t.add(
          EasyRichTextPattern(
              targetString: x,
              style: TextStyle(
                  color: Colors.blue,
                  decoration: TextDecoration.underline
              ),
              recognizer: TapGestureRecognizer()
                ..onTap=(){
                  SavedWords().SaveData(x);
                man=x;
                  Navigator.of(context).push(MaterialPageRoute(builder: (context){
                    return const MeaningS();
                  }));;
                }
          )
      );
    }
    return EasyRichText(
      txt,
      patternList: t,

    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(5.0, 20.0, 5.0, 5.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
            child: Text(word + ":",
            style: TextStyle(
              fontWeight: FontWeight.bold
            ),),
          ),
          SizedBox(),
          Expanded(
            flex: 1,
            child: Card(
              margin: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
              child: Column(
                children: [
                  Text("Etymology",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    fontSize: 15.0
                  ),),
                  Divider(),
                  Text(etymology)
                ],
              ),
            ),
          ),
          SizedBox(width: 30.0),
          Expanded(
            flex: 3,
            child: Card(
              margin: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
              child: Column(
                children: [
                  Text("Meaning",
                  style: TextStyle(
                    fontSize: 15.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                    letterSpacing: 1,
                  ),),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Rich(myWord.toLowerCase(),Words().Meaning('keywords')),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class ListItems extends StatefulWidget {
  const ListItems({Key? key}) : super(key: key);

  @override
  _ListItemsState createState() => _ListItemsState();
  static var lists=[];

}

class _ListItemsState extends State<ListItems> {

  void exp(){
    Navigator.of(context).push(MaterialPageRoute(builder: (context){
      return const Explain();
    }));
  }



    relate()async{

      var all= await SavedWords().GetKeys();
      setState(() {
        ListItems.lists=[];

        if (ListItems.lists.length<all.length){
          for (var x in all){
            ListItems.lists.add(x);
          }
          if(ListItems.lists.contains('proverb')){
            ListItems.lists.remove('proverb');
          }
          if(ListItems.lists.contains('it')){
            ListItems.lists.remove('it');
          }


        }

      });

    }
  @override
  Widget build(BuildContext context) {

    relate();
    if (ListItems.lists.length==0){
      return Container(
        child: Center(child: Text("No History",
        style:TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.normal,
          fontSize: 15.0,
          letterSpacing: 1
        ))),
      );
    }else{

      var li=ListItems.lists;
      var g=li.reversed;
      var yoo=g.toList();
      //yoo=ListItems.lists;
      return Container(
        child: ListView.builder(
            itemCount: yoo.length,
            itemBuilder: (BuildContext context,int index){
              return Column(
                children: [
                  Divider(),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                            onPressed: (){
                              wod=yoo[index];
                              x=removeB(Words().Meaning(yoo[index]));
                              myWord=x;
                              et=Words().Etymology(yoo[index]);

                              exp();
                            },
                            child: Text(yoo[index])),
                      ),
                      IconButton(
                          onPressed: (){
                            SavedWords().RemoveData(yoo[index]);
                            show("Deleted");
                            setState(() {
                              ListItems.lists.remove(yoo[index]);
                            });
                          },
                          icon: const Icon(Icons.delete),
                          color: Colors.red,
                      )
                    ],
                  ),
                  Divider()
                ],
              );
      },
      )

      );
    }

  }
}


class hisbody extends StatefulWidget {
  const hisbody({Key? key}) : super(key: key);

  @override
  _hisbodyState createState() => _hisbodyState();
}

class _hisbodyState extends State<hisbody> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: const ListItems(),
      ),
    );
  }
}


class fi{
  String ff(){
    return wod;
}
}
