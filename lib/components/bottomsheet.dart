import 'package:flutter/material.dart';
import 'package:eazydoctor/app_config/style.dart';
import 'package:intl/intl.dart';

class DateRangeBottomSheet extends StatefulWidget {
  @override
  _DateRangeBottomSheetState createState() => _DateRangeBottomSheetState();
}

class _DateRangeBottomSheetState extends State<DateRangeBottomSheet> {
  DateTime? _fromDate;
  DateTime? _toDate;

  final DateFormat formatter = DateFormat('dd-MM-yyyy');

  void _pickFromDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() => _fromDate = date);
    }
  }

  void _pickToDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() => _toDate = date);
    }
  }

  void _onShowPressed() {
    if (_fromDate != null && _toDate != null) {
      Navigator.pop(context, {
        'from': _fromDate,
        'to': _toDate,
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select both dates")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          runSpacing: 12,
          children: [
            TextButton.icon(
              icon: const Icon(Icons.calendar_today, color: KFarmergreen),
              label: Text(
                _fromDate != null
                    ? 'From: ${formatter.format(_fromDate!)}'
                    : 'Select From Date',
                style: const TextStyle(color: KFarmergreen),
              ),
              onPressed: _pickFromDate,
            ),
            TextButton.icon(
              icon: const Icon(Icons.calendar_today, color: KFarmergreen),
              label: Text(
                _toDate != null
                    ? 'To: ${formatter.format(_toDate!)}'
                    : 'Select To Date',
                style: const TextStyle(color: KFarmergreen),
              ),
              onPressed: _pickToDate,
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: _onShowPressed,
              child: const Text('Show'),
              style: ElevatedButton.styleFrom(
                backgroundColor: KFarmergreen, // Button background
                foregroundColor: KFarmerwhite, // Text color
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),

    );
  }
}