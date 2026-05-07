import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:image_picker/image_picker.dart';
import '../services/ocr_service.dart';
import '../services/file_service.dart';
import '../utils/style.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final OcrService _ocrService = OcrService();
  final FileService _fileService = FileService();
  
  String _extractedText = "찍은 사진에서 텍스트가 추출되면\n여기에 표시됩니다.";
  File? _savedFile;
  bool _isLoading = false;

  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _initAd();
  }

  void _initAd() {
    _bannerAd = BannerAd(
      adUnitId: Platform.isAndroid 
          ? 'ca-app-pub-3940256099942544/6300978111' // Android Test Banner ID
          : 'ca-app-pub-3940256099942544/2934735716', // iOS Test Banner ID
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          setState(() {
            _isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('Ad failed to load: $error');
        },
      ),
    )..load();
  }

  Future<void> _processImage(ImageSource source) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final text = await _ocrService.pickAndRecognizeText(source);
      
      if (text != null && text.trim().isNotEmpty) {
        setState(() {
          _extractedText = text;
        });

        // 1. Copy to clipboard
        await Clipboard.setData(ClipboardData(text: text));
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('텍스트가 클립보드에 복사되었습니다'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }

        // 2. Save to file
        _savedFile = await _fileService.saveTextToFile(text);
      } else if (text != null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('텍스트를 찾을 수 없습니다.'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('오류가 발생했습니다: $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _shareText() async {
    if (_savedFile != null) {
      await _fileService.shareFile(_savedFile!);
    } else if (_extractedText.isNotEmpty && _extractedText != "찍은 사진에서 텍스트가 추출되면\n여기에 표시됩니다.") {
      final file = await _fileService.saveTextToFile(_extractedText);
      await _fileService.shareFile(file);
    }
  }

  @override
  void dispose() {
    _ocrService.dispose();
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('QuickOCR'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareText,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  width: double.infinity,
                  decoration: QuickOCRStyle.previewDecoration,
                  padding: const EdgeInsets.all(24.0),
                  child: _isLoading 
                    ? const Center(child: CircularProgressIndicator(color: Colors.black))
                    : SingleChildScrollView(
                        child: Text(
                          _extractedText,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 1.5,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  ElevatedButton.icon(
                    style: QuickOCRStyle.cameraButtonStyle,
                    onPressed: _isLoading ? null : () => _processImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt, size: 28),
                    label: const Text('사진 찍기', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    style: QuickOCRStyle.secondaryButtonStyle,
                    onPressed: _isLoading ? null : () => _processImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library, size: 28),
                    label: const Text('갤러리에서 선택', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (_isAdLoaded && _bannerAd != null)
              SizedBox(
                width: _bannerAd!.size.width.toDouble(),
                height: _bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: _bannerAd!),
              )
            else
              const SizedBox(height: 50), // Fallback height for ad
          ],
        ),
      ),
    );
  }
}
