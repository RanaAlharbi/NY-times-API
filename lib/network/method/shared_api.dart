import 'package:dio/dio.dart';
import 'package:proj_w_rana/models/articles/articles_model.dart';
import 'package:proj_w_rana/network/error/catch_error_response.dart';
import 'package:proj_w_rana/network/method/const_api.dart';

class SharedApi {
  final ConstantApi _constantApi = ConstantApi();

  Future<ArticlesModel> getMostShared ({
    required int period,
    String? shareType,
  }) async {
    try {
      //  /shared/{period}.json or /shared/{period}/{share_type}.json
      final endpoint = shareType != null && shareType.isNotEmpty
          ? '${_constantApi.sharedEndPoint}$period/$shareType.json'
          : '${_constantApi.sharedEndPoint}$period.json';

      final response = await _constantApi.dio.get(
        endpoint,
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
