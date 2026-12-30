import 'dart:convert';
import 'package:flutter/material.dart';

void main() => runApp(const NewsReaderApp());

const String sampleArticlesJson = r'''
[
  {
    "id": "a1",
    "title": "Flutter Makes App Development More Accessible",
    "summary": "A look at how cross-platform tools help developers build polished apps for multiple devices.",
    "content": "Modern app development increasingly focuses on creating reliable experiences across phones, tablets and desktop devices. Flutter provides a shared codebase and a rich widget system, helping teams prototype interfaces and maintain consistent design. This sample story is written for the learning project and is not a report of a real-world news event.",
    "imageUrl": "https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=1000",
    "date": "2026-12-20",
    "category": "Technology"
  },
  {
    "id": "a2",
    "title": "Small Design Details Build Better Digital Products",
    "summary": "Clear layouts, readable text and helpful feedback can make everyday apps easier to use.",
    "content": "Good interface design is often the result of many small decisions. Consistent spacing, accessible contrast, clear labels and useful empty states all help people understand what to do next. This sample article demonstrates how a news reader can display a title, summary and longer body text.",
    "imageUrl": "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=1000",
    "date": "2026-12-18",
    "category": "Design"
  },
  {
    "id": "a3",
    "title": "Learning JSON Is a Useful Developer Skill",
    "summary": "Structured data makes it easier to move information between apps and services.",
    "content": "JSON is a lightweight format commonly used to represent objects and lists. An app can decode a JSON string, map each object into a model and then display the resulting data in a list. Careful parsing and error handling help an app respond gracefully when data is incomplete or malformed.",
    "imageUrl": "https://images.unsplash.com/photo-1515879218367-8466d910aaa4?w=1000",
    "date": "2026-12-16",
    "category": "Learning"
  },
  {
    "id": "a4",
    "title": "A Practical Approach to Digital Wellbeing",
    "summary": "Thoughtful notification settings and focused sessions can support healthier screen habits.",
    "content": "Digital wellbeing is not about avoiding technology altogether. It is about using devices intentionally. Simple habits such as reviewing notifications, taking regular breaks and choosing a clear purpose before opening an app can make screen time feel more manageable.",
    "imageUrl": "https://images.unsplash.com/photo-1497250681960-ef046c08a56e?w=1000",
    "date": "2026-12-14",
    "category": "Lifestyle"
  },
  {
    "id": "a5",
    "title": "Why Cybersecurity Starts With Everyday Habits",
    "summary": "Updates, unique passwords and careful link checking are useful basics for everyone.",
    "content": "Security is a shared responsibility. Keeping software updated, using unique passwords and enabling multi-factor authentication where available can reduce common risks. People should also pause before opening unexpected attachments or entering information on unfamiliar websites.",
    "imageUrl": "https://images.unsplash.com/photo-1510511459019-5dda7724fd87?w=1000",
    "date": "2026-12-12",
    "category": "Security"
  },
  {
    "id": "a6",
    "title": "The Value of Building Projects While Learning",
    "summary": "Small practical projects help turn programming concepts into working experiences.",
    "content": "A focused project gives learners a place to practise concepts such as data models, navigation, state and testing. Keeping the scope clear makes it easier to identify problems, improve the interface and explain the decisions behind the final result.",
    "imageUrl": "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=1000",
    "date": "2026-12-10",
    "category": "Learning"
  },
  {
    "id": "a7",
    "title": "Accessible Interfaces Help More People Participate",
    "summary": "Semantic controls, readable contrast and scalable layouts improve usability.",
    "content": "Accessibility is most effective when considered from the beginning. Interfaces benefit from clear focus states, meaningful labels, sufficient contrast and layouts that adapt to different screen sizes. These practices make products easier to use for a wider range of people.",
    "imageUrl": "https://images.unsplash.com/photo-1559028012-481c04fa702d?w=1000",
    "date": "2026-12-08",
    "category": "Design"
  },
  {
    "id": "a8",
    "title": "A Simple Workflow for Testing an App",
    "summary": "Try normal, empty and unexpected states before sharing a project.",
    "content": "A useful test routine checks the expected path as well as edge cases. For a news reader, that includes opening an article, changing favourite status, filtering the list and refreshing the content. Parsing should also be protected so invalid data produces a friendly message instead of crashing the app.",
    "imageUrl": "https://images.unsplash.com/photo-1516321310764-8d8e4f6c9a2d?w=1000",
    "date": "2026-12-06",
    "category": "Technology"
  }
]
''';

class Article {
  final String id;
  final String title;
  final String summary;
  final String content;
  final String imageUrl;
  final DateTime date;
  final String category;
  bool isFavourite;

  Article({
    required this.id,
    required this.title,
    required this.summary,
    required this.content,
    required this.imageUrl,
    required this.date,
    required this.category,
    this.isFavourite = false,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      content: json['content'] as String,
      imageUrl: json['imageUrl'] as String,
      date: DateTime.parse(json['date'] as String),
      category: json['category'] as String,
    );
  }
}

List<Article> parseArticles(String body) {
  final decoded = jsonDecode(body) as List<dynamic>;
  return decoded
      .map((item) => Article.fromJson(item as Map<String, dynamic>))
      .toList();
}

class NewsReaderApp extends StatelessWidget {
  const NewsReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Brief',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2457D6)),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4F7FC),
          foregroundColor: Color(0xFF14213D),
          elevation: 0,
        ),
      ),
      home: const NewsHomePage(),
    );
  }
}

class NewsHomePage extends StatefulWidget {
  const NewsHomePage({super.key});

  @override
  State<NewsHomePage> createState() => _NewsHomePageState();
}

class _NewsHomePageState extends State<NewsHomePage> {
  late List<Article> articles;
  String selectedFilter = 'All';
  String? loadError;
  bool refreshing = false;

  @override
  void initState() {
    super.initState();
    _loadArticles();
  }

  void _loadArticles() {
    try {
      articles = parseArticles(sampleArticlesJson);
      loadError = null;
    } catch (error) {
      articles = [];
      loadError = 'We could not read the article data. Please try refreshing.';
    }
  }

  List<Article> get visibleArticles {
    final result = selectedFilter == 'Favourites'
        ? articles.where((article) => article.isFavourite).toList()
        : articles;
    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  Future<void> _refresh() async {
    setState(() => refreshing = true);
    await Future.delayed(const Duration(milliseconds: 850));
    if (!mounted) return;
    setState(() {
      _loadArticles();
      refreshing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Articles refreshed'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _toggleFavourite(Article article) {
    setState(() => article.isFavourite = !article.isFavourite);
  }

  @override
  Widget build(BuildContext context) {
    final favouritesCount = articles.where((a) => a.isFavourite).length;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('DAILY BRIEF', style: TextStyle(fontSize: 11, letterSpacing: 2.2, fontWeight: FontWeight.w800, color: Color(0xFF2457D6))),
            Text('Top stories', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh articles',
            onPressed: refreshing ? null : _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: loadError != null
          ? _ErrorState(message: loadError!, onRetry: _refresh)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
                  child: Text(
                    'Stories worth your time',
                    style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 14),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      _FilterChip(
                        label: 'All stories',
                        selected: selectedFilter == 'All',
                        onTap: () => setState(() => selectedFilter = 'All'),
                      ),
                      const SizedBox(width: 9),
                      _FilterChip(
                        label: 'Saved ($favouritesCount)',
                        selected: selectedFilter == 'Favourites',
                        onTap: () => setState(() => selectedFilter = 'Favourites'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _refresh,
                    child: visibleArticles.isEmpty
                        ? ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: const [
                              SizedBox(height: 110),
                              Icon(Icons.bookmark_border_rounded, size: 48, color: Color(0xFF94A3B8)),
                              SizedBox(height: 12),
                              Center(child: Text('No saved stories yet')),
                              SizedBox(height: 6),
                              Center(child: Text('Tap the heart on a story to save it.', style: TextStyle(color: Color(0xFF64748B)))),
                            ],
                          )
                        : ListView.builder(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                            itemCount: visibleArticles.length,
                            itemBuilder: (context, index) {
                              final article = visibleArticles[index];
                              return _ArticleCard(
                                article: article,
                                onFavourite: () => _toggleFavourite(article),
                                onOpen: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ArticleDetailPage(
                                      article: article,
                                      onFavourite: () => _toggleFavourite(article),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2457D6) : Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: selected ? const Color(0xFF2457D6) : const Color(0xFFE2E8F0)),
          ),
          child: Text(label, style: TextStyle(color: selected ? Colors.white : const Color(0xFF475569), fontWeight: FontWeight.w700, fontSize: 12)),
        ),
      );
}

class _ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onFavourite;
  final VoidCallback onOpen;
  const _ArticleCard({required this.article, required this.onFavourite, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19), side: const BorderSide(color: Color(0xFFE8EDF5))),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 165,
              width: double.infinity,
              child: Hero(
                tag: 'article-image-${article.id}',
                child: _ArticleImage(url: article.imageUrl, category: article.category),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 13, 12, 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(article.category.toUpperCase(), style: const TextStyle(color: Color(0xFF2457D6), fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 6),
                        Text(article.title, style: const TextStyle(fontSize: 16, height: 1.25, fontWeight: FontWeight.w800, color: Color(0xFF172554))),
                        const SizedBox(height: 6),
                        Text(article.summary, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, height: 1.4, color: Color(0xFF64748B))),
                        const SizedBox(height: 9),
                        Text(_formatDate(article.date), style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8), fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: article.isFavourite ? 'Remove from favourites' : 'Add to favourites',
                    onPressed: onFavourite,
                    icon: Icon(article.isFavourite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: article.isFavourite ? const Color(0xFFE34B67) : const Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ArticleDetailPage extends StatefulWidget {
  final Article article;
  final VoidCallback onFavourite;
  const ArticleDetailPage({super.key, required this.article, required this.onFavourite});

  @override
  State<ArticleDetailPage> createState() => _ArticleDetailPageState();
}

class _ArticleDetailPageState extends State<ArticleDetailPage> {
  @override
  Widget build(BuildContext context) {
    final article = widget.article;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Story', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            tooltip: article.isFavourite ? 'Remove favourite' : 'Save favourite',
            onPressed: () {
              widget.onFavourite();
              setState(() {});
            },
            icon: Icon(article.isFavourite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                color: article.isFavourite ? const Color(0xFFE34B67) : const Color(0xFF475569)),
          ),
          IconButton(
            tooltip: 'Share story (demo)',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Share preview — demo only'), behavior: SnackBarBehavior.floating),
            ),
            icon: const Icon(Icons.ios_share_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 245,
              width: double.infinity,
              child: Hero(
                tag: 'article-image-${article.id}',
                child: _ArticleImage(url: article.imageUrl, category: article.category),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 23, 22, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.category.toUpperCase(), style: const TextStyle(color: Color(0xFF2457D6), fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  Text(article.title, style: const TextStyle(fontSize: 27, height: 1.16, fontWeight: FontWeight.w900, color: Color(0xFF172554))),
                  const SizedBox(height: 12),
                  Text(_formatDate(article.date), style: const TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w600, fontSize: 12)),
                  const SizedBox(height: 20),
                  Text(article.summary, style: const TextStyle(fontSize: 16, height: 1.55, fontWeight: FontWeight.w600, color: Color(0xFF475569))),
                  const SizedBox(height: 18),
                  Text(article.content, style: const TextStyle(fontSize: 15, height: 1.8, color: Color(0xFF334155))),
                  const SizedBox(height: 28),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(color: const Color(0xFFF1F5FF), borderRadius: BorderRadius.circular(15)),
                    child: const Text('Learning demo: sample article content created for this project.', style: TextStyle(color: Color(0xFF475569), fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArticleImage extends StatelessWidget {
  final String url;
  final String category;
  const _ArticleImage({required this.url, required this.category});

  @override
  Widget build(BuildContext context) => Image.network(
        url,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : Container(
                color: const Color(0xFFE8EEF8),
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
        errorBuilder: (context, error, stack) => Container(
          color: const Color(0xFFE8EEF8),
          child: Center(
            child: Icon(Icons.article_rounded, size: 54, color: Colors.blueGrey.shade300),
          ),
        ),
      );
}

class _ErrorState extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.warning_amber_rounded, size: 48, color: Color(0xFFDC8B26)),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 15),
            FilledButton(onPressed: onRetry, child: const Text('Try again')),
          ]),
        ),
      );
}

String _formatDate(DateTime date) {
  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
