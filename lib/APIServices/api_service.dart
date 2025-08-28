import 'dart:convert';
import 'package:http/http.dart' as http;

void main(){
  ApiService().loginUrl();
}
class ApiService{

  final String url = "https://1035-2401-4900-1c36-5090-80ef-eac7-cba4-ef5c.ngrok-free.app/auth/login";
  final String email = "ayush@gmail.com";
  final String password = "ayush123";
  Future<void> loginUrl() async{
    try{
      final response = await http.post(Uri.parse(url),
          headers: {
            'Content-Type': 'application/json'
          },
          body: jsonEncode({
            "userNameOrEmail": email,
            "password": password,
          })
      );
      if(response.statusCode == 200){
        final jsonData = jsonDecode(response.body);
        final apiRes = ApiResponse.fromJson(jsonData);
        final auth = Auth.fromJson(apiRes.data);
        print(auth.token);
      }
    }on Exception catch(e){
      print('Error');
    }
  }
}

class ApiResponse<T>{
  final errorMessage;
  String? status;
  T data;

  ApiResponse({required this.errorMessage, required this.status, required this.data});
  factory ApiResponse.fromJson(Map<String, dynamic> json){
    return ApiResponse(
      errorMessage: json["errorMessage"],
      status: json["responseStatus"],
      data: json["data"],
    );
  }
}

class Auth{
  String token;
  Auth({required this.token});
  factory Auth.fromJson(Map<String, dynamic> json){
    return Auth(
        token: json['token'],
    );
  }
}