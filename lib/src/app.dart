import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/tasks/presentation/bloc/tasks_bloc.dart';
import 'features/tasks/presentation/pages/tasks_page.dart';
import 'injection_container.dart';

class TaskPlannerApp extends StatelessWidget {
  const TaskPlannerApp({super.key, required this.dependencies});

  final InjectionContainer dependencies;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: dependencies,
      child: BlocProvider(
        create: (_) => TasksBloc(
          getTasks: dependencies.getTasks,
          addTask: dependencies.addTask,
          toggleTask: dependencies.toggleTask,
          deleteTask: dependencies.deleteTask,
        )..add(const TasksStarted()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Task Planner',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF2563EB),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF7F8FA),
            useMaterial3: true,
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(),
            ),
          ),
          home: const TasksPage(),
        ),
      ),
    );
  }
}
