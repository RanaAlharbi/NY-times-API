import 'package:dio/dio.dart';
import 'package:proj_w_rana/models/articles/articles_model.dart';
import 'package:proj_w_rana/network/error/catch_error_response.dart';
import 'package:proj_w_rana/network/method/const_api.dart';

class ViewedApi {
   //instance of ConstantApi to access Dio and Endpoints
  final ConstantApi _constantApi = ConstantApi();

//Function to get most Viewed articles with period
  Future<ArticlesModel> getMostViewed({required int period}) async {
    try {
      final response = await _constantApi.dio.get(
        '${_constantApi.viewedEndPoint}$period.json', //Endpoint viewed with period
        queryParameters: {'api-key': _constantApi.apiKey},
      );

      return ArticlesModelMapper.fromMap(response.data);
    } on DioException catch (error) {
      final errorHandler = CatchErrorResponse(error: error);
      throw errorHandler.rethrowException();
    } catch (error) {
      throw Exception('error: $error');
    }
  }
}

