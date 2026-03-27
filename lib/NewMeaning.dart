import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pidgin/variables.dart';
import 'package:pidgin/words.dart';

import 'Database.dart';

class MeaningS extends StatefulWidget {
  const MeaningS({Key? key}) : super(key: key);

  @override
  _MeaningSState createState() => _MeaningSState();
}

class _MeaningSState extends State<MeaningS> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ghana Pidgin',
        style: TextStyle(
          color: Colors.black
        ),),
        backgroundColor: Colors.amberAccent,
      ),
      body: Bodys(),
    );
  }
}


class Bodys extends StatefulWidget {
  const Bodys({Key? key}) : super(key: key);

  @override
  _BodysState createState() => _BodysState();
}

class _BodysState extends State<Bodys> {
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
    String c=Words().Meaning(man);
    c=c.replaceAll('**', '');
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(

        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 10, 0, 20),
            child: Center(child: Text(man+":")),
          ),
          Container(

            child: Text('Etymology: \n' +Words().Etymology(man)),
          ),
          Container(
            child: Rich(c, Words().Meaning('keywords')),
          )
        ],
      ),
    );
  }
}
