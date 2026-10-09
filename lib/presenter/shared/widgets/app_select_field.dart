import 'package:flutter/material.dart';

import '../colors.dart';
import '../themes.dart';
import 'app_text_field.dart';

typedef SelectOption<T> = ({T value, String label});

class AppSelectField<T> extends StatelessWidget {
  const AppSelectField({
    super.key,
    required this.label,
    required this.hint,
    required this.options,
    required this.selectedIndex,
    required this.onChanged,
    this.errorText,
  });

  final String label;
  final String hint;
  final List<SelectOption<T>> options;
  final int? selectedIndex;
  final ValueChanged<T> onChanged;
  final String? errorText;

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
        DropdownButtonFormField<int>(
          initialValue: selectedIndex,
          isExpanded: true,
          onChanged: (index) {
            if (index != null) {
              onChanged(options[index].value);
            }
          },
          items: [
            for (var index = 0; index < options.length; index++)
              DropdownMenuItem(value: index, child: Text(options[index].label)),
          ],
          hint: Text(
            hint,
            style: AppText.sans(17, color: AppColors.placeholder),
          ),
          icon: const Icon(Icons.expand_more_rounded, color: AppColors.inkSoft),
          dropdownColor: AppColors.panel,
          borderRadius: BorderRadius.circular(AppRadius.card),
          style: AppText.sans(17),
          decoration: InputDecoration(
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
