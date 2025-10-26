import 'package:cubit1/cubit/counter.cubit.dart';
import 'package:cubit1/cubit/counter.state.dart';
import 'package:cubit1/repository/todo_reprository.dart';
import 'package:cubit1/todo/cubit2/todo_cubit.dart';
import 'package:cubit1/todo/cubit2/todo_state.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Count extends StatelessWidget {
  const Count({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cubit Counter',
      home: MultiBlocProvider(
        providers: [
          BlocProvider<CounterCubit>(
            create: (context) => CounterCubit(),
          ),
          BlocProvider<TodoCubit>(
            create: (context) => TodoCubit(TodoRepository()),
          ),
        ],
        child: MyHomePage(title: 'Cubit Counter'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    context.read<TodoCubit>().fetchTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 230, 202, 211),
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<CounterCubit, CounterState>(builder: (context, state) {
              return Text(
                state.count.toString(),
                style: const TextStyle(fontSize: 25),
              );
            }),
            SizedBox(
              height: 30,
            ),
            BlocBuilder<TodoCubit, TodoState>(builder: (context, state) {
              if (state is TodoLoading) {
                return const CircularProgressIndicator();
              } else if (state is TodoLoaded) {
                return Expanded(
                    child: ListView.builder(
                        itemCount: state.todos.length,
                        itemBuilder: (context, index) {
                          final todo = state.todos[index];
                          return ListTile(
                            title: Text(todo.title),
                            trailing: Icon(
                              todo.completed
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color:
                                  todo.completed ? Colors.green : Colors.grey,
                            ),
                          );
                        }));
              } else if (state is TodoError) {
                return Text('Error: ${state.message}');
              } else {
                return SizedBox.shrink();
              }
            })
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterCubit>().increment();
            },
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterCubit>().decrement();
            },
            tooltip: 'dectement',
            child: const Icon(Icons.minimize),
          ),
        ],
      ),
    );
  }
}
