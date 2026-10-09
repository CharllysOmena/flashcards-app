import 'package:flutter/material.dart';

import '../colors.dart';
import '../themes.dart';

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: AppText.label()),
    );
  }
}

class FieldError extends StatelessWidget {
  const FieldError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          const Icon(Icons.error_outline, size: 16, color: AppColors.alert),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              message,
              style: AppText.sans(
                13,
                weight: FontWeight.w500,
                color: AppColors.alert,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.onChanged,
    this.initialValue = '',
    this.errorText,
    this.autofocus = false,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  final String label;
  final String hint;
  final String initialValue;
  final String? errorText;
  final bool autofocus;
  final TextInputAction textInputAction;
  final ValueChanged<String> onChanged;
  final VoidCallback? onSubmitted;

  OutlineInputBorder _border(Color color, double width) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadius.card),
    borderSide: BorderSide(color: color, width: width),
  );

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null;
    final idle = _border(hasError ? AppColors.alert : AppColors.line, 1.5);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        TextFormField(
          initialValue: initialValue,
          autofocus: autofocus,
          onChanged: onChanged,
          onFieldSubmitted: (_) => onSubmitted?.call(),
          textInputAction: textInputAction,
          textCapitalization: TextCapitalization.none,
          cursorColor: AppColors.ink,
          style: AppText.sans(17),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppText.sans(17, color: AppColors.placeholder),
            filled: true,
            fillColor: AppColors.panel,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            enabledBorder: idle,
            border: idle,
            focusedBorder: _border(
              hasError ? AppColors.alert : AppColors.deepGreen,
              2,
            ),
          ),
        ),
        if (hasError) FieldError(errorText!),
      ],
    );
  }
}
