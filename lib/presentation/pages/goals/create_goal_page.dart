import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/presentation/widgets/common/custom_button.dart';
import 'package:save_more/presentation/widgets/common/custom_text_field.dart';

class CreateGoalPage extends StatefulWidget {
  const CreateGoalPage({super.key});

  @override
  State<CreateGoalPage> createState() => _CreateGoalPageState();
}

class _CreateGoalPageState extends State<CreateGoalPage> {
  final _goalNameController = TextEditingController();
  final _goalAmountController = TextEditingController();
  String? _currency;
  DateTime? _deadline;

  void _handleSaveGoal() {
    // Implement save functionality
    Get.offAllNamed(RouteNames.goalsOnboarding);
  }

  void _pickDeadline() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _deadline) {
      setState(() {
        _deadline = picked;
      });
    }
  }

  @override
  void dispose() {
    _goalNameController.dispose();
    _goalAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Create New Goal',
          style: AppTextStyles.h2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Add Cover Button
            Center(
              child: GestureDetector(
                onTap: () => Get.toNamed(RouteNames.addCover),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!, width: 2),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 40,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingMd),
                    Text(
                      'Add Cover',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            CustomTextField(
              label: 'Goal Name',
              controller: _goalNameController,
              hintText: 'e.g. Vacation, New Car, etc.',
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            CustomTextField(
              label: 'Goal Amount',
              controller: _goalAmountController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Currency'),
              value: _currency,
              onChanged: (String? newValue) {
                setState(() {
                  _currency = newValue;
                });
              },
              items: <String>['USD', 'EUR', 'GBP']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Deadline (Optional)',
                hintText: _deadline == null
                    ? 'Set your deadline'
                    : _deadline.toString(),
                suffixIcon: const Icon(Icons.calendar_today),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                ),
              ),
              readOnly: true,
              onTap: _pickDeadline,
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            CustomTextField(
              label: 'Note (Optional)',
              hintText: 'Add any additional information',
            ),
            const Spacer(),
            Row(
              children: <Widget>[
                Expanded(
                  child: CustomButton(
                    text: 'Cancel',
                    onPressed: () => Get.back(),
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingMd),
                Expanded(
                  child: CustomButton(
                    text: 'Save',
                    onPressed: _handleSaveGoal,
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
