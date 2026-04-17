import 'dart:developer';
import 'package:get_it/get_it.dart';
import 'package:proj_w_rana/models/articles/articles_model.dart';
import 'package:proj_w_rana/network/method/network_api.dart';
import 'package:result_dart/result_dart.dart';

class ArticlesLayers {
  final api = GetIt.I.get<NetworkApi>();

  Future<Result<ArticlesModel>> getArticles({
    required String type,
    required int period,
  }) async {
    try {
      late ArticlesModel articles;

      if (type == 'emailed') {
        articles = await api.emailed.getMostEmailed(period: period);
      } else if (type == 'viewed') {
        articles = await api.viewedApi.getMostViewed(period: period);
      } else if (type == 'shared') {
        articles = await api.shared.getMostShared(period: period);
      }

      return Success(articles);
    } on FormatException catch (error) {
      log("FormatException: $error");
      return Failure(error);
    } catch (error) {
      log("error: $error");
      return Failure(FormatException("Error fetching articles"));
    }
  }
}
