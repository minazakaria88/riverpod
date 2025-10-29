class CompleteModel {
  String ? name;
  bool ? value;
  CompleteModel({this.name, this.value});
}


List<CompleteModel> completeList = [
  CompleteModel(name: 'Completed', value: true),
  CompleteModel(name: 'Not Completed', value: false),
];