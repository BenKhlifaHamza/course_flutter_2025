import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyMaps extends StatefulWidget {
  const MyMaps({super.key});

  @override
  State<MyMaps> createState() => _MyMapsState();
}

class _MyMapsState extends State<MyMaps> {
  late LatLng _currentLatLang;
  late double _zoom;
  late Completer<GoogleMapController> _completerGMC;
  late StreamSubscription<Position> positionStream;
  late LocationSettings locationSettings;
  late CameraPosition _initialCameraPosition;

  final Set<Marker> _markers = {
    const Marker(markerId: MarkerId('1'), position: LatLng(35.733644, 10.5789)),
    const Marker(markerId: MarkerId('2'), position: LatLng(35.736, 10.5789)),
    const Marker(markerId: MarkerId('3'), position: LatLng(35.737, 10.5789)),
  };
  @override
  void initState() {
    super.initState();
    _currentLatLang = const LatLng(35.733644, 10.5789);
    _zoom = 15;
    _completerGMC = Completer<GoogleMapController>();
    _initialCameraPosition = CameraPosition(
      target: _currentLatLang,
      zoom: _zoom,
    );

    locationSettings = const LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    initialStream();
  }

  @override
  void dispose() {
    if (_completerGMC.isCompleted) {
      _completerGMC.future.then((controller) {
        controller.dispose();
      });
    }

    positionStream.cancel();

    super.dispose();
  }

  initialStream() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    } else {
      final GoogleMapController mapController = await _completerGMC.future;
      positionStream = Geolocator.getPositionStream(
        locationSettings: locationSettings,
      ).listen((Position? position) {
        if (position != null) {
          setState(() {
            _markers.add(
              Marker(
                markerId: const MarkerId("3"),
                position: LatLng(position.latitude, position.longitude),
              ),
            );
            mapController.animateCamera(
              CameraUpdate.newLatLng(
                LatLng(position.latitude, position.longitude),
              ),
            );
          });
        }
      });
    }

    return await Geolocator.getCurrentPosition();
  }

  void getGeocoding(LatLng ltlg) async {
    List<Placemark> placemarks = await placemarkFromCoordinates(
      ltlg.latitude,
      ltlg.longitude,
    );
    debugPrint("================Geocoding================");
    debugPrint("Country : ${placemarks[0].country}");
    debugPrint("PostalCode : ${placemarks[0].postalCode}");
    debugPrint("Street : ${placemarks[0].street}");
    debugPrint("================Geocoding================");
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.maxFinite,
      width: double.maxFinite,
      child: GoogleMap(
        markers: _markers,
        mapType: MapType.normal,
        initialCameraPosition: _initialCameraPosition,
        onMapCreated: (GoogleMapController googleMapController) {
          _completerGMC.complete(googleMapController);
        },
        onTap: (LatLng latLng) {
          // int markerID = latLng.latitude.toInt();
          String markerID = "2";

          setState(() {
            // _markers.add(
            //   Marker(markerId: MarkerId(markerID.toString()), position: latLng),
            // );

            _markers.add(
              Marker(markerId: MarkerId("$markerID"), position: latLng),
            );
          });

          debugPrint("========================");
          debugPrint("Latitude : ${latLng.latitude}");
          debugPrint("Longitude : ${latLng.longitude}");
          debugPrint("========================");

          getGeocoding(latLng);
        },
      ),
    );
  }
}
