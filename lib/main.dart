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
    // print(dataJson['current']['time']);
    // for(var item in dataJson.keys){
    // }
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
      // print("ssss");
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
      backgroundColor:Colors.white,
      body:Stack(children: [
        Row(mainAxisAlignment:MainAxisAlignment.center, children: [
          SizedBox(height:size.height,),
          Expanded(flex:4, child:Column(mainAxisAlignment:MainAxisAlignment.center, children: [
            SizedBox(width:size.width,),
            Expanded(flex:1, child:Row(children: [
              Expanded(child:SizedBox()),
              Expanded(child:SizedBox()),
              if(dateInit)Text("Date: " + (dataJson['current']['time']).toString() + dataJson['current_units']['time'], style:TextStyle(fontSize:15, fontWeight:FontWeight.w900),),
              Expanded(child:SizedBox()),
              if(dateInit)Text("Temperature:" + (dataJson['current']['temperature_2m']).toString() + dataJson['current_units']['temperature_2m'], style:TextStyle(fontSize:15, fontWeight:FontWeight.w900),),
              Expanded(child:SizedBox()),
              if(dateInit)Text("wind speed:" + (dataJson['current']['wind_speed_10m']).toString() + dataJson['current_units']['wind_speed_10m'], style:TextStyle(fontSize:15, fontWeight:FontWeight.w900),),
              Expanded(child:SizedBox()),
              Expanded(child:SizedBox()),
            ],)), 
            Expanded(flex:6, child:Row(mainAxisAlignment:MainAxisAlignment.center, children:[
              Container(
                width:size.width,
                height:size.height * 6/7,
                decoration:BoxDecoration(
                  color:Colors.grey,
                  image:DecorationImage(image:AssetImage('assets/image.png'), fit:BoxFit.cover),
                  // borderRadius:BorderRadius.circular(20)
                ),
                child:Container(
                  decoration:BoxDecoration(
                    gradient:LinearGradient(begin:Alignment.topCenter, end:Alignment.bottomCenter, stops:[
                      0.25,
                      0.50,
                      1.0,
                    ], colors:[
                      Colors.white,
                      const Color.fromARGB(125, 255, 255, 255),
                      Colors.transparent,
                    ]),
                  ),
                ),
              )
            ],))
          ],))
        ],),
        SizedBox(
          width:size.width,
          height:size.height,
          child:Row(mainAxisAlignment:MainAxisAlignment.start, children: [
            Column(mainAxisAlignment:MainAxisAlignment.center, children: [
              SizedBox(width:size.width * 0.3,),
              Container(
                width:size.width * 0.3 * 0.8,
                height:size.height * 0.8,
                decoration:BoxDecoration(
                  color:const Color.fromARGB(255, 199, 199, 199),
                  borderRadius:BorderRadius.circular(20)
                ),
                child:Center(child:Container(
                  width:size.width * 0.3 * 0.8 - 10,
                  height:size.height * 0.8 - 10,
                  decoration:BoxDecoration(
                    color:const Color.fromARGB(255, 187, 187, 187),
                    borderRadius:BorderRadius.circular(20)
                  ),
                )),
              )
            ],)
          ],),
        )
      ],)
    );
  }
}