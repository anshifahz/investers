import 'package:dio/dio.dart';

final String baseurl ='http://192.168.1.36:5000';

int? loginid;


class LoginApi {
  final Dio dio = Dio();

  Future<Map<String, dynamic>?> login({
    required String username,
    required String password,
  
  }) async {
    try {
      final response = await dio.post(
        '$baseurl/login',
        data: {
          "Username": username,
          "Password": password,
          
        },
      );
      print(response.data);
      

      if (response.statusCode == 200 || response.statusCode == 201) {
        loginid = response.data['login_id'];
    

        return {
          "success": true,
          
        };
      }

      return {"success": false};
    } catch (e) {
      print("Login error: $e");
      return null;
    }
  }
}
