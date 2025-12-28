import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/post_model.dart';
import 'package:flutter_application_7/services/post_service.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  List<Post>? posts;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    loadPosts();
  }

  Future<void> loadPosts() async {
    try {
      final result = await PostService.fetchPosts();
      setState(() {
        posts = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = 'Ошибка загрузки';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (error != null) {
      return Scaffold(body: Center(child: Text(error!)));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: ListView.builder(
        itemCount: posts!.length,
        itemBuilder: (context, index) {
          final post = posts![index];

          return ListTile(
            title: Text(post.title),
            subtitle: Text(
              post.body,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          );
        },
      ),
    );
  }
}
