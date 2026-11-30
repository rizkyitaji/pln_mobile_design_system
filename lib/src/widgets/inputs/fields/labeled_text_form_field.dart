import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pln_mobile_design_system/pln_mobile_design_system.dart';

class AppLabeledTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String label;
  final bool required;
  final String? hintText;
  final bool readOnly;
  final bool? enabled;
  final bool? enableInteractiveSelection;
  final bool? canRequestFocus;
  final EditableTextContextMenuBuilder? contextMenuBuilder;
  final int maxLines;
  final int? minLines;
  final int? maxLength;
  final String? prefixText;
  final String? counterText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization? textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final void Function(String?)? onSaved;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;
  final Widget? prefixIcon;
  final BoxConstraints? prefixIconConstraints;
  final void Function(String)? onChanged;
  final Widget? suffixLabelIcon;
  final FocusNode? focusNode;
  final Color? fillColor;
  final Widget? suffixLabel;
  final InputBorder? border;
  final String? initialValue;
  final Widget? actionWidget;
  final double? actionWidgetSpace;
  final TextStyle? style;
  final String? errorText;
  final TextStyle? labelStyle, hintStyle, errorStyle, helperStyle;
  final int? errorMaxLines;
  final String? helperText;
  final AutovalidateMode? autovalidateMode;

  const AppLabeledTextFormField({
    super.key,
    this.controller,
    required this.label,
    this.labelStyle,
    this.hintStyle,
    this.onChanged,
    this.required = false,
    this.hintText,
    this.readOnly = false,
    this.enabled,
    this.enableInteractiveSelection,
    this.canRequestFocus,
    this.contextMenuBuilder,
    this.maxLines = 1,
    this.maxLength,
    this.minLines,
    this.prefixText,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.onTap,
    this.suffixIcon,
    this.textInputAction,
    this.textCapitalization,
    this.counterText,
    this.suffixIconConstraints,
    this.prefixIcon,
    this.prefixIconConstraints,
    this.suffixLabelIcon,
    this.focusNode,
    this.fillColor,
    this.onSaved,
    this.suffixLabel,
    this.border,
    this.initialValue,
    this.actionWidget,
    this.actionWidgetSpace,
    this.style,
    this.errorText,
    this.errorStyle,
    this.errorMaxLines,
    this.helperText,
    this.helperStyle,
    this.autovalidateMode,
  });

  @override
  State<AppLabeledTextFormField> createState() =>
      _AppLabeledTextFormFieldState();
}

class _AppLabeledTextFormFieldState extends State<AppLabeledTextFormField> {
  String? _validatorError;

  @override
  Widget build(BuildContext context) {
    final hasManualError =
        widget.errorText != null && widget.errorText!.isNotEmpty;
    final activeError = hasManualError ? widget.errorText : _validatorError;
    final hasError = activeError != null && activeError.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                AppFieldLabel(
                  label: widget.label,
                  required: widget.required,
                  style: widget.labelStyle,
                ),
                if (widget.suffixLabelIcon != null) ...[
                  AppSpacing.w4,
                  widget.suffixLabelIcon ?? SizedBox(),
                ],
              ],
            ),
            widget.suffixLabel ?? SizedBox(),
          ],
        ),
        AppSpacing.h8,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: widget.controller,
                readOnly: widget.readOnly,
                enabled: widget.enabled,
                enableInteractiveSelection:
                    widget.enableInteractiveSelection ?? !widget.readOnly,
                canRequestFocus: widget.canRequestFocus ?? !widget.readOnly,
                contextMenuBuilder:
                    widget.contextMenuBuilder ??
                    (widget.enableInteractiveSelection == false ||
                            (widget.readOnly &&
                                widget.enableInteractiveSelection != true)
                        ? (context, editableTextState) =>
                              const SizedBox.shrink()
                        : (context, editableTextState) =>
                              AdaptiveTextSelectionToolbar.editableText(
                                editableTextState: editableTextState,
                              )),
                style: widget.style,
                maxLines: widget.maxLines,
                minLines: widget.minLines,
                initialValue: widget.initialValue,
                maxLength: widget.maxLength,
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                textCapitalization:
                    widget.textCapitalization ?? TextCapitalization.none,
                autovalidateMode:
                    widget.autovalidateMode ??
                    AutovalidateMode.onUserInteraction,
                inputFormatters: widget.inputFormatters,
                validator:
                    widget.validator != null
                        ? (val) {
                          final result = widget.validator!(val);
                          if (_validatorError != result) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              if (mounted && _validatorError != result) {
                                setState(() => _validatorError = result);
                              }
                            });
                          }
                          return result;
                        }
                        : null,
                onTap: widget.onTap,
                onChanged: widget.onChanged,
                focusNode: widget.focusNode,
                onSaved: widget.onSaved,
                decoration: InputDecoration(
                  errorMaxLines: widget.errorMaxLines ?? 3,
                  errorStyle: const TextStyle(
                    height: 0.01,
                    fontSize: 0,
                    color: Colors.transparent,
                  ),
                  hintText: widget.hintText,
                  hintStyle: widget.hintStyle,
                  suffixIcon: widget.suffixIcon,
                  prefixIcon: widget.prefixIcon,
                  prefixIconConstraints: widget.prefixIconConstraints,
                  prefix:
                      widget.prefixText != null
                          ? Text(widget.prefixText!)
                          : null,
                  filled: true,
                  counterText: widget.counterText,
                  fillColor: widget.fillColor,
                  suffixIconConstraints: widget.suffixIconConstraints,
                  contentPadding: EdgeInsets.all(AppSizes.s12),
                  border:
                      widget.border ??
                      OutlineInputBorder(
                        borderRadius: AppRadius.rounded8,
                        borderSide: BorderSide(
                          color:
                              hasManualError
                                  ? AppColors.borderError
                                  : AppColors.border,
                        ),
                      ),
                  enabledBorder:
                      widget.border ??
                      OutlineInputBorder(
                        borderRadius: AppRadius.rounded8,
                        borderSide: BorderSide(
                          color:
                              hasManualError
                                  ? AppColors.borderError
                                  : AppColors.border,
                        ),
                      ),
                  focusedBorder:
                      widget.border ??
                      OutlineInputBorder(
                        borderRadius: AppRadius.rounded8,
                        borderSide: BorderSide(
                          color:
                              hasManualError
                                  ? AppColors.borderError
                                  : AppColors.borderPrimary,
                        ),
                      ),
                  errorBorder:
                      widget.border ??
                      OutlineInputBorder(
                        borderRadius: AppRadius.rounded8,
                        borderSide: const BorderSide(
                          color: AppColors.borderError,
                        ),
                      ),
                  focusedErrorBorder:
                      widget.border ??
                      OutlineInputBorder(
                        borderRadius: AppRadius.rounded8,
                        borderSide: const BorderSide(
                          color: AppColors.borderError,
                        ),
                      ),
                ),
              ),
            ),
            ...(widget.actionWidget != null
                ? [
                  SizedBox(width: widget.actionWidgetSpace),
                  widget.actionWidget!,
                ]
                : []),
          ],
        ),
        if (hasError) ...[
          AppSpacing.h4,
          Text(
            activeError,
            maxLines: widget.errorMaxLines ?? 3,
            overflow: TextOverflow.ellipsis,
            style:
                widget.errorStyle ??
                context.textTheme.bodyCaption.copyWith(
                  color: AppColors.textError,
                ),
          ),
        ] else if (widget.helperText != null &&
            widget.helperText!.isNotEmpty) ...[
          AppSpacing.h4,
          Text(
            widget.helperText!,
            style:
                widget.helperStyle ??
                context.textTheme.bodyCaption.copyWith(
                  color: AppColors.textInfo,
                ),
          ),
        ],
      ],
    );
  }
}
