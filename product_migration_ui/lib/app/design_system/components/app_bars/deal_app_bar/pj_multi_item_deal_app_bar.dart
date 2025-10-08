import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/design_system/components/app_bars/deal_app_bar/pj_deal_app_bar_step.dart';
import 'package:papa_johns/app/design_system/components/app_bars/deal_app_bar/pj_deal_app_bar_step_separator.dart';
import 'package:papa_johns/app/design_system/components/app_bars/deal_app_bar/pj_deal_step_data.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/texts/pj_text_style.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/presentation/general/pj_ui_constants.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJMultiItemDealAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PJMultiItemDealAppBar({
    required this.title,
    required this.numberItemsAdded,
    required this.itemsAddedText,
    required this.steps,
    required this.onPressBack,
    this.showBottom = true,
    this.bottom,
    this.bottomHeight,
    super.key,
  });

  final String title;
  final int numberItemsAdded;
  final String itemsAddedText;
  final List<PJDealStepData> steps;
  final VoidCallback onPressBack;
  final bool showBottom;
  final Widget? bottom;
  final double? bottomHeight;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: _shouldShowBottom ? context.pjColors.black50 : Colors.transparent,
    child: Column(
      children: [
        Material(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: PJRadius.s.value)),
          color: context.pjColors.black50,
          elevation: 2,
          child: AppBar(
            backgroundColor: context.pjColors.black50,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: PJRadius.s.value)),
            scrolledUnderElevation: 0,
            clipBehavior: Clip.antiAlias,
            centerTitle: false,
            toolbarHeight: PJUiConstants.multiStepDealAppBarHeight,
            titleSpacing: PJPaddingValue.xxs.value,
            leadingWidth: 32,
            leading: Padding(
              padding: EdgeInsets.fromLTRB(PJPaddingValue.xxs.value, 0, 0, PJPaddingValue.xs.value),
              child: GestureDetector(onTap: onPressBack, child: const PJIcon(PJAssetIcon.back)),
            ),
            title: Row(
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 80),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PJPappaSansText.h4(title.toUpperCase(), color: context.pjColors.papaGreenBase, maxLines: 2),
                      PJRichText(spans: _itemsAddedDetails(context)),
                    ],
                  ),
                ),
                PJGap.xxs(),
                if (steps.isNotEmpty)
                  ..._displayedSteps(context).mapIndexed((index, step) {
                    if (index > 0) {
                      return [const PJDealAppBarStepSeparator(), PJDealAppBarStep(data: step)];
                    }
                    return [PJDealAppBarStep(data: step)];
                  }).flattened,
              ],
            ),
          ),
        ),
        if (_shouldShowBottom) bottom!,
      ],
    ),
  );

  bool get _shouldShowBottom => showBottom && bottom != null && bottomHeight != null;

  @override
  Size get preferredSize {
    if (_shouldShowBottom) {
      return Size.fromHeight(PJUiConstants.multiStepDealAppBarHeight + bottomHeight!);
    }
    return const Size.fromHeight(PJUiConstants.multiStepDealAppBarHeight);
  }

  List<PJDealStepData> _displayedSteps(BuildContext context) {
    if (steps.length <= 4) {
      return steps;
    }
    final currentStepIndex = steps.indexWhere((step) => step.isCurrentStep);
    final fromStep = currentStepIndex < 2 ? 0 : currentStepIndex - 2;
    final toStep = currentStepIndex < 2 ? 3 : fromStep + 3;
    if (toStep >= (steps.length - 1)) {
      return steps.sublist(steps.length - 4, steps.length);
    }
    return steps.sublist(fromStep, toStep) +
        [PJDealStepData(bubbleText: '...', description: context.l10n.more.capitalizeFirstLetter(), isCurrentStep: false, showMore: true)];
  }

  List<PJSpan> _itemsAddedDetails(BuildContext context) {
    final textStyle = PJTextStyle.sarabunCaption(color: context.pjColors.black700);
    final textStyleBold = PJTextStyle.sarabunCaption(
      color: (numberItemsAdded == 0) ? context.pjColors.papaGreenBase : context.pjColors.black700,
      fontWeight: PJSarabunFontWeight.bold,
    );
    return <PJSpan>[PJSpan((numberItemsAdded).toString(), style: textStyleBold), PJSpan(itemsAddedText, style: textStyle)];
  }
}
