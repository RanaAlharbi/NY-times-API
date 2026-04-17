import 'package:dio/dio.dart';
import 'package:proj_w_rana/models/articles/articles_model.dart';
import 'package:proj_w_rana/network/error/catch_error_response.dart';
import 'package:proj_w_rana/network/method/const_api.dart';

class EmailedApi {
  //instance of ConstantApi to access Dio and Endpoints
  final ConstantApi _constantApi = ConstantApi();

//Function to get most emailed articles with period
  Future<ArticlesModel> getMostEmailed({required int period}) async {
    try {
      final response = await _constantApi.dio.get(
        '${_constantApi.emailedEndPoint}$period.json', //Endpoint emailed with period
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
