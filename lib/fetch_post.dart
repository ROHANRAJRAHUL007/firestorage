import 'package:http/http.dart' as http;

void fetchPosts() async {
  var client = http.Client();
  final response = await client.get(
    Uri.parse("https://jsonplaceholder.typicode.com/posts"),
  );
  if (response.statusCode == 200) {
    print(response.body);
  }
}
