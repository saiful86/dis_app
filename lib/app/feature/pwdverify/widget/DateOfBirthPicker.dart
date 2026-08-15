import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateOfBirthPicker extends StatefulWidget {
  final ValueChanged<DateTime>? onDateSelected; // Changed to DateTime

  DateOfBirthPicker({this.onDateSelected});

  @override
  _DateOfBirthPickerState createState() => _DateOfBirthPickerState();
}

class _DateOfBirthPickerState extends State<DateOfBirthPicker> {
  TextEditingController _dateController = TextEditingController();
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    DateTime currentDate = _selectedDate ?? DateTime.now();
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null && pickedDate != currentDate) {
      setState(() {
        _selectedDate = pickedDate;
        String formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
        _dateController.text = formattedDate;
        if (widget.onDateSelected != null) {
          widget.onDateSelected!(pickedDate); // Pass DateTime
        }
      });
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'জন্ম তারিখ',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              Semantics(
                label: 'Mandatory Field',
                child: RichText(
                    text: TextSpan(
                      text: ' *',
                      style: TextStyle(color: Colors.red, fontSize: 16.0),
                    )),
              ),
            ],
          ),
          SizedBox(height: 8),
          TextField(
            controller: _dateController,
            readOnly: true,
            onTap: () => _selectDate(context),
            decoration: InputDecoration(
              hintText: 'dd/MM/yyyy',
              border: OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(Icons.calendar_today),
                onPressed: () => _selectDate(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
