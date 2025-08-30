// // import 'package:evently_c15_mon/features/main_layout/manager/app_manager.dart';
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// //
// // class Maps extends StatefulWidget {
// //   const Maps({super.key});
// //
// //   @override
// //   State<Maps> createState() => _MapsState();
// // }
// //
// // class _MapsState extends State<Maps> {
// //   late AppProvider appProvider;
// //
// //   @override
// //   void initState() {
// //     AppProvider appProvider = Provider.of<AppProvider>(context, listen: false);
// //
// //     appProvider.getLocation();
// //
// //     super.initState();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Consumer<AppProvider>(
// //       builder: (context , provider, ),
// //       child: Scaffold(
// //           body: Column(
// //               children: [
// //                 Text(appProvider.locationMassge)
// //               ]
// //           )
// //       ),
// //     );
// //   }
// // }
//
//
// import 'package:evently_c15_mon/features/main_layout/manager/app_manager.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// class Maps extends StatefulWidget {
//   const Maps({super.key});
//
//   @override
//   State<Maps> createState() => _MapsState();
// }
//
// class _MapsState extends State<Maps> {
//   late AppProvider appProvider;
//
//   @override
//   void initState() {
//     super.initState();
//     // يجب استخدام Future.microtask أو WidgetsBinding لمنع استخدام context في initState بشكل مباشر
//     Future.microtask(() {
//       appProvider = Provider.of<AppProvider>(context, listen: false);
//       appProvider.getLocation();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AppProvider>(
//       builder: (context, provider, child) {
//         return Scaffold(
//           body: Column(
//             children: [
//               Text(provider.locationMassge),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }



import 'package:evently_c15_mon/features/main_layout/manager/app_manager.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class Maps extends StatefulWidget {
  const Maps({super.key});

  @override
  State<Maps> createState() => _MapsState();
}

class _MapsState extends State<Maps> {
  late GoogleMapController _mapController;
  LatLng? _currentLatLng;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final appProvider = Provider.of<AppProvider>(context, listen: false);
      await appProvider.getLocation();
      var locationData = await appProvider.location.getLocation();
      setState(() {
        _currentLatLng = LatLng(locationData.latitude!, locationData.longitude!);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(title: const Text("Google Maps")),
          body: _currentLatLng == null
              ? const Center(child: CircularProgressIndicator())
              : GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _currentLatLng!,
              zoom: 15,
            ),
            myLocationEnabled: true,
            onMapCreated: (controller) {
              _mapController = controller;
            },
            markers: {
              Marker(
                markerId: const MarkerId('currentLocation'),
                position: _currentLatLng!,
                infoWindow: const InfoWindow(title: 'Your Location'),
              )
            },
          ),
        );
      },
    );
  }
}
