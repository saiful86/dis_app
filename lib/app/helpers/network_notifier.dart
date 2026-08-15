import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dis_mobile/app/helpers/accessible_messenger.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:flutter/material.dart';

class NetworkNotifier {
  static final NetworkNotifier _instance = NetworkNotifier._internal();
  factory NetworkNotifier() => _instance;
  NetworkNotifier._internal();

  final Connectivity _connectivity = Connectivity();
  StreamSubscription? _subscription;

  void startListening(BuildContext context) {
    _subscription = _connectivity.onConnectivityChanged.listen((_) async {
      bool hasInternet = await InternetConnectionChecker.instance.hasConnection;
      if (!hasInternet && context.mounted) {
        // Was a silent, English, three-second SnackBar. Losing connectivity
        // mid-form is exactly the kind of thing a blind user must be told.
        AccessibleMessenger.show(
          context,
          message: 'ইন্টারনেট সংযোগ নেই',
          isSuccess: false,
        );
      }
    });
  }

  void dispose() {
    _subscription?.cancel();
  }
}
