import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ticket_booking/models/eventmodel.dart';
import 'package:ticket_booking/models/models.dart';
import 'package:ticket_booking/models/offermodel.dart';


class UserController{
  List<UserModel> userList =[];
  Future<void> fetchuser(context)async{
    final url ="http://192.168.1.41/backend/view.php";
    final Response=await http.get(Uri.parse(url));
    if (Response.statusCode==200){
      final decodedData=jsonDecode(Response.body);
      print(Response.body);
      if(decodedData is List){
        userList=decodedData.map<UserModel>((i)=>UserModel.fromJson(i)).toList();
      }
      else{
        userList=[UserModel.fromJson(decodedData)];
      }
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Connection Failed")),
    );
    }
  }
}




/// event contoller


class EventController{
  List<EventModel> eventList =[];
  Future<void> fetchuser(context)async{
    final url ="http://192.168.1.41/backend/eventview.php";
    final Response=await http.get(Uri.parse(url));
    if (Response.statusCode==200){
      final decodedData=jsonDecode(Response.body);
      print(Response.body);
      if(decodedData is List){
      print("object");
        eventList=decodedData.map<EventModel>((i)=>EventModel.fromJson(i)).toList();
      }
      else{
        eventList=[EventModel.fromJson(decodedData)];
      }
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Connection Failed")),
    );
    }
  }
}


//offer controller


class OfferController{
  List<OfferModel> offerList =[];
  Future<void> fetchuser(context)async{
    final url ="http://192.168.1.41/backend/offerview.php";
    final Response=await http.get(Uri.parse(url));
    print(url);
    if (Response.statusCode==200){
      final decodedData=jsonDecode(Response.body);
      print(Response.body);
      if(decodedData is List){
        offerList=decodedData.map<OfferModel>((i)=>OfferModel.fromJson(i)).toList();
      }
      else{
        offerList=[OfferModel.fromJson(decodedData)];
      }
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Connection Failed")),
    );
    }
  }
}