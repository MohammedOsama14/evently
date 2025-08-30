//
// import 'package:flutter/material.dart';
// import 'package:location/location.dart';
//
// class AppProvider extends ChangeNotifier{
//
//   var location = Location();
//   String locationMassge = '';
//
//   Future<void> getLocation() async{
//
//     locationMassge ='Checked location services .....';
//     notifyListeners();
//     bool locationPermissionGrandet = await _getLocationPermission();
//     locationMassge =' location permission denied .....';
//     notifyListeners();
//     return;
//   }
//
//   Future<bool>  _getLocationPermission()async{
//
//     var permissionStatus = await location.hasPermission();
//
//     if(permissionStatus == PermissionStatus.denied) {
//       permissionStatus == await location.requestPermission();
//
//
//     }
// return permissionStatus == PermissionStatus.granted;
//
//   }
// }



import 'package:flutter/material.dart';
import 'package:location/location.dart';

class AppProvider extends ChangeNotifier {
  final Location location = Location();
  String locationMassge = '';

  Future<void> getLocation() async {
    locationMassge = 'Checking location services...';
    notifyListeners();

    bool hasPermission = await _getLocationPermission();

    if (hasPermission) {
      locationMassge = 'Location permission granted ✅';
    } else {
      locationMassge = 'Location permission denied ❌';
    }

    notifyListeners();
  }

  Future<bool> _getLocationPermission() async {
    var permissionStatus = await location.hasPermission();

    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await location.requestPermission();
    }

    return permissionStatus == PermissionStatus.granted;
  }
}
