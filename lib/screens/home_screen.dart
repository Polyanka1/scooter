// // // import 'package:flutter/material.dart';
// // //
// // // class HomeScreen extends StatelessWidget {
// // //   const HomeScreen({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: const Text('Главная'),
// // //         automaticallyImplyLeading: false,
// // //       ),
// // //       body: const Center(
// // //         child: Text(
// // //           'Это главная страница!',
// // //           style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:yandex_mapkit/yandex_mapkit.dart';
// // import 'package:geolocator/geolocator.dart';
// //
// // class HomeScreen extends StatefulWidget {
// //   const HomeScreen({super.key});
// //
// //   @override
// //   State<HomeScreen> createState() => _HomeScreenState();
// // }
// //
// // class _HomeScreenState extends State<HomeScreen> {
// //   late YandexMapController _mapController;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _determinePosition();
// //   }
// //
// //   Future<void> _determinePosition() async {
// //     bool serviceEnabled;
// //     LocationPermission permission;
// //
// //     // Проверяем, включена ли геолокация
// //     serviceEnabled = await Geolocator.isLocationServiceEnabled();
// //     if (!serviceEnabled) {
// //       return Future.error('Службы геолокации отключены.');
// //     }
// //
// //     permission = await Geolocator.checkPermission();
// //     if (permission == LocationPermission.denied) {
// //       permission = await Geolocator.requestPermission();
// //       if (permission == LocationPermission.denied) {
// //         return Future.error('Геолокация запрещена пользователем.');
// //       }
// //     }
// //
// //     if (permission == LocationPermission.deniedForever) {
// //       return Future.error(
// //           'Геолокация навсегда запрещена пользователем, нельзя запросить.');
// //     }
// //
// //     // Получаем текущее положение
// //     final position = await Geolocator.getCurrentPosition();
// //
// //     // Перемещаем камеру к пользователю
// //     _mapController.moveCamera(
// //       CameraUpdate.newCameraPosition(
// //         CameraPosition(
// //           target: Point(
// //             latitude: position.latitude,
// //             longitude: position.longitude,
// //           ),
// //           zoom: 16,
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Главная'),
// //         automaticallyImplyLeading: false,
// //       ),
// //       body: YandexMap(
// //         onMapCreated: (controller) async {
// //           _mapController = controller;
// //         },
// //         nightModeEnabled: false,
// //         mapObjects: const [],
// //         rotateGesturesEnabled: true,
// //         scrollGesturesEnabled: true,
// //         zoomGesturesEnabled: true,
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:yandex_mapkit/yandex_mapkit.dart';
// import 'package:geolocator/geolocator.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   late YandexMapController _controller;
//   Point? _userLocation;
//
//   @override
//   void initState() {
//     super.initState();
//     _determinePosition();
//   }
//
//   Future<void> _determinePosition() async {
//     // Проверка разрешений
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) return;
//     }
//     if (permission == LocationPermission.deniedForever) return;
//
//     // Получаем текущее местоположение
//     final position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );
//
//     setState(() {
//       _userLocation = Point(
//         latitude: position.latitude,
//         longitude: position.longitude,
//       );
//     });
//
//     // Центрируем карту
//     _controller.moveCamera(
//       CameraUpdate.newCameraPosition(
//         CameraPosition(target: _userLocation!, zoom: 15),
//       ),
//       animation: const MapAnimation(type: MapAnimationType.smooth, duration: 1),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Главная'),
//         automaticallyImplyLeading: false,
//       ),
//       body: Stack(
//         children: [
//           YandexMap(
//             onMapCreated: (controller) => _controller = controller,
//             mapObjects: _userLocation != null
//                 ? [
//               PlacemarkMapObject(
//                 mapId: const MapObjectId('user_location'),
//                 point: _userLocation!,
//               ),
//             ]
//                 : [],
//           ),
//           if (_userLocation == null)
//             const Center(child: CircularProgressIndicator()),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';
import 'package:geolocator/geolocator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  YandexMapController? _controller;
  Point? _userLocation;

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print("LocPermission denied");
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      print("LocPermission denied forever");
      return;
    }

    print("LocPermission granted");

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _userLocation = Point(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    });

    // Ждём, пока контроллер карты будет инициализирован
    if (_controller != null && _userLocation != null) {
      print("Controller initialization");
      _controller!.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: _userLocation!, zoom: 15),
        ),
        animation: const MapAnimation(type: MapAnimationType.smooth, duration: 1),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главная'),
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        children: [
          YandexMap(
            onMapCreated: (controller) {
              print("YMAP container initialization");
              _controller = controller;
              // Если местоположение уже есть, центрируем карту
              if (_userLocation != null) {
                _controller!.moveCamera(
                  CameraUpdate.newCameraPosition(
                    CameraPosition(target: _userLocation!, zoom: 15),
                  ),
                  animation: const MapAnimation(type: MapAnimationType.smooth, duration: 1),
                );
              }
            },
            mapObjects: _userLocation != null
                ? [
              PlacemarkMapObject(
                mapId: const MapObjectId('user_location'),
                point: _userLocation!,
              ),
            ]
                : [],
          ),
          if (_userLocation == null)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}

