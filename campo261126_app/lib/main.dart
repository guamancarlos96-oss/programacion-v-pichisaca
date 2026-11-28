import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const ReporteCampo(),
    );
  }
}

class ReporteCampo extends StatefulWidget {
  const ReporteCampo({super.key});

  @override
  State<ReporteCampo> createState() => _ReporteCampoState();
}

class _ReporteCampoState extends State<ReporteCampo> {
  String _ubicacion = 'Sin ubicación';
  Uint8List? _foto;

  Future<void> _obtenerUbicacion() async {
    final servicioActivo = await Geolocator.isLocationServiceEnabled();
    if (!servicioActivo) {
      setState(() {
        _ubicacion = 'GPS apagado';
      });
      return;
    }

    LocationPermission permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
    }

    if (permiso == LocationPermission.denied ||
        permiso == LocationPermission.deniedForever) {
      setState(() {
        _ubicacion = 'Permiso denegado';
      });
      return;
    }

    final pos = await Geolocator.getCurrentPosition();
    setState(() {
      _ubicacion =
          'Lat: ${pos.latitude.toStringAsFixed(5)}\nLon: ${pos.longitude.toStringAsFixed(5)}';
    });
  }

  Future<void> _tomarFoto() async {
    final img = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 800,
    );
    if (img == null) return; // el usuario canceló
    final bytes = await img.readAsBytes();
    setState(() => _foto = bytes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reporte de campo')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, size: 64, color: Colors.green),
              const SizedBox(height: 16),
              Text(
                _ubicacion,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _obtenerUbicacion,
                icon: const Icon(Icons.my_location),
                label: const Text('Obtener ubicación'),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _tomarFoto,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Tomar foto'),
              ),
              const SizedBox(height: 16),
              if (_foto != null) Image.memory(_foto!, height: 200),
            ],
          ),
        ),
      ),
    );
  }
}