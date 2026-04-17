import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:proj_w_rana/features/home/controller/home_controller.dart';
import 'package:proj_w_rana/features/home/widget/article_card_widget.dart';
import 'package:proj_w_rana/features/home/widget/search_bar_widget.dart';
import 'package:proj_w_rana/features/home/widget/filter_chips_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController controller = HomeController();

  @override
  void initState() {
    super.initState();
    controller.addListener(() => setState(() {}));
    controller.fetchArticles();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New York Times Articles')),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            SearchBarWidget(
              onSearchChanged: controller.onSearchChanged,
              onPeriodChanged: controller.onPeriodChanged,
            ),
            const SizedBox(height: 10),
            FilterChipsWidget(
              selectedType: controller.selectedType,
              onTypeChanged: controller.onTypeChanged,
            ),
            Expanded(
              child: controller.isLoading
                  ? const Center(
                      child: SpinKitCircle(color: Color(0xFF8EC3B0), size: 50),
                    )
                  : controller.errorMessage != null
                  ? SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(padding: EdgeInsets.only(top: 100)),
                              Icon(
                                Icons.error,
                                size: 150,
                                color: Color(0xFF8EC3B0),
                              ),
                              Padding(padding: EdgeInsets.only(top: 30)),
                              Text(
                                controller.errorMessage!,
                                style: TextStyle(
                                  color: Color(0xFF8EC3B0),
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : controller.filteredArticles.isEmpty
                  ? const Center(child: Text('No articles found.'))
                  : RefreshIndicator(
                      color: Color(0xFF8EC3B0),
                      onRefresh: controller.refreshArticles,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: controller.filteredArticles.length,
                        itemBuilder: (context, index) {
                          final article = controller.filteredArticles[index];
                          return ArticleCardWidget(article: article);
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
