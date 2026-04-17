import 'package:flutter/material.dart';
import 'package:proj_w_rana/features/article_details/controller/article_detail_controller.dart';
import 'package:proj_w_rana/models/resulets/resulets_modle.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

class ArticleDetailScreen extends StatefulWidget {
  final ResuletsModle article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  late ArticleDetailController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ArticleDetailController(article: widget.article);
    _controller.addListener(_onControllerUpdate);
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    super.dispose();
  }

  void _onControllerUpdate() {
    setState(() {});
  }

  Future<void> _handleToggleFavorite() async {
    final newStatus = await _controller.toggleFavorite();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        content: AwesomeSnackbarContent(
          title: newStatus ? "Yaayy!!" : "(◡︵◡)",
          message: newStatus
              ? 'It have been added to the favorites'
              : 'It have been removed from favorites',
          contentType: newStatus ? ContentType.success : ContentType.help,
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasMedia =
        widget.article.media.isNotEmpty &&
        (widget.article.media.first.mediaMetadata?.isNotEmpty ?? false);

    final imageUrl = hasMedia
        ? widget.article.media.first.mediaMetadata!
              .firstWhere((meta) => meta.format == 'mediumThreeByTwo440')
              .url
        : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Article Details'),
        centerTitle: true,
        actions: [
          if (!_controller.isLoading)
            IconButton(
              icon: Icon(
                _controller.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _controller.isFavorite ? Colors.red : null,
              ),
              onPressed: _handleToggleFavorite,
              tooltip: _controller.isFavorite
                  ? 'Remove from favorites'
                  : 'Add to favorites',
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (imageUrl != null)
                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

              const SizedBox(height: 5),
              Text(
                widget.article.title,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                widget.article.byline,
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 5),
              Text('Published: ${widget.article.publishedDate}'),
              const SizedBox(height: 5),
              Text(widget.article.abstract),
              const SizedBox(height: 16),
              Wrap(
                spacing: 3,
                children: widget.article.desFacet
                    .take(4) //only 4 desfact
                    .map(
                      (tag) => Chip(
                        label: Text(tag),
                        backgroundColor: const Color.fromARGB(
                          255,
                          235,
                          240,
                          238,
                        ),
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final Uri url = Uri.parse(widget.article.url);
                    if (await canLaunchUrl(url)) {
                      await launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          elevation: 0,
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: Colors.transparent,
                          content: AwesomeSnackbarContent(
                            title: "(ㅠ﹏ㅠ)",
                            message: 'Cannot open article URL',
                            contentType: ContentType.failure,
                          ),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.open_in_new, color: Colors.white),
                  label: const Text(
                    'Read Article',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF6FA894),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
