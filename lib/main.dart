import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const platform = MethodChannel('motion_cues_channel');

Future<void> ensureOverlayPermission() async {
  final granted =
      await platform.invokeMethod<bool>('checkOverlayPermission');

  if (granted != true) {
    await platform.invokeMethod('requestOverlayPermission');
  }
}

Future<void> startMotionService() async {
  await platform.invokeMethod('startService');
}

Future<void> stopMotionService() async {
  await platform.invokeMethod('stopService');
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Motion Cues',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Motion Cues'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void startMotionCues() async {
    try {
      await ensureOverlayPermission();
      await startMotionService();
    } on PlatformException catch (e) {
      print("Failed to start motion cues: '${e.message}'.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: startMotionCues,
              child: const Text('Start Motion Cues'),
            ),
          ],
        ),
      ),
    );
  }
}
