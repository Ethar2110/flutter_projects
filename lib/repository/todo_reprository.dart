import 'package:http/http.dart' as http;
import 'package:cubit1/model/todo.dart';  // your model file

class TodoRepository {
  Future<List<Tododata>> getAll() async {
    const url = 'https://jsonplaceholder.typicode.com/todos';
    final uri = Uri.parse(url);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final todos = tododataFromJson(response.body);
      return todos;
    } else {
      throw Exception('Failed to load todos (status ${response.statusCode})');
    }
  }
}
