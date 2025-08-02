import 'package:cades_flutter_template/common/widgets/common_text_field.dart';
import 'package:cades_flutter_template/controller/admin/salary_ranges_controller.dart';
import 'package:cades_flutter_template/model/admin/salary_ranges.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SalaryRangesScreen extends StatelessWidget {
  SalaryRangesScreen({super.key});

  final SalaryRangeController controller = Get.put(SalaryRangeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salary Ranges'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Salary Range List
            Expanded(
              child: StreamBuilder<List<SalaryRange>>(
                stream: controller.salaryRangeStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  final salaryRanges = snapshot.data ?? [];

                  return ListView.builder(
                    itemCount: salaryRanges.length,
                    itemBuilder: (context, index) {
                      final range = salaryRanges[index];
                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          title: Text(
                            'Min: ${range.minSalary},\nMax: ${range.maxSalary},\nCurrency: ${range.currency}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  final TextEditingController minEdit =
                                      TextEditingController(
                                          text: range.minSalary.toString());
                                  final TextEditingController maxEdit =
                                      TextEditingController(
                                          text: range.maxSalary.toString());
                                  String currencyEdit = range.currency ?? 'INR';

                                  showDialog(
                                    context: context,
                                    builder: (_) {
                                      return StatefulBuilder(
                                        builder: (context, setState) =>
                                            AlertDialog(
                                          title:
                                              const Text('Edit Salary Range'),
                                          content: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              CommonTextField(
                                                controller: minEdit,
                                                keyboardType:
                                                    TextInputType.number,
                                                label: 'Min Salary',
                                              ),
                                              const SizedBox(height: 10),
                                              CommonTextField(
                                                controller: maxEdit,
                                                keyboardType:
                                                    TextInputType.number,
                                                label: 'Max Salary',
                                              ),
                                              const SizedBox(height: 10),
                                              DropdownButton<String>(
                                                value: currencyEdit,
                                                onChanged: (value) {
                                                  if (value != null) {
                                                    setState(() {
                                                      currencyEdit = value;
                                                    });
                                                  }
                                                },
                                                items:
                                                    ['INR', 'USD'].map((cur) {
                                                  return DropdownMenuItem(
                                                    value: cur,
                                                    child: Text(cur),
                                                  );
                                                }).toList(),
                                              ),
                                            ],
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Get.back(),
                                              child: const Text('Cancel'),
                                            ),
                                            ElevatedButton(
                                              onPressed: () {
                                                final min = int.tryParse(
                                                    minEdit.text.trim());
                                                final max = int.tryParse(
                                                    maxEdit.text.trim());
                                                if (min != null &&
                                                    max != null &&
                                                    min <= max &&
                                                    range.id != null) {
                                                  final updated = SalaryRange(
                                                    id: range.id,
                                                    minSalary: min,
                                                    maxSalary: max,
                                                    currency: currencyEdit,
                                                  );
                                                  controller.updateSalaryRange(
                                                      range.id!, updated);
                                                  Get.back();
                                                }
                                              },
                                              child: const Text('Save'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,color: Colors.red,),
                                onPressed: () {
                                  if (range.id != null) {
                                    Get.defaultDialog(
                                      title: "Confirm Delete",
                                      middleText:
                                          "Are you sure you want to delete this salary range?",
                                      textCancel: "Cancel",
                                      textConfirm: "Delete",
                                      confirmTextColor: Colors.white,
                                      onConfirm: () {
                                        controller.deleteSalaryRange(range.id!);
                                        Get.back();
                                      },
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Add Salary Range Inputs
            CommonTextField(
              controller: controller.minSalaryController,
              keyboardType: TextInputType.number,
              label: 'Min Salary',
            ),
            const SizedBox(height: 10),
            CommonTextField(
              controller: controller.maxSalaryController,
              keyboardType: TextInputType.number,
              label: 'Max Salary',
            ),
            const SizedBox(height: 10),
            Obx(() => DropdownButton<String>(
                  value: controller.selectedCurrency.value,
                  onChanged: (value) {
                    if (value != null)
                      controller.selectedCurrency.value = value;
                  },
                  items: ['INR', 'USD'].map((cur) {
                    return DropdownMenuItem(
                      value: cur,
                      child: Text(cur),
                    );
                  }).toList(),
                )),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.addSalaryRange,
              child: const Text('Add Salary Range'),
            ),
          ],
        ),
      ),
    );
  }
}
