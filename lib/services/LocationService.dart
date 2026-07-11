import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      throw Exception('Location services are disabled.');
    }

    // Check permission status
    permission = await Geolocator.checkPermission();
    switch (permission) {
      case LocationPermission.denied:
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception(
            'Location permissions are denied. Please enable them in app settings.',
          );
        }
        break;
      case LocationPermission.deniedForever:
        throw Exception(
          'Location permissions are permanently denied. App cannot access location.',
        );
      case LocationPermission.unableToDetermine:
        throw Exception('Unable to determine.');
      case LocationPermission.always:
      case LocationPermission.whileInUse:
        break;
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device which gives Coordinates.
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    return position;

    // when returning the city name it does sth wrong with the url
    // // Get info from the Coordinated using geocoding
    // List<Placemark> placemarks =
    //      await placemarkFromCoordinates(position.latitude, position.longitude);

    // // Get the city name and if it is null return empty string
    // String cityName = placemarks[0].locality ?? "";
    // return cityName;
  }
}
