import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  static Box get usersBox => Hive.box('users');
  static Box get recordsBox => Hive.box('records');
}
