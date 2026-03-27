

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pidgin/edittext.dart';
import 'package:pidgin/words.dart';
import 'dart:math';

var lists=[];
var no=Random().nextInt(20);
var word=Words().Meaning("keywords");
dynamic sso(dynamic arr){
  for(var x in arr){
    lists.add(x);
  }
  return lists;
}
String mean=sso(word)[no];
var tt=Words().Meaning(mean);

class RandomShow extends StatefulWidget {
  const RandomShow({Key? key}) : super(key: key);

  @override
  _RandomShowState createState() => _RandomShowState();
}

class _RandomShowState extends State<RandomShow> {





  @override
  Widget build(BuildContext context) {
    return Card(

        margin: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),

        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(


            children: [
              Text(mean,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0
                ),
              ),
              SizedBox(height: 10.0,),
              Divider(),
              Text(removeB(tt),
                style: TextStyle(
                  fontSize: 18.0
                ),
              )
            ],
          ),
        ),
    );
  }
}
