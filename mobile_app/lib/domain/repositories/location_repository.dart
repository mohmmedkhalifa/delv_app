import '../entities/location_data.dart';

abstract class LocationRepository {
  Future<LocationData> getCurrentLocation();
  Future<bool> requestPermission();
  Stream<LocationData> locationStream();
}
