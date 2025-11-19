import 'package:flutter/material.dart';
import 'package:campnou_mobile/models/product_entry.dart';
import 'package:campnou_mobile/widgets/left_drawer.dart';
import 'package:campnou_mobile/screens/product_detail.dart';
import 'package:campnou_mobile/widgets/product_entry_card.dart';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';

class NewsEntryListPage extends StatefulWidget {
  final bool showOnlyMine;

  const NewsEntryListPage({super.key, this.showOnlyMine = false});

  @override
  State<NewsEntryListPage> createState() => _NewsEntryListPageState();
}

class _NewsEntryListPageState extends State<NewsEntryListPage> {
  Future<List<NewsEntry>> fetchNews(CookieRequest request) async {
  final response = await request.get("http://localhost:8000/json/");

  List<NewsEntry> products = [];
  int currentUserId = request.jsonData["user_id"];

  for (var d in response) {
    if (d != null) {
      final entry = NewsEntry.fromJson(d);

      if (widget.showOnlyMine) {
        if (entry.userId == currentUserId) {
          products.add(entry);
        }
      } else {
        products.add(entry);
      }
    }
  }
  return products;
}

  @override
  Widget build(BuildContext context) {
    final request = context.watch<CookieRequest>();

    return Scaffold(
      appBar: AppBar(title: const Text('News Entry List')),
      drawer: const LeftDrawer(),
      body: FutureBuilder(
        future: fetchNews(request),
        builder: (context, AsyncSnapshot snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                "ERROR: ${snapshot.error}",
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data.isEmpty) {
            return const Center(
              child: Text("No products found.", style: TextStyle(fontSize: 20)),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data.length,
            itemBuilder: (_, index) {
              return NewsEntryCard(
                news: snapshot.data[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          NewsDetailPage(news: snapshot.data[index]),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
