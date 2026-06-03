import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class MyGeolocator extends StatefulWidget {
  const MyGeolocator({super.key});

  @override
  State<MyGeolocator> createState() => _MyGeolocatorState();
}

class _MyGeolocatorState extends State<MyGeolocator> {
  late final LocationSettings locationSettings;
  late StreamSubscription<Position> positionStream;
  late Position position;
  late final double lat1;
  late final double lat2;
  late final double lang1;
  late final double lang2;

  void _initialValues() async {
    locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 100,
    );
    lat1 = 48.84968331721858;
    lat2 = 48.79672155927707;
    lang1 = 1544340737949907;
    lang2 = 2.2991445141456435;

    //=================Current Position
    position = await Geolocator.getCurrentPosition(
      locationSettings: locationSettings,
    );
    debugPrint("1===================$position===================");

    //=================Real Time Position
    positionStream = await Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen((Position? position) {
      debugPrint(
        position == null
            ? '2===================Unknown==================='
            : '2===================${position.latitude.toString()}, ${position.longitude.toString()}===================',
      );
    });

    //=================Calcul Distance
    double distance = Geolocator.distanceBetween(lat1, lang1, lat2, lang2);
    debugPrint("3===================$distance===================");
  }

  @override
  void initState() {
    _determinePosition();
    _initialValues();

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Text("Geolocator Location Managment In Terminal !")],
        ),
      ),
    );
  }
}

/// Determine the current position of the device.
///
/// When the location services are not enabled or permissions
/// are denied the `Future` will return an error.
Future<Position> _determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the
    // App to enable the location services.
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      return Future.error('Location permissions are denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately.
    return Future.error(
      'Location permissions are permanently denied, we cannot request permissions.',
    );
  }

  // When we reach here, permissions are granted and we can
  // continue accessing the position of the device.
  return await Geolocator.getCurrentPosition();
}
