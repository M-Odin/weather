import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
void main() => runApp(MainHome());
class MainHome extends StatelessWidget{
  const MainHome({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      home:Home(),
    );
  }
}
class Home extends StatefulWidget{
  const Home({super.key});
  @override
  State<StatefulWidget> createState() => HomeApp();
}
class HomeApp extends State<Home>{
  late final dataJson;
  bool dateInit = false;
  Future<void> readJson() async{
    // String json = jsonDecode(dataJson);
    for(var item in dataJson.keys){
      print(dataJson[item]);
    }
  }
  Future<void> getWeather() async{
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=43.2389'
      '&longitude=76.8897'
      '&current=temperature_2m,wind_speed_10m'
    );
    final response = await http.get(url);
    if(response.statusCode == 200){
      dataJson = jsonDecode(response.body);
      print(dataJson);
      readJson();
      dateInit = true;
    }
    else{
      print("Error:${response.statusCode}");
    }
    setState((){});
  }
  @override
  void initState(){
    super.initState();
    getWeather();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body:Row(mainAxisAlignment:MainAxisAlignment.center, children: [
        SizedBox(height:size.height,),
        SizedBox(
          width:size.width,
          child:Column(mainAxisAlignment:MainAxisAlignment.center, children: [
            if(dateInit)Text((dataJson).toString())
          ],)
        )
      ],),
    );
  }
}