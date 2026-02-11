import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter_ticketing_apps/core/constants/variable.dart';
import 'package:flutter_ticketing_apps/models/responses/login_response_model.dart';
import 'package:http/http.dart' as http;

class AuthRemoteDatasource {
  Future<Either<String, LoginResponseModel>> login(LoginResponseModel data) async {
    final response = await http.post(
      Uri.parse('${Variable.baseUrl}/api/login'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: data.toJson()
    );

    if (response.statusCode == 200) {
      return Right(LoginResponseModel.fromJson(
        jsonDecode(response.body),
      ));
    } else {
      return Left(response.body);
    }
  }
}
