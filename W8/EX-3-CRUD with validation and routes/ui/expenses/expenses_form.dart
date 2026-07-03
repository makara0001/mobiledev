import 'package:flutter/material.dart';
import '../../models/expense.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _labelInputController = TextEditingController();
  final _valueInputController = TextEditingController();

  String? _validationMessage;

  void _checkInputValidity(String input) {
    if (input.isEmpty) {
      setState(() {
        _validationMessage = null;
      });
      return;
    }

    final value = double.tryParse(input);
    if (value == null || value < 0 || value > 100) {
      setState(() {
        _validationMessage = 'Enter a number between 0 to 100';
      });
    } else {
      setState(() {
        _validationMessage = null;
      });
    }
  }

  void _submitData() {
    if (_validationMessage != null || _valueInputController.text.isEmpty) {
      return;
    }

    final inputTitle = _labelInputController.text;
    final inputAmount = double.parse(_valueInputController.text);

    final item = Expense(
      amount: inputAmount,
      title: inputTitle,
      category: Category.food,
      date: DateTime.now(),
    );

    Navigator.pop<Expense>(context, item);
  }

  void _discardChanges() {
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _labelInputController.dispose();
    _valueInputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a new item')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _labelInputController,
                maxLength: 50,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _valueInputController,
                keyboardType: TextInputType.number,
                maxLength: 50,
                onChanged: _checkInputValidity,
                decoration: InputDecoration(
                  prefixText: '\$ ',
                  labelText: 'Quantity',
                  errorText: _validationMessage,
                  errorStyle: const TextStyle(color: Colors.red),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _discardChanges,
                    child: const Text("Reset"),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: _submitData,
                    child: const Text("Add Item"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
