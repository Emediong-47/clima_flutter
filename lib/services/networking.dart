import 'dart:convert';

import 'package:http/http.dart' as http;

class NetworkHelper {
  NetworkHelper({required this.url});

  final Uri url;

  Future getData() async {

    final result = await http.get(url);
    print(url);

    if(result.statusCode == 200) {
      String data = result.body;

      return jsonDecode(data);
    } else {
      print('this is the error code: ${result.statusCode}');
    }
  }
}