import 'dart:math';

class AppConstants{
 static const String APP_NAME = "WeCare";
 static const String APP_VERSION = "1.0.0";
///Notification
 static const String UNAVAILABLE_TITLE_NOTI = 'Tính năng đang phát triển';
 static const String UNAVAILABLE_DESC_NOTI = 'Mời bạn quay lại sau!';
 ///external link
//ZaloDirectURI
 static const String ZALO_SUPPORT_LINK = 'http://zaloapp.com/qr/p/3beoiiuotlvn';
 static const String ZALO_CHAT_LINK = 'http://zaloapp.com/qr/p/8csgov4j53hf';
 static const String ZALO_CHAT_PHONENUMBER2 = "https://zalo.me/0797171188";
 static const String ZALO_CHAT_PHONENUMBER3 = "https://zalo.me/0909598646";
//ZaloPhoneNumber
static const String ZALO_SUPPORT_PHONENUMBER = "https://zalo.me/0399676194";
///Gen
 static String getRandomZaloLink() {
  List<String> zaloLinks = [
   ZALO_SUPPORT_LINK,
   ZALO_CHAT_LINK,
   ZALO_CHAT_PHONENUMBER2,
   ZALO_CHAT_PHONENUMBER3,
   ZALO_SUPPORT_PHONENUMBER,
  ];

  Random random = Random();
  return zaloLinks[random.nextInt(zaloLinks.length)];
 }
///app services
 static const String GET_MENU_PAGINATION = "/api/menu/get-all-pagination";
 static const String GET_MENU_BY_ID = "/api/menu/get-by-id";
 static const String GET_LASTED_MENU = "/api/menu/top5/latest";
 static const String GET_HEALTHMETRIC = "/api/healthmetric/get-by-userId";
 static const String GET_HEALTHMETRIC_PREMIUM = "/api/menu/get-by-user-health-metrics";
 static const String POST_HEALTHMETRIC = "/api/healthmetric/add";
 static const String PUT_HEALTHMETRIC = "/api/healthmetric/update";
 static const String POST_LOGIN = "/api/user/login";
 static const String POST_REGISTER = "/api/user/register";
 static const String PUT_UPDATE = "/api/user/update";
 static const String PUT_UPDATEDISEASETYPE = "/api/user/updateDiseaseType";
 static const String GET_USERINFOR = "/api/user/get-by-id";
 static const String POST_DIETPLAN = "/api/dietplan/add";
 static const String GET_DIETPLAN = "/api/dietplan/get-by-user-id";
 static const String POST_MENUDIETPLAN = "/api/menudietplan/add";
 static const String GET_MENUDIETPLAN = "/api/menudietplan/add";

}