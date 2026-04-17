import 'package:flutter/material.dart';
import 'package:proj_w_rana/features/topics_article/widget/articles_card_widget.dart';

class TopicArticlesScreen extends StatelessWidget {
  final String topic;
  final List articles;

  const TopicArticlesScreen({
    super.key,
    required this.topic,
    required this.articles,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(topic)),
      body: articles.isEmpty
          ? const Center(child: Text('No articles for this topic'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                final hasMedia =
                    article.media.isNotEmpty &&
                    (article.media.first.mediaMetadata?.isNotEmpty ?? false);
                final imageUrl = hasMedia
                    ? article.media.first.mediaMetadata!.first.url
                    : null;

                return ArticlesCardWidget(article: article, imageUrl: imageUrl);
              },
            ),
    );
  }
}
