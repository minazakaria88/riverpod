import 'package:flutter/cupertino.dart';

extension HeightAndWidth on int {
  SizedBox get height => SizedBox(height: toDouble());
  SizedBox get width => SizedBox(width: toDouble());
}

extension NullOrEmpty on String? {
  bool get isNullOrEmpty => this == null || this == '';
}




extension  Navigation on BuildContext
{
  Future<dynamic> pushNamed(String routeName, {Object? arguments})
  {
    return Navigator.of(this).pushNamed(routeName,arguments: arguments);
  }


  Future<dynamic> pushReplacementNamed(String routeName, {Object? arguments})
  {
    return Navigator.of(this).pushReplacementNamed(routeName,arguments: arguments);
  }


  Future<dynamic> pushNamedAndRemoveUntil(String routeName,RoutePredicate newRoute,{Object? arguments})
  {
    return Navigator.of(this).pushNamedAndRemoveUntil(routeName,newRoute,arguments: arguments);
  }

  dynamic pop([dynamic result])
  {
    Navigator.of(this).pop(result);
  }

  void popUntil(String routeName)
  {
    Navigator.of(this).popUntil(ModalRoute.withName(routeName));
  }

}
