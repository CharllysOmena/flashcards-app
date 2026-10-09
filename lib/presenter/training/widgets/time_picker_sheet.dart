import 'package:flashcards/presenter/shared/colors.dart';
import 'package:flashcards/presenter/shared/themes.dart';
import 'package:flashcards/presenter/shared/widgets/app_buttons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

typedef PickedTime = ({int hour, int minute});

Future<PickedTime?> showTimePickerSheet(
  BuildContext context, {
  required int hour,
  required int minute,
}) {
  return showModalBottomSheet<PickedTime>(
    context: context,
    backgroundColor: AppColors.panel,
    barrierColor: AppColors.scrim,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _TimePickerSheet(hour: hour, minute: minute),
  );
}

class _TimePickerSheet extends StatefulWidget {
  const _TimePickerSheet({required this.hour, required this.minute});

  final int hour;
  final int minute;

  @override
  State<_TimePickerSheet> createState() => _TimePickerSheetState();
}

class _TimePickerSheetState extends State<_TimePickerSheet> {
  late final FixedExtentScrollController _hours = FixedExtentScrollController(
    initialItem: widget.hour,
  );
  late final FixedExtentScrollController _minutes = FixedExtentScrollController(
    initialItem: widget.minute,
  );

  @override
  void dispose() {
    _hours.dispose();
    _minutes.dispose();
    super.dispose();
  }

  Widget _wheel(FixedExtentScrollController controller, int count) {
    return Expanded(
      child: CupertinoPicker.builder(
        scrollController: controller,
        itemExtent: 48,
        childCount: count,
        onSelectedItemChanged: null,
        selectionOverlay: const SizedBox.shrink(),
        itemBuilder: (context, index) => Center(
          child: Text(
            index.toString().padLeft(2, '0'),
            style: AppText.serif(32, tracking: 0),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text('Horário do treino', style: AppText.serif(22)),
            const SizedBox(height: 8),
            SizedBox(
              height: 216,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.chipOff,
                      borderRadius: BorderRadius.circular(AppRadius.block),
                    ),
                  ),
                  Row(
                    children: [
                      _wheel(_hours, 24),
                      Text(':', style: AppText.serif(36, tracking: 0)),
                      _wheel(_minutes, 60),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    label: 'Cancelar',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PrimaryButton(
                    label: 'Confirmar',
                    onPressed: () => Navigator.of(context).pop((
                      hour: _hours.selectedItem % 24,
                      minute: _minutes.selectedItem % 60,
                    )),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
