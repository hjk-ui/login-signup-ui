import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WhatsappController extends GetxController{
  final List<Map<String, dynamic>> chats = [
    {
      "name": "ritanshu",
      "message": "video call",
      "time": "5:46pm",
      "isCall": "true",
      "image": "assets/images/girl.png",
    },
    {
      "name": "ritanshu",
      "message": "video call",
      "time": "5:46pm",
      "isCall": "true",
      "image": "assets/images/girl.png",
    },
    {
      "name": "ritanshu",
      "message": "video call",
      "time": "5:46pm",
      "isCall": "true",
      "image": "assets/images/girl.png",
    },
    {
      "name": "ritanshu",
      "message": "video call",
      "time": "5:46pm",
      "isCall": "true",
      "image": "assets/images/girl.png",
    },
    {
      "name": "ritanshu",
      "message": "video call",
      "time": "5:46pm",
      "isCall": "true",
      "image": "assets/images/girl.png",
    },
    {
      "name": "ritanshu",
      "message": "video call",
      "time": "5:46pm",
      "isCall": "true",
      "image": "assets/images/girl.png",
    },
  ].obs;
  final IconList=<IconData>[
    Icons.qr_code_scanner,
    Icons.camera_alt_outlined,
    Icons.more_vert,
    Icons.search
  ].obs;
  final ChatImage =[
    {'name':"abc", "time":"3:46","image":"https://i.pravatar.cc/400?img=52"},
    {'name':"def", "time":"2:43","image":"https://i.pravatar.cc/400?img=55"},
    {'name':"ghi", "time":"5:41","image":"https://i.pravatar.cc/400?img=57"},
    {'name':"jkl", "time":"1:45","image":"https://i.pravatar.cc/400?img=59"},
    {'name':"mno", "time":"6:00","image":"https://i.pravatar.cc/400?img=60"},
    {'name':"opq", "time":"4:9","image":"https://i.pravatar.cc/400?img=61"},
    {'name':"rst", "time":"8:46","image":"https://i.pravatar.cc/400?img=69"},
    {'name':"uvw", "time":"9:6","image":"https://i.pravatar.cc/400?img=70"},
    {'name':"xyz", "time":"10:46","image":"https://i.pravatar.cc/400?img=75"}
  ].obs;
}
