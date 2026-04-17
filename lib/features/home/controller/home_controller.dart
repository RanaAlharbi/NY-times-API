import 'package:flutter/material.dart';
import 'package:proj_w_rana/layar/articles_layers.dart';
import 'package:proj_w_rana/models/articles/articles_model.dart';
import 'package:proj_w_rana/models/resulets/resulets_modle.dart';
import 'package:get_it/get_it.dart';


class HomeController extends ChangeNotifier {
  final ArticlesLayers articlesLayers = GetIt.I.get<ArticlesLayers>();

  // State variables - these hold the current state of the home screen
  ArticlesModel? articles;
  bool isLoading = false;
  String? errorMessage;


  int selectedPeriod = 1;
  String selectedType = 'emailed';
  String searchWord = '';

  // Fetch articles from API based on selected filters
  Future<void> fetchArticles() async {
    // Step 1: Set loading to true and clear any previous errors
    isLoading = true;
    errorMessage = null;
    // Step 2: Notify listeners so HomeScreen shows loading spinner
    // This triggers setState() in HomeScreen, causing build() to run
    notifyListeners();

    // Step 3: Call API to fetch articles
    final result = await articlesLayers.getArticles(
      type: selectedType,
      period: selectedPeriod,
    );

    // Step 4: Handle the result (success or failure)
    result
        .onSuccess((value) {
          articles = value;
        })
        .onFailure((error) {
          errorMessage = (error as FormatException).message; // If not "FormatException" it will be null
        });

    // Step 5: Set loading to false
    isLoading = false;
    // Step 6: Notify listeners again so HomeScreen displays articles or error
    // This rebuilds HomeScreen to show either the articles list or error message
    notifyListeners();
  }

  // Pull-to-refresh handler
  Future<void> refreshArticles() async => fetchArticles();

  // Update search filter
  void onSearchChanged(String value) {
    searchWord = value.toLowerCase();
    // Notify listeners so filteredArticles then it will be recalculated
    // This makes the ListView rebuild with search results
    notifyListeners();
  }

  // Change article type filter (emailed, shared, viewed)
  void onTypeChanged(String type) {
    selectedType = type;
    // Fetch new articles with the updated type
    // fetchArticles() will call notifyListeners()
    fetchArticles();
  }

  // Change time period filter (1, 7, 30 days)
  void onPeriodChanged(int period) {
    selectedPeriod = period;
    // Fetch new articles with the updated period
    // fetchArticles() will call notifyListeners()
    fetchArticles();
  }

  // Filters articles based on search word
  // This automatically recalculates when "searchWord" changes
  List<ResuletsModle> get filteredArticles {
    return articles?.results
            .where(
              (article) => article.title.toLowerCase().contains(searchWord),
            )
            .toList() ??
        [];
  }
}
