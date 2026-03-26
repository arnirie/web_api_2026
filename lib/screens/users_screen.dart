import 'dart:convert';

import 'package:bcrypt/bcrypt.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final api_server = '192.168.2.55';

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<List<dynamic>> fetchUsers() async {
    // var url = Uri.parse('$api_server/getUsers.php');
    var url = Uri.http(api_server, 'mad-backend/getUsers.php');
    var response = await http.get(url);
    print(response.statusCode);
    print(response.body);
    if (response.statusCode != 200) return [];
    return jsonDecode(response.body) as List;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Users'),
        actions: [IconButton(onPressed: registerUser, icon: Icon(Icons.add))],
      ),
      body: FutureBuilder(
        future: fetchUsers(),
        builder: (_, snapshot) {
          print('fbuilder');
          var data = snapshot.data ?? [];
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          print(data.length);
          if (data.length == 0) {
            return Center(child: Text('No records found'));
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (_, index) => Card(
              child: ListTile(
                title: Text(data[index]['username']),
                subtitle: Text(data[index]['email']),
              ),
            ),
          );
        },
      ),
    );
  }

  void registerUser() async {
    //encrypt password
    var password = "123";
    var encrypted_password = BCrypt.hashpw(password, BCrypt.gensalt());
    var url = Uri.http(api_server, 'mad-backend/postUsers.php');
    var reqBody = {
      'username': 'arni',
      'userpass': encrypted_password,
      'email': 'a@gmail.com',
    };
    var response = await http.post(url, body: reqBody);
    print(response.body);
    setState(() {});
  }
}
