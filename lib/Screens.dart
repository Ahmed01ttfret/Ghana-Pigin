
import 'package:flutter/material.dart';

import 'package:pidgin/shereget.dart';
import 'package:pidgin/words.dart';

import 'Body.dart';
import 'dial.dart';

class Search extends StatefulWidget {
  const Search({Key? key}) : super(key: key);

  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ghana Pidgin",
        style: TextStyle(
          color: Colors.black
        ),),
        backgroundColor: Colors.amberAccent,
        centerTitle: true,
        elevation: 0,
      ),
      body: searchbody(),
    );
  }
}


class Explain extends StatefulWidget {
  const Explain({Key? key}) : super(key: key);

  @override
  _ExplainState createState() => _ExplainState();
}

class _ExplainState extends State<Explain> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ghana Pidgin",
        style: TextStyle(
          color: Colors.black
        ),),
        backgroundColor: Colors.amberAccent,
        actions: [
          IconButton(onPressed: (){

            String word=fi().ff();
            String ext=Words().Meaning(word);
            shere(word+":"+"\n"+ext);
          },
              icon: Icon(Icons.share),
            color: Colors.black,
          )
        ],
      ),
      body: More(),
    );
  }
}

class Histry extends StatefulWidget {
  const Histry({Key? key}) : super(key: key);

  @override
  _HistryState createState() => _HistryState();
}

class _HistryState extends State<Histry> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("History",
        style: TextStyle(
          color: Colors. black
        ),),
        backgroundColor: Colors.amberAccent,
        actions: [
          IconButton(
              onPressed: (){
                shd(context);
              },
              icon: Icon(Icons.delete),
          color: Colors.black,)
        ],
      ),
      body: hisbody(),
    );
  }
}
