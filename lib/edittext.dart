
removeB(String meaning){
  if(meaning.contains("**")){
    return meaning.replaceAll("**", "");
  }else{
    return meaning;
  }
}