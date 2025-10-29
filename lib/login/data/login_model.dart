class LoginModel
{
  int ? id;
  String ? name;
  String ? email;


  LoginModel({
    this.id,
    this.name,
    this.email,
  });



  LoginModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];

  }
}
