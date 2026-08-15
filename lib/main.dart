import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_widget.dart';
import 'package:dis_mobile/app/di/providers.dart';
import 'package:dis_mobile/app/main/app.dart';
import 'package:dis_mobile/app/main/app_vm.dart';
import 'package:dis_mobile/data/di/providers.dart';
import 'package:dis_mobile/domain/di/providers.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  //debugPaintSizeEnabled=true;
  //runZoned(() {
    runApp(
      MultiProvider(providers: [
        ...dataProviders,
        ...domainProviders,
        ...appProviders,
      ], child: MainApp()),
    );
 // });
}

class MainApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BaseWidget<AppVM>(
      viewModel: AppVM(),
      builder: (context, model, child) => App(),
    );
  }
}



