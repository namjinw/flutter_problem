import 'dart:convert';
import 'dart:io';

import 'package:module_b_104/Screen/Model/EmpModel.dart';
import 'package:module_b_104/Utils/Utils.dart';

class EmpController {
  static Future<List<EmpModel?>> GetEmp(String? token) async {
    final client = HttpClient();
    try {
      final url = Uri.parse("${BaseUrl}/employees");
      final request = await client.getUrl(url);

      request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer ${token}');

      final response = await request.close();

      final responseBody = await response.transform(utf8.decoder).join();
      print(responseBody);

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = jsonDecode(responseBody);

        final List<dynamic> emp_list = json['data'];

        return emp_list
            .map((e) => EmpModel.fromJson(e))
            .toList();
      } else {
        return [];
      }
    } catch(e) {
      return [];
    } finally {
      client.close();
    }
  }
}