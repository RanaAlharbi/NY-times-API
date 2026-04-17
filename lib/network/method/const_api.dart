import 'package:dio/dio.dart';

class ConstantApi {
  String baseURL = 'https://api.nytimes.com/svc/mostpopular/v2';

  Dio dio = Dio();
  //End Points

  //String apiKey = "  pxoeJaxdMtqk6SVfyeOL5oZD7a4yYMJS"; to be save
  String apiKey = "Gvza4F1BJ7Zi0Fgu4rzDeljR8EuUVF81";
  String emailedEndPoint = '/emailed/';
  String sharedEndPoint = '/shared/';
  String viewedEndPoint = '/viewed/';
  
  ConstantApi() {
    dio.options = BaseOptions(baseUrl: baseURL);
  }
}
