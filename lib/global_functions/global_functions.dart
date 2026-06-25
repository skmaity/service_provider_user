import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class GlobalFunctions extends GetxController {
  RxString address = ''.obs;
  RxDouble longitude = 0.0.obs;
  RxDouble latitude = 0.0.obs;

  Future<void> requestLocation(BuildContext context) async {
    LocationPermission permission = await Geolocator.checkPermission();

    // Request permission if not already granted
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permission denied, return
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Show dialog if permission is permanently denied
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Location Required"),
          content: Text("Please enable location permissions in settings."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        ),
      );
      return;
    }

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      // Get current position
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      // Get address from coordinates
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      longitude.value = position.longitude;
      latitude.value = position.latitude;
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        address.value =
            //  ${place.administrativeArea},
            '${place.subAdministrativeArea}, ${place.locality}, ${place.postalCode}';
      }
    }
  }
}
