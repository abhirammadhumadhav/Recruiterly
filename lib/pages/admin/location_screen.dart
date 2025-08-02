import 'package:cades_flutter_template/common/widgets/common_text_field.dart';
import 'package:cades_flutter_template/controller/admin/location_controlller.dart';
import 'package:cades_flutter_template/model/admin/location.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocationScreen extends StatelessWidget {
  LocationScreen({super.key});

  final LocationController locationController = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Locations'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // List of Locations
            Expanded(
              child: StreamBuilder<List<Location>>(
                stream: locationController.locationStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  final locations = snapshot.data;

                  return ListView.builder(
                    itemCount: locations!.length,
                    itemBuilder: (context, index) {
                      final location = locations[index];
                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Country: ${location.country ?? ''}"),
                              Text("City: ${location.city ?? ''}"),
                              Text("State: ${location.state ?? ''}"),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  // Pre-fill controllers with existing data
                                  final countryCtrl = TextEditingController(
                                      text: location.country);
                                  final cityCtrl = TextEditingController(
                                      text: location.city);
                                  final stateCtrl = TextEditingController(
                                      text: location.state);

                                  showDialog(
                                    context: context,
                                    builder: (_) {
                                      return AlertDialog(
                                        title: const Text('Edit Location'),
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            CommonTextField(
                                              controller: countryCtrl,
                                              label: 'Country',
                                            ),
                                            const SizedBox(height: 10),
                                            CommonTextField(
                                              controller: cityCtrl,
                                              label: 'City',
                                            ),
                                            const SizedBox(height: 10),
                                            CommonTextField(
                                              controller: stateCtrl,
                                              label: 'State',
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
                                              if (location.id != null) {
                                                final updated = Location(
                                                  id: location.id,
                                                  country:
                                                      countryCtrl.text.trim(),
                                                  city: cityCtrl.text.trim(),
                                                  state: stateCtrl.text.trim(),
                                                );
                                                locationController
                                                    .updateLocation(
                                                        location.id!, updated);
                                                Get.back();
                                              }
                                            },
                                            child: const Text('Save'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,color: Colors.red,),
                                onPressed: () {
                                  if (location.id != null) {
                                    Get.defaultDialog(
                                      title: "Confirm Delete",
                                      middleText:
                                          "Are you sure you want to delete this location?",
                                      textCancel: "Cancel",
                                      textConfirm: "Delete",
                                      confirmTextColor: Colors.white,
                                      onConfirm: () {
                                        locationController
                                            .deleteLocation(location.id!);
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

            // Input fields to add new location
            CommonTextField(
              controller: locationController.countryController,
              label: 'Country',
            ),
            const SizedBox(height: 10),
            CommonTextField(
              controller: locationController.cityController,
              label: 'City',
            ),
            const SizedBox(height: 10),
            CommonTextField(
              controller: locationController.stateController,
              label: 'State',
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: locationController.addLocation,
              child: const Text('Add Location'),
            ),
          ],
        ),
      ),
    );
  }
}
