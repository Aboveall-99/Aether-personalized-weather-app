
class ApiData{



  bool isNightFromIconCode(String iconCode) {
    if(iconCode.endsWith('n') == true){
      return true;
    }
    else {
      return false;
    }
  }
}