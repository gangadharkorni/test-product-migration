import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/app_bars/deal_app_bar/pj_deal_step_data.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';

class PJDealAppBarStep extends StatelessWidget {
  const PJDealAppBarStep({required this.data, super.key});

  final PJDealStepData data;

  @override
  Widget build(BuildContext context) {
    final isCurrentStep = data.isCurrentStep && !data.hasUpdatedStep;
    final isUpdateStep = data.isCurrentStep && data.hasUpdatedStep;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isCurrentStep) ...{
          Container(
            width: PJUiConstants.dealSelectedItemSizeAppBar,
            height: PJUiConstants.dealSelectedItemSizeAppBar,
            decoration: BoxDecoration(color: context.pjColors.papaGreenBase, shape: BoxShape.circle),
            child: Center(
              child: PJSarabunText.h4(data.bubbleText, fontWeight: PJSarabunFontWeight.bold, color: context.pjColors.black50),
            ),
          ),
          PJGap.xxxs(),
          PJPappaSansText.bodyCopySmall(
            data.isCurrentStep ? data.description.toUpperCase() : data.description,
            color: context.pjColors.papaGreenBase,
          ),
        } else if (isUpdateStep) ...{
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: PJUiConstants.dealSelectedItemSizeAppBar,
                height: PJUiConstants.dealSelectedItemSizeAppBar,
              ),
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  width: PJUiConstants.dealCheckIconSize,
                  height: PJUiConstants.dealCheckIconSize,
                  decoration: BoxDecoration(
                    color: context.pjColors.papaGreenBase,
                    shape: BoxShape.circle,
                    border: Border.all(color: context.pjColors.black50, width: 2),
                  ),
                  child: PJIcon(PJAssetIcon.checkMark, iconSize: PJIconSize.xxxs, color: context.pjColors.black100),
                ),
              ),
            ],
          ),
          PJGap.xxxs(),
          PJPappaSansText.bodyCopySmall(data.description.toUpperCase(), color: context.pjColors.papaGreenBase),
        } else ...{
          if (data.imageUrl case final imageUrl?) ...{
            PJGap.xxxs(),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: PJUiConstants.dealItemSizeAppBar,
                  height: PJUiConstants.dealItemSizeAppBar,
                ),
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: Container(
                    width: PJUiConstants.dealCheckIconSize,
                    height: PJUiConstants.dealCheckIconSize,
                    decoration: BoxDecoration(
                      color: context.pjColors.papaGreenBase,
                      shape: BoxShape.circle,
                      border: Border.all(color: context.pjColors.black50, width: 2),
                    ),
                    child: PJIcon(PJAssetIcon.checkMark, iconSize: PJIconSize.xxxs, color: context.pjColors.black100),
                  ),
                ),
              ],
            ),
            PJGap.xxs(),
            PJSarabunText.caption(data.description, color: context.pjColors.black700),
          } else ...{
            PJGap.xxxs(),
            Container(
              width: PJUiConstants.dealItemSizeAppBar,
              height: PJUiConstants.dealItemSizeAppBar,
              decoration: BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: context.pjColors.papaGreenBase),
              ),
              padding: EdgeInsets.all(PJPaddingValue.xxxs.value),
              child: Padding(
                padding: EdgeInsets.only(bottom: data.showMore ? PJPaddingValue.xxs.value : 0),
                child: Center(
                  child: PJSarabunText.bodyCopyLarge(
                    data.bubbleText,
                    fontWeight: PJSarabunFontWeight.bold,
                    color: context.pjColors.black500,
                  ),
                ),
              ),
            ),
            PJGap.xxs(),
            PJSarabunText.caption(data.description, color: context.pjColors.black700),
          },
        },
      ],
    );
  }
}
