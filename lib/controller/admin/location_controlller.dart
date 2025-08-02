import 'package:cades_flutter_template/model/admin/location.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final TextEditingController countryController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();

RxList<Location> locations = <Location>[].obs;
var selectedCity = ''.obs;
var selectedState = ''.obs;
var selectedCountry = ''.obs;

void setSelectedCity(String value) => selectedCity.value = value;
void setSelectedState(String value) => selectedState.value = value;
void setSelectedCountry(String value) => selectedCountry.value = value;


Stream<List<Location>> JobPostCountrylocationStream() {
  return firebaseFirestore
      .collection('Admin')
      .doc('location')
      .collection('location')
      .snapshots()
      .map((query) {
        final allLocations = query.docs
            .map((doc) => Location.fromMap(doc.data(), doc.id))
            .toList();

        // Use a set to track unique country names
        final seenCountries = <String>{};
        final uniqueCountryLocations = <Location>[];

        for (var loc in allLocations) {
          if (loc.country != null && seenCountries.add(loc.country!)) {
            uniqueCountryLocations.add(loc);
          }
        }

        return uniqueCountryLocations;
      });
}


Stream<List<Location>> JobPostStatelocationStream() {
  return firebaseFirestore
      .collection('Admin')
      .doc('location')
      .collection('location')
      .snapshots()
      .map((query) {
        final allLocations = query.docs
            .map((doc) => Location.fromMap(doc.data(), doc.id))
            .toList();

        // Use a set to track unique country names
        final seenStates = <String>{};
        final uniqueStateLocations = <Location>[];

        for (var loc in allLocations) {
          if (loc.state != null && seenStates.add(loc.state!)) {
            uniqueStateLocations.add(loc);
          }
        }

        return uniqueStateLocations;
      });
}
Stream<List<Location>> JobPostCitylocationStream() {
  return firebaseFirestore
      .collection('Admin')
      .doc('location')
      .collection('location')
      .snapshots()
      .map((query) {
        final allLocations = query.docs
            .map((doc) => Location.fromMap(doc.data(), doc.id))
            .toList();

        // Use a set to track unique country names
        final seenCity = <String>{};
        final uniqueCityLocations = <Location>[];

        for (var loc in allLocations) {
          if (loc.city != null && seenCity.add(loc.city!)) {
            uniqueCityLocations.add(loc);
          }
        }

        return uniqueCityLocations;
      });
}

  Stream<List<Location>> locationStream() {
    return firebaseFirestore
        .collection('Admin')
        .doc('location')
        .collection('location')
        .snapshots()
        .map((query) => query.docs
            .map((doc) => Location.fromMap(doc.data(), doc.id))
            .toList());
  }

  Future<void> addLocation() async {
    String country = countryController.text.trim();
    String city = cityController.text.trim();
    String state = stateController.text.trim();

    if (country.isEmpty || city.isEmpty || state.isEmpty) {
      Get.snackbar('Missing field', 'All fields are required',colorText: Colors.orange);
      return;
    }

    try {
      Location location = Location(
        country: country,
        city: city,
        state: state,
      );
    Map<String,dynamic> locationMap = location.toMap();
      await firebaseFirestore
          .collection('Admin')
          .doc('location')
          .collection('location')
          .add(locationMap);

      countryController.clear();
      cityController.clear();
      stateController.clear();

      Get.snackbar('Success', 'Location added successfully',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Error adding location: $e',colorText: Colors.red);
    }
  }

  Future<void> updateLocation(String id, Location updatedLocation) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('location')
          .collection('location')
          .doc(id)
          .update(updatedLocation.toMap());

      Get.snackbar('Success', 'Location updated',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to update: $e',colorText: Colors.red);
    }
  }

  Future<void> deleteLocation(String id) async {
    try {
      await firebaseFirestore
          .collection('Admin')
          .doc('location')
          .collection('location')
          .doc(id)
          .delete();

      Get.snackbar('Deleted', 'Location has been removed',colorText: Colors.green);
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete: $e',colorText: Colors.red);
    }
  }
}
