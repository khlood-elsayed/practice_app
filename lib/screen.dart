import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

class ListInfo extends StatefulWidget {
  const new({super.key});

  @override
  State<ListInfo> createState() => _ListInfoState();
}

class _ListInfoState extends State<ListInfo> {
  Future<List<dynamic>> fetchPosts() async {
final url = Uri.parse('https://dummyjson.com/posts');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['posts'];
    } else {
      throw Exception('Error in Data Loading');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List Of Information"), centerTitle: true),
      body: FutureBuilder(
        future: fetchPosts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error:${snapshot.error}"));
          }
          if (snapshot.hasData) {
            final posts = snapshot.data!;
            return ListView.builder(
              padding: EdgeInsets.all(8.0),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.ac_unit),
                    title: Text(posts[index]['title']),
                    subtitle: Text(posts[index]['body']),
                  ),
                );
              },
            );
          }
          return Center(child: Text('NO Data'),);
        },
      ),
    );
  }
}
