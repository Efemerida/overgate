import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';


class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  bool _isReady = false;
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    _cameras = await availableCameras();
    if (_cameras!.isEmpty) return;

    _controller = CameraController(
      _cameras!.first,
      ResolutionPreset.medium,
    );

    await _controller!.initialize();
    if (!mounted) return;
    setState(() => _isReady = true);
  }

  Future<void> _takePhoto() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    final image = await _controller!.takePicture();

    setState(() => _isSending = true);

    await _sendToServer(File(image.path));

    setState(() => _isSending = false);
  }

  Future<void> _sendToServer(File file) async {
    // final uri = Uri.parse('https://your-server.com/upload');
    // final request = http.MultipartRequest('POST', uri)
    //   ..files.add(await http.MultipartFile.fromPath('file', file.path));
    //
    // final response = await request.send();
    //
    // if (response.statusCode == 200) {
    //   debugPrint('✅ Фото успешно отправлено!');
    // } else {
    //   debugPrint('❌ Ошибка загрузки: ${response.statusCode}');
    // }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isReady) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill( // 👈 Добавляем это
            child: CameraPreview(_controller!),
          ),
          Positioned(
            bottom: 40, // можно чуть поднять кнопку
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: _isSending ? null : _takePhoto,
                style: ElevatedButton.styleFrom(
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(10),
                  backgroundColor: Colors.blue,
                ),
                child: _isSending
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Icon(Icons.camera_alt, size: 30, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
