import 'package:flutter/material.dart';
import 'package:osolutions_riverpod/home/presentation/screens/widgets/category_list.dart';
import 'package:osolutions_riverpod/home/presentation/screens/widgets/task_list.dart';

import '../../../core/routes/routes.dart';


class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks'),actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () {
            Navigator.pushNamed(context, Routes.addToCart);
          },
        ),
      ],),
      body: Column(
        children: [
          CategoriesListWidget(),
          Expanded(child: TaskSListWidget()),
        ],
      ),
    );
  }
}




