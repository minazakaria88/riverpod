class TaskModel {
  int? id;
  String? title;
  String? description;
  String? priority;
  int? categoryId;
  String? dueDate;
  bool? completed;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;

  TaskModel(
      {this.id,
        this.title,
        this.description,
        this.priority,
        this.categoryId,
        this.dueDate,
        this.completed,
        this.imageUrl,
        this.createdAt,
        this.updatedAt});

  TaskModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    priority = json['priority'];
    categoryId = json['category_id'];
    dueDate = json['due_date'];
    completed = json['completed'];
    imageUrl = json['image_url'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['priority'] = priority;
    data['category_id'] = categoryId;
    data['due_date'] = dueDate;
    data['completed'] = completed;
    data['image_url'] = imageUrl;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}