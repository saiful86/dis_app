import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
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
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No Internet Connection!"),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 3),
          ),
        );
      }
    });
  }

  void dispose() {
    _subscription?.cancel();
  }
}
