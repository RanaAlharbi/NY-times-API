import 'package:get_it/get_it.dart';
import 'package:proj_w_rana/models/articles/articles_model.dart';
import 'package:proj_w_rana/layar/articles_layers.dart';

class TopicsController {
  final ArticlesLayers articlesLayers = GetIt.I.get<ArticlesLayers>();
  ArticlesModel? articles;
  String? errorMessage;
  bool isLoading = false;

  Future<void> fetchArticles() async {
    isLoading = true;
    errorMessage = null;

    final result = await articlesLayers.getArticles(type: 'viewed', period: 1);

    result.onSuccess((value) {
      articles = value;
    }).onFailure((error) {
      errorMessage = (error as FormatException).message;
    });

    isLoading = false;
  }

  List<String> getTopics() {
    return articles?.results
            .expand((article) => article.desFacet)
            .where((topic) => topic.isNotEmpty)
            .toSet()
            .toList() ??
        [];
  }

  List filteredArticles(String topic) {
    return articles?.results
            .where((article) => article.desFacet.contains(topic))
            .toList() ??
        [];
  }
}
