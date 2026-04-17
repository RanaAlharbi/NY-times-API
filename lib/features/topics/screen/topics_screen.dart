import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:proj_w_rana/features/topics/controller/topics_controller.dart';
import 'package:proj_w_rana/features/topics_article/screen/topics_article.dart';

class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  final TopicsController controller = TopicsController();

  @override
  void initState() {
    super.initState();
    _loadTopics();
  }

  Future<void> _loadTopics() async {
    setState(() => controller.isLoading = true);
    await controller.fetchArticles();
    if (!mounted) return;
    setState(() => controller.isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final topics = controller.getTopics();

    return Scaffold(
      appBar: AppBar(title: const Text('Trending Topics')),
      body: SafeArea(
        child: controller.isLoading
            ? const Center(
                child: SpinKitCircle(color: Color(0xFF8EC3B0), size: 50),
              )
            : (controller.errorMessage != null)
                ? Center(child: Text(controller.errorMessage!))
                : topics.isEmpty
                    ? const Center(child: Text('No topics available.'))
                    : RefreshIndicator(
                        color: Color(0xFF8EC3B0),
                        onRefresh: _loadTopics,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Wrap(
                            spacing: 5,
                            children: topics.map((topic) {
                              final filtered = controller.filteredArticles(topic);
                              return ActionChip(
                                label: Text('#$topic'),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => TopicArticlesScreen(
                                        topic: topic,
                                        articles: filtered,
                                      ),
                                    ),
                                  );
                                },
                              );
                            }).toList(),
                          ),
                        ),
                      ),
      ),
    );
  }
}
