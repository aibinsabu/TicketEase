import 'package:flutter/material.dart';
import 'package:ticket_booking/controllers/controllers.dart';
import 'package:ticket_booking/models/models.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPagegState();
}

class _UserPagegState extends State<UserPage> {
  final UserController _userController=UserController();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

fetchdata();    

  }


  fetchdata()async{
    await _userController.fetchuser(context);
    setState(() {
      
    });
    
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: _userController.userList.length,
        itemBuilder: (context,index){
          UserModel userModel = _userController.userList[index];
          return Container(
            color: Colors.amber,
            child: Column(
              children: [
                Text(userModel.dob.toString())
              ],
            ),
          );
        }
        ),
    );
  }
}