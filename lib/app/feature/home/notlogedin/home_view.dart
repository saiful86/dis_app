import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/feature/home/notlogedin/home_mobile_view.dart';
import 'package:dis_mobile/app/feature/home/notlogedin/home_vm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
//import 'package:flutter/src/widgets/framework.dart';

class HomeView extends BasePage<HomeVM> {
  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends BaseStatefulPage<HomeVM,HomeView> with TickerProviderStateMixin {

  AnimationController? animationController;


  @override
  void initState() {

    animationController = AnimationController(
        duration: const Duration(milliseconds: 600), vsync: this);

    super.initState();
  }

  @override
  void dispose() {
    animationController?.dispose();
    super.dispose();
  }


  /* --------------------------------------- */

  /*@override
  Widget buildAppbar(){
    return null;
  }*/


  @override
  void onModelReady(HomeVM model) {
    super.onModelReady(model);
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return HomeMobileView(animationController!);
  }

  @override
  HomeVM initViewModel() {
    return HomeVM(Provider.of(context));
  }


}