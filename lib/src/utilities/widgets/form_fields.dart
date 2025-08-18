import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/extensions/on_strings.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';
import 'package:myflyn/src/utilities/widgets/custom_text_field.dart';

class FormFeild<T> extends StatelessWidget {
  final double? textFieldSuffixWidth;
  final double? textFieldPrefixWidth;
  final bool isRequired;
  final String? lable;
  final String? suffixIcon;
  final String? hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final int? maxLines;
  final int? minLines;
  final bool dropDown;
  final bool numericOnly;
  final List<DropdownMenuItem<String>>? items;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onSuffixTap;
  final String? prefixIcon;
  final Widget? prefixWidget;
  final bool isObscured;
  final Color? suffixIconColor;
  final Color? fillColor;
  final bool? enabled;
  final bool? autoFocus;
  final Widget? suffixWidget;
  final Color? borderColor;
  final VoidCallback? textfeildOntap;
  final String? validationText;
  final Function(String? val)? onDropdownChanged;
  final int? maxLength;

  final Function(String?)? ontextFeildChange;
  final List<TextInputFormatter>? inputFormatter;
  final FocusNode? focusNode;

  const FormFeild({
    super.key,
    required this.isRequired,
    this.textFieldSuffixWidth,
    this.textFieldPrefixWidth,
    this.lable,
    this.hintText,
    this.suffixIcon,
    this.onSuffixTap,
    required this.controller,
    this.validator,
    this.maxLines,
    this.minLines,
    this.dropDown = false,
    this.padding,
    this.items,
    this.prefixIcon,
    this.prefixWidget,
    this.isObscured = false,
    this.numericOnly = false,
    this.suffixIconColor = ColorPallet.primaryPurple,
    this.fillColor = ColorPallet.white,
    this.enabled = true,
    this.autoFocus = false,
    this.suffixWidget,
    this.borderColor,
    this.textfeildOntap,
    this.validationText,
    this.onDropdownChanged,
    this.ontextFeildChange,
    this.inputFormatter,
    this.maxLength,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (lable.isNotNullNorEmpty())
          Text.rich(
            TextSpan(
              text: lable,
              style: ThemeService.bodyText1.copyWith(
                fontWeight: FontWeight.w600,
              ),
              children: [
                if (isRequired)
                  TextSpan(
                    text: "*",
                    style: ThemeService.bodyText2.copyWith(
                      fontWeight: FontWeight.w400,
                      color: ColorPallet.red,
                    ),
                  ),
              ],
            ),
          ),
        SizedBox(height: 10.toScale),
        CustomTextField(
          prefixWidth: textFieldPrefixWidth,
          suffixWidth: textFieldSuffixWidth,
          maxLength: maxLength,
          focusNode: focusNode,
          isObscured: isObscured,
          enabled: enabled ?? true,
          controller: controller,
          fillColor: fillColor!,
          onTap: textfeildOntap,
          borderColor: borderColor ?? ColorPallet.subtitleGrey,
          keyboardType:
              numericOnly ? TextInputType.phone : TextInputType.emailAddress,
          radius: 8,
          maxLines: maxLines ?? 1,
          minLines: minLines ?? 1,
          validator: validator,
          hintText: hintText,
          prefixIcon: prefixIcon,
          prefixWidget: prefixWidget,
          contentPadding:
              padding ??
              EdgeInsets.symmetric(
                vertical: 15.toScale,
                horizontal: 15.toScale,
              ),
          suffixIcon: suffixIcon,
          suffix: suffixWidget,
          onChanged: ontextFeildChange,
          autofocus: autoFocus ?? false,
          inputFormatter: inputFormatter,
        ),
      ],
    );
  }
}
