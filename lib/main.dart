import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(WebApiApp());
}

class WebApiApp extends StatelessWidget {
  const WebApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: AddressScreen());
  }
}

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  List<dynamic> regions = [];
  List<dynamic> provinces = [];
  @override
  void initState() {
    super.initState();
    fetchRegions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ElevatedButton(onPressed: fetchRegions, child: Text('Fetch')),
            DropdownMenu(
              onSelected: (value) {
                print(value);
                fetchProvinces(value);
              },
              dropdownMenuEntries: regions
                  .map(
                    (item) => DropdownMenuEntry(
                      value: item['code'],
                      label: item['regionName'],
                    ),
                  )
                  .toList(),
            ),
            DropdownMenu(
              dropdownMenuEntries: provinces
                  .map(
                    (item) => DropdownMenuEntry(
                      value: item['code'],
                      label: item['name'],
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  void fetchAPI() async {
    //send GET request
    var url = Uri.parse('https://psgc.gitlab.io/api/island-groups/');
    var response = await http.get(url);
    print(response.statusCode);
    print(response.body);
  }

  void fetchRegions() async {
    var url = Uri.parse('https://psgc.gitlab.io/api/regions/');
    var response = await http.get(url);
    print(response.body);
    //response JSON ->String
    //decode -> List
    // var decodedResponse = jsonDecode(response.body) as List;
    // print(decodedResponse[0]['name']);
    if (response.statusCode != 200) {
      return;
    }
    regions = jsonDecode(response.body) as List;
    setState(() {});
  }

  void fetchProvinces(String regionCode) async {
    var url = Uri.parse(
      'https://psgc.gitlab.io/api/regions/${regionCode}/provinces/',
    );
    var response = await http.get(url);
    if (response.statusCode != 200) {
      return;
    }
    provinces = jsonDecode(response.body) as List;
    setState(() {});
  }
}
