import 'package:flutter/material.dart';
import 'package:property_selling/models/user.dart';

class UserManager {
  static final ValueNotifier<UserModel?> currentUserNotifier = ValueNotifier<UserModel?>(null);

  static UserModel? get currentUser => currentUserNotifier.value;

  static void login(UserModel user) {
    currentUserNotifier.value = user;
  }

  static void logout() {
    currentUserNotifier.value = null;
  }
}
