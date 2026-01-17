import 'package:flutter/material.dart';
import 'package:mirror/screens/camera.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setCamaras();
  runApp(const Application());
}

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CameraScreen(),
    );
  }
}
