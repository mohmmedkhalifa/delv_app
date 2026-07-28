import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../../domain/entities/location_data.dart';
import '../../domain/repositories/location_repository.dart';

class _MockLocationRepository implements LocationRepository {
  @override
  Future<LocationData> getCurrentLocation() async {
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    return LocationData(
      latitude: position.latitude,
      longitude: position.longitude,
      accuracy: position.accuracy,
      altitude: position.altitude,
      timestamp: position.timestamp ?? DateTime.now(),
    );
  }

  @override
  Future<bool> requestPermission() async {
    final permission = await Geolocator.requestPermission();
    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  @override
  Stream<LocationData> locationStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).map((position) => LocationData(
          latitude: position.latitude,
          longitude: position.longitude,
          accuracy: position.accuracy,
          altitude: position.altitude,
          timestamp: position.timestamp ?? DateTime.now(),
        ));
  }
}

class LocationState {
  final LocationData? currentLocation;
  final bool isLoading;
  final String? error;
  final bool hasPermission;

  LocationState({
    this.currentLocation,
    this.isLoading = false,
    this.error,
    this.hasPermission = false,
  });

  LocationState copyWith({
    LocationData? currentLocation,
    bool? isLoading,
    String? error,
    bool? hasPermission,
    bool clearError = false,
  }) =>
      LocationState(
        currentLocation: currentLocation ?? this.currentLocation,
        isLoading: isLoading ?? this.isLoading,
        error: clearError ? null : error ?? this.error,
        hasPermission: hasPermission ?? this.hasPermission,
      );
}

class LocationNotifier extends StateNotifier<LocationState> {
  final LocationRepository _locationRepository;
  StreamSubscription<LocationData>? _locationSubscription;

  LocationNotifier(this._locationRepository) : super(LocationState());

  Future<void> getCurrentLocation() async {
    state = state.copyWith(isLoading: true, error: null, clearError: true);
    try {
      final hasPermission = await _locationRepository.requestPermission();
      if (!hasPermission) {
        state = state.copyWith(
          isLoading: false,
          hasPermission: false,
          error: 'Location permission denied',
        );
        return;
      }
      final location = await _locationRepository.getCurrentLocation();
      state = state.copyWith(
        currentLocation: location,
        isLoading: false,
        hasPermission: true,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void startLocationUpdates() {
    _locationSubscription?.cancel();
    _locationSubscription =
        _locationRepository.locationStream().listen((location) {
      state = state.copyWith(currentLocation: location, hasPermission: true);
    }, onError: (e) {
      state = state.copyWith(error: e.toString());
    });
  }

  void stopLocationUpdates() {
    _locationSubscription?.cancel();
    _locationSubscription = null;
  }

  Future<bool> requestPermission() async {
    final granted = await _locationRepository.requestPermission();
    state = state.copyWith(hasPermission: granted);
    return granted;
  }

  void clearError() {
    state = state.copyWith(error: null, clearError: true);
  }

  @override
  void dispose() {
    _locationSubscription?.cancel();
    super.dispose();
  }
}

final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return _MockLocationRepository();
});

final locationProvider =
    StateNotifierProvider<LocationNotifier, LocationState>((ref) {
  final repo = ref.watch(locationRepositoryProvider);
  return LocationNotifier(repo);
});

final locationStreamProvider = StreamProvider<LocationData>((ref) {
  final repo = ref.watch(locationRepositoryProvider);
  return repo.locationStream();
});
