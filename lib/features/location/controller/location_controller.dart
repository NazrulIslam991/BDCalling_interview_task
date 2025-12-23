import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  var isLoading = false.obs;
  var location = "Fetching...".obs;

  @override
  void onInit() {
    super.onInit();
    requestLocation();
  }

  /// Request location permission and fetch address
  Future<void> requestLocation() async {
    isLoading.value = true;

    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      try {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );

        // Reverse geocoding to get address
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          location.value =
              "${place.street}, ${place.subLocality}, ${place.locality}";
        } else {
          location.value =
              "${position.latitude.toStringAsFixed(6)}, ${position.longitude.toStringAsFixed(6)}";
        }
      } catch (e) {
        location.value = "Could not fetch location";
      }
    } else {
      location.value = "Permission Denied";
    }

    isLoading.value = false;
  }

  /// Go to home pag
  void goToHome() {
    Get.offNamed('/home', arguments: location.value);
  }

  /// Retry permission request
  void retryPermission() {
    requestLocation();
  }

  /// Use default location
  void useDefaultLocation() {
    location.value = "Dhaka";
    goToHome();
  }
}
