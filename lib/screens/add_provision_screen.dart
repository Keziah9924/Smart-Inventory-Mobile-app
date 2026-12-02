
import 'package:flutter/material.dart';

const navy = Color(0xFF142B4A);
const background = Color(0xFFF5F7FA);

class AddProvisionScreen extends StatefulWidget {
  const AddProvisionScreen({super.key});

  @override
  State<AddProvisionScreen> createState() =>
      _AddProvisionScreenState();
}

class _AddProvisionScreenState
    extends State<AddProvisionScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final quantityController = TextEditingController();
  final reorderController = TextEditingController();
  final batchController = TextEditingController();
  final supplierController = TextEditingController();

  String selectedCategory = 'Food';
  String selectedUnit = 'Bags';

  DateTime receivedDate = DateTime.now();
  DateTime? expiryDate;

  final categories = [
    'Food',
    'Dairy',
    'Beverages',
    'Hygiene',
    'Cleaning Supplies',
    'Other',
  ];

  final units = [
    'Bags',
    'Cartons',
    'Bottles',
    'Packets',
    'Pieces',
    'Kilograms',
    'Litres',
  ];

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  Future<void> selectDate({required bool isExpiry}) async {
    final today = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: isExpiry
          ? (expiryDate ?? today)
          : receivedDate,
      firstDate: isExpiry
          ? receivedDate
          : DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        if (isExpiry) {
          expiryDate = pickedDate;
        } else {
          receivedDate = pickedDate;

          // An expiry date cannot be before the received date.
          if (expiryDate != null &&
              expiryDate!.isBefore(receivedDate)) {
            expiryDate = null;
          }
        }
      });
    }
  }

  void saveProvision() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (expiryDate != null &&
        expiryDate!.isBefore(receivedDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Expiry date cannot be before the received date.',
          ),
        ),
      );
      return;
    }

    final newProvision = {
      'name': nameController.text.trim(),
      'category': selectedCategory,
      'quantity': int.parse(quantityController.text.trim()),
      'unit': selectedUnit.toLowerCase(),
      'reorderLevel':
          int.parse(reorderController.text.trim()),
      'batchNumber': batchController.text.trim(),
      'receivedDate': formatDate(receivedDate),
      'expiry': expiryDate == null
          ? 'No expiry date'
          : formatDate(expiryDate!),
      'supplier': supplierController.text.trim(),
      'status': 'In Stock',
    };

    // Return the new provision to the previous screen.
    Navigator.pop(context, newProvision);
  }

  @override
  void dispose() {
    nameController.dispose();
    quantityController.dispose();
    reorderController.dispose();
    batchController.dispose();
    supplierController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('Add Provision'),
      ),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'New Provision',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Enter the details of the provision received.',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 25),

              // Provision name
              buildLabel('Provision Name'),
              buildTextField(
                controller: nameController,
                hint: 'e.g. Rice',
                icon: Icons.inventory_2_outlined,
              ),

              const SizedBox(height: 18),

              // Category
              buildLabel('Category'),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: inputDecoration(
                  'Select category',
                  Icons.category_outlined,
                ),
                items: categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedCategory = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 18),

              // Unit
              buildLabel('Unit of Measurement'),
              DropdownButtonFormField<String>(
                initialValue: selectedUnit,
                decoration: inputDecoration(
                  'Select unit',
                  Icons.straighten,
                ),
                items: units.map((unit) {
                  return DropdownMenuItem(
                    value: unit,
                    child: Text(unit),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedUnit = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 18),

              // Quantity and reorder level
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        buildLabel('Quantity Received'),
                        buildTextField(
                          controller: quantityController,
                          hint: 'e.g. 50',
                          icon: Icons.numbers,
                          numberOnly: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        buildLabel('Reorder Level'),
                        buildTextField(
                          controller: reorderController,
                          hint: 'e.g. 10',
                          icon: Icons.warning_amber_outlined,
                          numberOnly: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Batch number
              buildLabel('Batch Number'),
              buildTextField(
                controller: batchController,
                hint: 'e.g. RICE-001',
                icon: Icons.qr_code,
              ),

              const SizedBox(height: 18),

              // Supplier or donor
              buildLabel('Supplier / Donor'),
              buildTextField(
                controller: supplierController,
                hint: 'Enter supplier or donor name',
                icon: Icons.people_outline,
              ),

              const SizedBox(height: 22),

              // Received date
              buildLabel('Date Received'),
              dateField(
                formatDate(receivedDate),
                () => selectDate(isExpiry: false),
              ),

              const SizedBox(height: 18),

              // Expiry date
              buildLabel('Expiry Date'),
              dateField(
                expiryDate == null
                    ? 'Select expiry date (optional)'
                    : formatDate(expiryDate!),
                () => selectDate(isExpiry: true),
              ),

              const SizedBox(height: 30),

              // Save button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: saveProvision,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.save_outlined),
                  label: const Text(
                    'Save Provision',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable field heading
  Widget buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: navy,
        ),
      ),
    );
  }

  // Reusable text input
  Widget buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool numberOnly = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: numberOnly
          ? TextInputType.number
          : TextInputType.text,
      decoration: inputDecoration(hint, icon),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'This field is required';
        }

        if (numberOnly) {
          final number = int.tryParse(value.trim());

          if (number == null || number < 0) {
            return 'Enter a valid whole number';
          }
        }

        return null;
      },
    );
  }

  // Reusable input decoration
  InputDecoration inputDecoration(
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: navy),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade200,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: navy,
          width: 1.5,
        ),
      ),
    );
  }

  // Reusable date selector
  Widget dateField(String value, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey.shade200,
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_month_outlined,
              color: navy,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(value)),
            const Icon(
              Icons.arrow_drop_down,
              color: navy,
            ),
          ],
        ),
      ),
    );
  }
}
