import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/core/api/api_helper.dart';
import 'package:osolutions_riverpod/core/helpers/constant.dart';

import '../../../core/api/endpoint.dart';
import '../models/category_model.dart';
import '../models/task_model.dart';

class TasksRepo {
  final ApiHelper apiHelper;

  TasksRepo({required this.apiHelper});

  Future<List<TaskModel>> getTasks(dynamic data) async {
    logger.i(data);
    final response = await apiHelper.getData(
      url: EndPoint.task,
      queryParameters: data,
    );
    return List<TaskModel>.from(
      response.data.map((x) => TaskModel.fromJson(x)),
    );
  }

  Future<List<CategoryModel>> getCategories(dynamic data) async {
    final response = await apiHelper.getData(
      url: EndPoint.category,
      queryParameters: data,
    );
    logger.i(response.data);
    return List<CategoryModel>.from(
      response.data.map((x) => CategoryModel.fromJson(x)),
    );
  }



  Future<TaskModel> updateTask(dynamic data,int id) async {
    final response = await apiHelper.patchData(url: '${EndPoint.task}&id=eq.$id', data: data);
    logger.i(response.data);
    return TaskModel.fromJson(response.data[0]);
  }


  Future<void> deleteTask(int id)async
  {
    await apiHelper.deleteData(url: '${EndPoint.task}&id=eq.$id');
  }


  Future<TaskModel> createTask(dynamic data) async {
    final response = await apiHelper.postData(url: EndPoint.task, data: data);
    return TaskModel.fromJson(response.data[0]);
  }



}


final taskRepositoryProvider=Provider((ref) {
  final apiHelper=ref.watch(apiHelperProvider);
  return TasksRepo(apiHelper: apiHelper);
},);
