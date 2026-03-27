

import 'package:shared_preferences/shared_preferences.dart';


class SavedWords{

  void SaveData(String word) async{
    final pref= await SharedPreferences.getInstance();
    pref.setString(word, word);
  }
  void SaveProverb(String name,proverb) async{
    final pref=await SharedPreferences.getInstance();

    pref.setString(name, proverb);
  }

  Future<String> GetData(String word) async {
    final pref = await SharedPreferences.getInstance();
    final you=pref.getString(word);
    if(you==null){
      return "";
    }else{
      return you;
    }
    }


  Future<String> GetDatas(String word) async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString(word);
  }

  dynamic GetKeys() async {
      final pref = await SharedPreferences.getInstance();
      final pr=pref.getKeys();
      final prefmap=Map<String, dynamic>();
      for(String key in pr){
        prefmap[key]=pref.get(key);
      }

      return prefmap.keys;
    }
    RemoveData(word) async {
      final pref = await SharedPreferences.getInstance();
      pref.remove(word);
    }
    DeleteAll() async {
      final pref = await SharedPreferences.getInstance();
      pref.clear();
    }
    Future<bool> check(String word) async{
      final pref = await SharedPreferences.getInstance();
      return pref.containsKey(word);
    }
    Future<bool> Checking() async{
      final pref= await SharedPreferences.getInstance();
      final act=pref.getStringList('active');
      if(act==null){
        return true;
      }else{
        return false;
      }
    }

  }