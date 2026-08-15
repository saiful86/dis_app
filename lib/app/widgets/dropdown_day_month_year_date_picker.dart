import 'package:dis_mobile/app/theme/theme.dart';
import 'package:flutter/material.dart';

class DropdownDatePicker extends StatefulWidget {
  final ValueChanged<DateTime?>? onDateChanged;

  /// What this date is for, e.g. 'Date of birth'.
  ///
  /// The three dropdowns only announce 'Year', 'Month' and 'Day' on their own,
  /// which tells a screen reader user nothing about which date they are
  /// editing when a form holds several.
  final String? fieldLabel;

  const DropdownDatePicker({Key? key, this.onDateChanged, this.fieldLabel})
      : super(key: key);

  @override
  _DropdownDatePickerState createState() => _DropdownDatePickerState();
}

class _DropdownDatePickerState extends State<DropdownDatePicker> {
  int? selectedDay;
  int? selectedMonth;
  int? selectedYear;

  // Years descending from 2100 to 1900
  final List<int> years = List<int>.generate(100, (i) => DateTime.now().year - i);

  // Use short month names to save horizontal space
  final List<String> monthsShort = const [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun",
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
  ];

  List<int> getDaysForMonth(int year, int month) {
    if (month < 1 || month > 12) return [];
    // DateTime will roll over correctly if we ask day 0 of next month
    final lastDayOfMonth = DateTime(year, month + 1, 0).day;
    return List<int>.generate(lastDayOfMonth, (i) => i + 1);
  }

  List<int> days = List<int>.generate(31, (i) => i + 1);

  DateTime? getSelectedDate() {
    if (selectedDay == null || selectedMonth == null || selectedYear == null) return null;
    try {
      return DateTime(selectedYear!, selectedMonth!, selectedDay!);
    } catch (_) {
      return null;
    }
  }

  void _maybeNotify() {
    widget.onDateChanged?.call(getSelectedDate());
  }

  void _onMonthOrYearChanged() {
    //if (selectedMonth != null && selectedYear != null) {
    if (selectedMonth != null && selectedYear != null) {
      final newDays = getDaysForMonth(selectedYear!, selectedMonth!);
      setState(() {
        days = newDays;
        // if previously selected day is bigger than new month's last day, clamp it
        if (selectedDay != null && selectedDay! > days.last) {
          selectedDay = days.last;
        }
      });
      _maybeNotify();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use LayoutBuilder so we can fallback to a horizontal scroll on very narrow widths
    return LayoutBuilder(builder: (context, constraints) {
      final isNarrow = constraints.maxWidth < 360;

      final baseDecoration = InputDecoration(
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(),
        // Keeps each dropdown a 48dp target without repainting it larger.
        constraints: const BoxConstraints(minHeight: AppSizes.minTapTarget),
      );

      final pickerRow = Row(
        children: [

          // Year
          Expanded(
            flex: 3,
            child: DropdownButtonFormField<int>(
              value: selectedYear,
              decoration: baseDecoration.copyWith(labelText: "Year"),
              isExpanded: true,
              isDense: true,
              items: years
                  .map((y) => DropdownMenuItem<int>(value: y, child: Text("$y")))
                  .toList(),
              onChanged: (v) {
                setState(() => selectedYear = v);
                _onMonthOrYearChanged();
              },
            ),
          ),
          const SizedBox(width: 8),
          // Month
          Expanded(
            flex: 3,
            child: DropdownButtonFormField<int>(
              value: selectedMonth,
              decoration: baseDecoration.copyWith(labelText: "Month"),
              isExpanded: true,
              isDense: true,
              items: List.generate(
                monthsShort.length,
                    (i) => DropdownMenuItem<int>(
                  value: i + 1,
                  child: Text(monthsShort[i]),
                ),
              ),
              onChanged: (v) {
                setState(() => selectedMonth = v);
                _onMonthOrYearChanged();
              },
            ),
          ),
          const SizedBox(width: 8),
          // Day
          Expanded(
            flex: 2,
            child: DropdownButtonFormField<int>(
              value: selectedDay,
              decoration: baseDecoration.copyWith(labelText: "Day"),
              isExpanded: true,
              isDense: true,
              items: days
                  .map((d) => DropdownMenuItem<int>(value: d, child: Text("$d")))
                  .toList(),
              onChanged: (v) {
                setState(() => selectedDay = v);
                _maybeNotify();
              },
            ),
          ),

        ],
      );

      // Naming the group stops the three parts announcing as bare
      // 'Year'/'Month'/'Day' when a form contains more than one date.
      Widget labelled(Widget picker) => widget.fieldLabel == null
          ? picker
          : Semantics(
              container: true,
              explicitChildNodes: true,
              label: widget.fieldLabel,
              child: picker,
            );

      // If the available width is very small, wrap in horizontal scroll so no overflow occurs.
      if (isNarrow) {
        return labelled(SizedBox(
          //scrollDirection: Axis.horizontal,
          // Was a fixed height of 45, which clipped the dropdowns once the
          // user raised the system font size.
          width: double.infinity,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: 560, // allow content to layout
              minHeight: AppSizes.minTapTarget,
            ),
            child: pickerRow,
          ),
        ));
      }

      return labelled(pickerRow);
    });
  }
}
