import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cubit1/repository/todo_reprository.dart';
import 'package:cubit1/todo/cubit2/todo_state.dart';
import 'package:cubit1/model/todo.dart';

class TodoCubit extends Cubit<TodoState> {
  final TodoRepository repository;

  TodoCubit(this.repository) : super(TodoInitial());

  Future<void> fetchTodos() async {
    try {
      emit(TodoLoading());
      final todos = await repository.getAll();
      emit(TodoLoaded(todos));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }
}
