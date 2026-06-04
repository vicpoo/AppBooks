// lib/features/books/presentation/screens/pdf_viewer_screen.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';

class PdfViewerScreen extends StatefulWidget {
  final String url;
  final String title;

  const PdfViewerScreen({
    super.key,
    required this.url,
    this.title = 'Visor PDF',
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  String? _localPath;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  int _totalPages = 0;
  int _currentPage = 0;
  double _downloadProgress = 0;
  PDFViewController? _pdfController;

  @override
  void initState() {
    super.initState();
    _downloadAndLoadPdf();
  }

  Future<void> _downloadAndLoadPdf() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMessage = '';
      _downloadProgress = 0;
    });

    try {
      final dir = await getTemporaryDirectory();
      final fileName = 'pdf_${widget.url.hashCode.abs()}.pdf';
      final filePath = '${dir.path}/$fileName';
      final file = File(filePath);

      // Borrar caché anterior para evitar archivos corruptos guardados
      if (await file.exists()) {
        await file.delete();
      }

      debugPrint('📥 Descargando PDF desde: ${widget.url}');

      final dio = Dio();

      // Primero hacemos HEAD para verificar que el servidor responde bien
      try {
        final headResponse = await dio.head(widget.url);
        final contentType = headResponse.headers.value('content-type') ?? '';
        debugPrint('📋 Content-Type: $contentType');
        debugPrint('📋 Status: ${headResponse.statusCode}');

        if (headResponse.statusCode != 200) {
          throw Exception(
            'El servidor respondió con código ${headResponse.statusCode}',
          );
        }
      } catch (headError) {
        // Si HEAD falla (algunos servidores no lo soportan), continuamos de todas formas
        debugPrint('⚠️ HEAD falló, intentando descarga directa: $headError');
      }

      // Descarga con opciones para manejar respuestas no-PDF
      final response = await dio.download(
        widget.url,
        filePath,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: true,
          validateStatus: (status) => status != null && status < 500,
        ),
        onReceiveProgress: (received, total) {
          if (total > 0 && mounted) {
            setState(() {
              _downloadProgress = received / total;
            });
          }
        },
      );

      debugPrint('📋 Response status: ${response.statusCode}');

      if (response.statusCode != 200) {
        throw Exception(
          'El servidor respondió con código ${response.statusCode}. '
              'Verifica que la URL sea correcta y accesible.',
        );
      }

      // Verificar que el archivo existe y tiene contenido
      if (!await file.exists()) {
        throw Exception('El archivo no se pudo guardar en el dispositivo.');
      }

      final fileSize = await file.length();
      debugPrint('📁 Tamaño del archivo: $fileSize bytes');

      if (fileSize == 0) {
        throw Exception('El archivo descargado está vacío.');
      }

      // Verificar que empieza con la firma de PDF (%PDF-)
      final bytes = await file.openRead(0, 5).toList();
      final header = bytes.expand((b) => b).toList();
      debugPrint('🔍 Header bytes: $header');

      if (header.length < 4 ||
          header[0] != 0x25 || // %
          header[1] != 0x50 || // P
          header[2] != 0x44 || // D
          header[3] != 0x46) { // F
        // No es un PDF — leer los primeros bytes como texto para debug
        final preview = String.fromCharCodes(header);
        debugPrint('❌ No es un PDF. Preview: $preview');
        await file.delete(); // Borrar el archivo inválido
        throw Exception(
          'El servidor no devolvió un PDF válido.\n'
              'Respuesta del servidor: "$preview..."\n'
              'URL: ${widget.url}',
        );
      }

      debugPrint('✅ PDF válido, mostrando...');

      if (mounted) {
        setState(() {
          _localPath = filePath;
          _isLoading = false;
        });
      }
    } on DioException catch (e) {
      debugPrint('❌ DioException: ${e.type} - ${e.message}');
      String msg;
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
          msg = 'Tiempo de conexión agotado. Verifica tu red.';
          break;
        case DioExceptionType.connectionError:
          msg = 'No se pudo conectar al servidor.\nURL: ${widget.url}';
          break;
        default:
          msg = 'Error de red: ${e.message}';
      }
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasError = true;
          _errorMessage = msg;
        });
      }
    } catch (e) {
      debugPrint('❌ Error: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasError = true;
          _errorMessage = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: colorScheme.surface,
        actions: [
          if (_totalPages > 0)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text(
                  '${_currentPage + 1} / $_totalPages',
                  style: TextStyle(color: colorScheme.onSurface),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _downloadAndLoadPdf,
          ),
        ],
      ),
      body: _buildBody(colorScheme),
    );
  }

  Widget _buildBody(ColorScheme colorScheme) {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                value: _downloadProgress > 0 ? _downloadProgress : null,
                color: colorScheme.primary,
                strokeWidth: 4,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _downloadProgress > 0
                  ? 'Descargando... ${(_downloadProgress * 100).toInt()}%'
                  : 'Conectando...',
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
            if (_downloadProgress > 0) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: LinearProgressIndicator(
                  value: _downloadProgress,
                  color: colorScheme.primary,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                ),
              ),
            ],
          ],
        ),
      );
    }

    if (_hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, size: 56, color: colorScheme.error),
              const SizedBox(height: 16),
              Text(
                'No se pudo cargar el PDF',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _errorMessage,
                  style: TextStyle(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _downloadAndLoadPdf,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    if (_localPath == null) return const SizedBox.shrink();

    return PDFView(
      filePath: _localPath!,
      enableSwipe: true,
      swipeHorizontal: false,
      autoSpacing: true,
      pageFling: true,
      pageSnap: true,
      defaultPage: _currentPage,
      fitPolicy: FitPolicy.BOTH,
      preventLinkNavigation: false,
      onRender: (pages) {
        if (mounted) setState(() => _totalPages = pages ?? 0);
      },
      onPageChanged: (page, total) {
        if (mounted) {
          setState(() {
            _currentPage = page ?? 0;
            _totalPages = total ?? 0;
          });
        }
      },
      onViewCreated: (controller) {
        _pdfController = controller;
      },
      onError: (error) {
        debugPrint('❌ PDFView error: $error');
        if (mounted) {
          setState(() {
            _hasError = true;
            _errorMessage = error.toString();
          });
        }
      },
      onPageError: (page, error) {
        debugPrint('❌ Error en página $page: $error');
      },
    );
  }
}