import 'package:flutter/material.dart';
import 'package:papa_johns/app/core/utils/pj_mask_utils.dart';
import 'package:papa_johns/app/core/utils/pj_semantics_identifier.dart';
import 'package:papa_johns/app/core/utils/pj_string_utils.dart';
import 'package:papa_johns/app/core/utils/pj_validators_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/country.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJCountryZipCodeTextField extends StatefulWidget {
  const PJCountryZipCodeTextField({
    required this.country,
    required this.onChanged,
    this.onFieldSubmitted,
    this.initialValue,
    this.textInputAction,
    this.suffixIcon,
    this.showClearButton = false,
    this.semanticsIdentifier,
    super.key,
  });

  PJCountryZipCodeTextField.search({
    required this.onChanged,
    required VoidCallback onTapSearch,
    required this.initialValue,
    required this.country,
    super.key,
    this.onFieldSubmitted,
    this.semanticsIdentifier,
  }) : textInputAction = TextInputAction.search,
       showClearButton = true,
       suffixIcon = Semantics(
         identifier: PJSemanticsIdentifier.getIconIdentifier('search'),
         child: GestureDetector(
           onTap: onTapSearch,
           child: Padding(
             padding: EdgeInsets.only(right: PJPaddingValue.xs.value),
             child: const PJIcon(PJAssetIcon.search),
           ),
         ),
       );

  final String? initialValue;
  final Function(String?) onChanged;
  final void Function()? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;
  final Country country;
  final bool showClearButton;
  final String? semanticsIdentifier;

  @override
  State<PJCountryZipCodeTextField> createState() => _PJCountryZipCodeTextFieldState();
}

class _PJCountryZipCodeTextFieldState extends State<PJCountryZipCodeTextField> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant PJCountryZipCodeTextField oldWidget) {
    if (oldWidget.initialValue != widget.initialValue && widget.initialValue.isNullOrEmpty) {
      _clearField();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PJMaskTextField(
      key: ValueKey(widget.country),
      label: switch (widget.country) {
        Country.unitedStates => l10n.zipCode,
        Country.canada => l10n.postalCode,
      },
      hint: switch (widget.country) {
        Country.unitedStates => l10n.zipCode,
        Country.canada => l10n.postalCode,
      },
      onChanged: widget.onChanged,
      keyboardType: switch (widget.country) {
        Country.unitedStates => TextInputType.number,
        Country.canada => TextInputType.streetAddress,
      },
      textInputAction: widget.textInputAction,
      maxLength: widget.country.zipCodeLength,
      mask: PJMaskUtils.postalCodeCodeMask(country: widget.country, initialValue: widget.initialValue),
      validator: (zipCode) => PJValidatorsUtils.postalCodeValidator(
        country: widget.country,
        postalCode: zipCode,
        errorMessage: l10n.invalidField(l10n.zipCode),
      ),
      onFieldSubmitted: widget.onFieldSubmitted,
      controller: controller,
      suffixIcon: widget.showClearButton
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (controller.text.isNotEmpty)
                  GestureDetector(
                    onTap: _clearField,
                    child: Padding(
                      padding: EdgeInsets.only(right: PJPaddingValue.xs.value),
                      child: const PJIcon(PJAssetIcon.close, iconSize: PJIconSize.m),
                    ),
                  ),
                if (widget.suffixIcon != null) widget.suffixIcon!,
              ],
            )
          : widget.suffixIcon,
      semanticsIdentifier: widget.semanticsIdentifier,
    );
  }

  void _clearField() {
    controller.clear();
    widget.onChanged('');
  }
}
