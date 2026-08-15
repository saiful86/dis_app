import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/app/model/section1.dart';
import 'package:dis_mobile/app/model/intro.dart';
import 'package:dis_mobile/generated/l10n.dart';

import 'reviewdata_mobile_view.dart';
import 'reviewdata_vm.dart';

class ReviewDataView extends BasePage<ReviewDataVM> {
  final ReviewDataViewParams params;

  ReviewDataView(this.params);

  @override
  _ReviewDataViewState createState() => _ReviewDataViewState();
}

class _ReviewDataViewState
    extends BaseStatefulPage<ReviewDataVM, ReviewDataView> {
  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      backgroundColor: AppColors.appBarColor,
      centerTitle: true,
      title: Text(
        S.of(context).reviewData,
        style: TextStyle(
          fontFamily: AppFonts.primary,
                    fontFamilyFallback: AppFonts.fallback,
          color: AppColors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          fontStyle: FontStyle.normal,
        ),
      ),
      elevation: 0,
    );
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return ReviewDataMobileView();
  }

  @override
  ReviewDataVM initViewModel() {
    return ReviewDataVM(widget.params);
  }
}

class ReviewDataViewParams {
  final Intro personal;
  final Section1 ktpAddress;

  ReviewDataViewParams(this.personal, this.ktpAddress);
}
