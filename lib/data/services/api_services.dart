import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:work_meter_task/data/providers/api_constants.dart';

class ApiServices{

  static final Dio dio = Dio();

  static Future signIn(String userId, String password) async {
    try {
      Map<String, dynamic> data = {'username': userId, 'password': password};
      var response = await dio.post(
        ApiConstants.userLogin,
        data: data,
        options: Options(
        ),
      );
      if (response.statusCode == 200) {
        return response.data;
        // return SignInModel.fromJson(response.data);
      } else {
        print('Response status not 200');
SnackBar(content: Text(''));
        throw Exception(response.data);
      }
    } catch (e) {
      print('Error during sign in: $e');

      rethrow;
    }
  }
}