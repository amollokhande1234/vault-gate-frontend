import 'package:geocoding/geocoding.dart';

Future<String> getReadableAddress(double lat, double lng) async {
  try {
    List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);

    final place = placemarks.first;

    return "${place.name}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}";
  } catch (e) {
    return "Unknown location";
  }
}
