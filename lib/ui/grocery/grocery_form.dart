import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key,});


  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = "";
  String quantity = "";

  bool get showMessage => itemName.isNotEmpty;
  bool get isValueValid => itemName.length >= 5;
  bool get isQuantityValid => quantityValidation(quantity) == null;
  bool get isCategoryValid => category != null;

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  void onQuantityChanged(String newVal) {
    setState(() {
      quantity = newVal;
    });
  }

  String? quantityValidation(String value) {
    final quantity = int.tryParse(value);
    if (quantity == null) {
      return "Quantity should be a number";
    }
    if (quantity < 5 || quantity > 10) {
      return "The quantity should be between 5 and 10";
    }
    return null;
  }

  // TODO Task 2.2 : add the selected category state
  GroceryCategory? category;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isQuantityValid && isValueValid && isCategoryValid;

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    int selectedQuantity = int.parse(quantity);
    GroceryCategory? selectedCategory = category;
    //  2 - Send it back to the GroceryScreen and close the form
    Navigator.pop(
      context,
      Grocery(
        name: itemName,
        quantity: selectedQuantity,
        category: selectedCategory!,
      ),
    );
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itemName = newValue;
    });
  }

  bool editOnce = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            decoration: InputDecoration(
              label: Text("Quantity"),

              errorText: !editOnce ? quantityValidation(quantity) : null,
            ),
            onChanged: onQuantityChanged,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          const SizedBox(height: 20),

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            isExpanded: true,
            hint: Text("Category"),
            value: category,
            items: GroceryCategory.values
                .map(
                  (c) => DropdownMenuItem(
                    value: c,
                    child: Row(
                      children: [
                        Container(width: 15, height: 15, color: c.color),
                        SizedBox(width: 10),
                        Text(c.label),
                      ],
                    ),
                  ),
                )
                .toList(),
            onChanged: (c) => setState(() => category = c),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text("Create"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
