import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:papa_johns/app/core/utils/pj_mask_utils.dart';
import 'package:papa_johns/app/core/utils/pj_regex.dart';
import 'package:papa_johns/app/core/utils/pj_validators_utils.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:papa_johns/app/domain/shared/enums/country.dart';
import 'package:papa_johns/l10n/l10n.dart';

class PJZipCodeTextField extends StatefulWidget {
  const PJZipCodeTextField({
    required this.onChanged,
    this.onFieldSubmitted,
    this.initialValue,
    this.textInputAction,
    this.suffixIcon,
    this.showClearButton = false,
    this.semanticsIdentifier,
    super.key,
  });

  final String? initialValue;
  final Function(String?) onChanged;
  final void Function()? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;
  final bool showClearButton;
  final String? semanticsIdentifier;

  @override
  State<PJZipCodeTextField> createState() => _PJZipCodeTextFieldState();
}

class _PJZipCodeTextFieldState extends State<PJZipCodeTextField> {
  late TextEditingController controller;
  late MaskTextInputFormatter _formatter;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.initialValue);
    _formatter = _detectFormatter(controller.text);
  }

  MaskTextInputFormatter _detectFormatter(String value) {
    if (value.isEmpty) {
      return MaskTextInputFormatter();
    }

    if (RegExp(hasCharRegExp).hasMatch(value)) {
      return PJMaskUtils.postalCodeCodeMask(country: Country.canada);
    }

    return PJMaskUtils.postalCodeCodeMask(country: Country.unitedStates);
  }

  void _onChanged(String? value) {
    if (value == null) {
      return;
    }
    final newFormatter = _detectFormatter(value);

    if (_formatter.getMask() != newFormatter.getMask()) {
      setState(() {
        _formatter = newFormatter;
        final newText = _formatter.formatEditUpdate(TextEditingValue.empty, TextEditingValue(text: value));
        controller.value = newText;
      });
    }
    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PJTextField(
      label: l10n.zipCodePostalCode,
      hint: l10n.zipCodePostalCode,
      controller: controller,
      inputFormatters: [_formatter],
      maxLength: _formatter.getMask()?.length,
      onChanged: _onChanged,
      validator: (postalCode) {
        final validations = Country.values.map(
          (country) => PJValidatorsUtils.postalCodeValidator(
            country: country,
            postalCode: postalCode,
            errorMessage: l10n.invalidField(l10n.zipCodePostalCode),
          ),
        );
        if (validations.any((validation) => validation == null)) {
          return null;
        }
        return validations.whereType<String>().first;
      },
      suffixIcon: widget.showClearButton
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (controller.text.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      controller.clear();
                      widget.onChanged('');
                    },
                    child: Padding(
                      padding: EdgeInsets.only(right: PJPaddingValue.xs.value),
                      child: const PJIcon(PJAssetIcon.close, iconSize: PJIconSize.m),
                    ),
                  ),
                if (widget.suffixIcon != null) widget.suffixIcon!,
              ],
            )
          : widget.suffixIcon,
    );
  }
}
