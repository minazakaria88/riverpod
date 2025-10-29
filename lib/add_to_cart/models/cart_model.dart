
import '../../home/data/models/task_model.dart';

class CartModel{
   final TaskModel taskModel;
    int quantity;

   CartModel({
    required this.taskModel,
     this.quantity=1,
   });

  CartModel copyWith({
    TaskModel? taskModel,
    int? quantity,
  }) {
    return CartModel(
      taskModel: taskModel ?? this.taskModel,
      quantity: quantity ?? this.quantity,
    );
  }

}