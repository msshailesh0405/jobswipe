import 'package:flutter/material.dart';

import '../models/profile_model.dart';

class ProfileProvider extends ChangeNotifier {
  ProfileModel? _profile;

  ProfileModel? get profile => _profile;

  bool get isProfileCreated => _profile != null;

  void saveProfile(ProfileModel profile) {
    _profile = profile;
    notifyListeners();
  }

  void updateProfile(ProfileModel profile) {
    _profile = profile;
    notifyListeners();
  }
}