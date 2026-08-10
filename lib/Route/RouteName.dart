import 'package:imagelable/FRONTEND/screen/Home.dart';
import 'package:get/get.dart';
class RouteName{
  static const String HomePage = "/homePage";


  static String getHomePage = HomePage;

  static List<GetPage> routes =[
    GetPage(name: HomePage, page:()=> Home()),
  ];
}