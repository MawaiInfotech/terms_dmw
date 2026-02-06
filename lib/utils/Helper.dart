import 'package:terms_hppl/utils/pref.dart';

class Helper{

  //userName
  static void setuserName(String userName){
    SharedPreferencesManager.setString("userName", userName);
  }

  static String getuserName(){
    String userName = SharedPreferencesManager.getString("userName");
    if (userName.isEmpty || userName == "null") {
      return '';
    }else {
      return userName;
    }
  }


  //Employee Code
  static void setemp_cd(String empCd){
    SharedPreferencesManager.setString("emp_cd", empCd);
  }

  static String getemp_cd(){
    String empCd = SharedPreferencesManager.getString("emp_cd");
    if (empCd.isEmpty || empCd == "null") {
      return '';
    }else {
      return empCd;
    }
  }

  //Unit Code

  static void setunit_cd(String unitCd){
    SharedPreferencesManager.setString("unit_cd", unitCd);
  }

  static String getunit_cd(){
    String unitCd = SharedPreferencesManager.getString("unit_cd");
    if (unitCd.isEmpty || unitCd == "null") {
      return '';
    }else {
      return unitCd;
    }
  }

  //AMD_No
  static void setamd_no(int amdNo){
    SharedPreferencesManager.setInt("amd_no", amdNo);
  }


  static int getamd_no(){
    int amdNo = SharedPreferencesManager.getInt("amd_no");
    if (amdNo == 0 || amdNo == "null") {
      return 0;
    }else {
      return amdNo;
    }
  }


  //doc_type
  static void setdoc_type(String docType){
    SharedPreferencesManager.setString("doc_type", docType);
  }

  static String getdoc_type(){
    String docType = SharedPreferencesManager.getString("doc_type");
    if (docType.isEmpty || docType == "null") {
      return '';
    }else {
      return docType;
    }
  }


  //doc_number
 static void setdoc_number(String docNumber){
    SharedPreferencesManager.setString("doc_number", docNumber);
  }

  static String getdoc_number(){
    String docNumber = SharedPreferencesManager.getString("doc_number");
    if (docNumber.isEmpty || docNumber == "null") {
      return '';
    }else {
      return docNumber;
    }
  }

  //name
 static void setname(String name){
    SharedPreferencesManager.setString("name", name);
  }

  static String getname(){
    String name = SharedPreferencesManager.getString("name");
    if (name.isEmpty || name == "null") {
      return '';
    }else {
      return name;
    }
  }

  //doc name

  static void setdoc_name(String docName){
    SharedPreferencesManager.setString("doc_name", docName);
  }

  static String getdoc_name(){
    String docName = SharedPreferencesManager.getString("doc_name");
    if (docName.isEmpty || docName == "null") {
      return '';
    }else {
      return docName;
    }
  }

  //appDt

  static void setappDt(String appDt){
    SharedPreferencesManager.setString("appDt", appDt);
  }

  static String getappDt(){
    String appDt = SharedPreferencesManager.getString("appDt");
    if (appDt.isEmpty || appDt == "null") {
      return '';
    }else {
      return appDt;
    }
  }

  //appStage

  static void setappStage(String appStage){
    SharedPreferencesManager.setString("appStage", appStage);
  }

  static String getappStage(){
    String appStage = SharedPreferencesManager.getString("appStage");
    if (appStage.isEmpty || appStage == "null") {
      return '';
    }else {
      return appStage;
    }
  }

//stock graph item
  static void setitem(String item){
    SharedPreferencesManager.setString("item", item);
  }

  static String getitem() {
    String item = SharedPreferencesManager.getString("item");
    if (item.isEmpty || item == "null") {
      return '';
    } else {
      return item;
    }
  }


    //stockgraph closeStock

  static void setcloseStock(String closeStock){
    SharedPreferencesManager.setString("closeStock", closeStock);
  }

  static String getcloseStock(){
    String closeStock = SharedPreferencesManager.getString("closeStock");
    if (closeStock.isEmpty || closeStock == "null") {
      return '';
    }else {
      return closeStock;
    }
  }

//UserID
  static void setuserId(String userId){
    SharedPreferencesManager.setString("userId", userId);
  }

  static String getuserId(){
    String userId = SharedPreferencesManager.getString("userId");
    if (userId.isEmpty || userId == "null") {
      return '';
    }else {
      return userId;
    }
  }


//Unit Name
  static void setunitName(String unitName){
    SharedPreferencesManager.setString("unitName", unitName);
  }

  static String getunitName(){
    String unitName = SharedPreferencesManager.getString("unitName");
    if (unitName.isEmpty || unitName == "null") {
      return '';
    }else {
      return unitName;
    }
  }


}