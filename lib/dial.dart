

import 'package:flutter/material.dart';
import 'package:pidgin/Database.dart';

import 'package:pidgin/showtoasts.dart';


import 'Body.dart';


void delall() async{
  bool cck=false;
  if(await SavedWords().check('it')){
    cck=true;
  }

  var lists=ListItems.lists;
  if(await SavedWords().check('proverb')){
    String holding= await SavedWords().GetData('proverb');
    SavedWords().DeleteAll();

    SavedWords().SaveProverb('proverb', holding);
    if(cck){
      SavedWords().SaveProverb('it', 'k');
    }


  }else{
    SavedWords().DeleteAll();
    if(cck){
      SavedWords().SaveProverb('it', 'k');
    }
  }
}



class dialogs extends StatelessWidget {
  const dialogs({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Delete"),
      content: Text("Are you sure you want to delete all History ?"),
      actions: [
        TextButton(onPressed:(){
          Navigator.of(context).pop();
        },
            child: Text("Cancel")),
        TextButton(onPressed: (){
          delall();
          Navigator.of(context).pop();
          show("History deleted successfully");
          ListItems.lists.clear();

        },
            child: Text("Yes"))
      ],
    );
  }
}

shd(BuildContext context){
  return showDialog(context: context, builder: (context){
    return dialogs();
});
}