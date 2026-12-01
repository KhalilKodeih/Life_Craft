import 'dart:io';
import 'dart:math';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import '../core/exceptions/document_exception.dart';

class StoredDocumentFile {
  final String filePath;
  final String fileName;
  final String fileType;
  final int fileSize;

  const StoredDocumentFile({
    required this.filePath,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
  });
}

class DocumentStorageService {
  static const String _directoryName = 'lifecraft_documents';
  static const int maxFileSize = 25 * 1024 * 1024;
  static const List<String> allowedExtensions = ['pdf', 'jpg', 'jpeg', 'png'];

  final ImagePicker _imagePicker = ImagePicker();

  Future<T> _guard<T>(
    DocumentErrorCode code,
    Future<T> Function() operation,
  ) async {
    try {
      return await operation();
    } on DocumentException {
      rethrow;
    } catch (error, stackTrace) {
      throw DocumentException(code, cause: error, stackTrace: stackTrace);
    }
  }

  Future<Directory> _getStorageDirectory() =>
      _guard(DocumentErrorCode.storageAccessFailed, () async {
        final appDirectory = await getApplicationDocumentsDirectory();
        final directory = Directory(
          '${appDirectory.path}${Platform.pathSeparator}$_directoryName',
        );
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }
        return directory;
      });

  Future<StoredDocumentFile?> pickDocument() async {
    final result = await _guard(
      DocumentErrorCode.filePickFailed,
      () => FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
      ),
    );
    if (result.isEmpty) return null;
    final selectedFile = result.first;
    if (selectedFile.path == null) {
      throw const DocumentException(DocumentErrorCode.fileAccessFailed);
    }
    return _storeFile(
      source: File(selectedFile.path!),
      originalName: selectedFile.name,
    );
  }

  Future<StoredDocumentFile?> captureDocument() async {
    final image = await _guard(
      DocumentErrorCode.cameraFailed,
      () =>
          _imagePicker.pickImage(source: ImageSource.camera, imageQuality: 90),
    );
    if (image == null) return null;
    return _storeFile(source: File(image.path), originalName: image.name);
  }

  String _getExtension(String fileName) {
    final index = fileName.lastIndexOf('.');
    if (index == -1 || index == fileName.length - 1) {
      throw const DocumentException(DocumentErrorCode.unsupportedFileType);
    }
    return fileName.substring(index + 1).toLowerCase();
  }

  Future<int> _validateFile(File file, String extension) =>
      _guard(DocumentErrorCode.fileAccessFailed, () async {
        if (!allowedExtensions.contains(extension)) {
          throw const DocumentException(DocumentErrorCode.unsupportedFileType);
        }
        if (!await file.exists()) {
          throw const DocumentException(DocumentErrorCode.fileNotFound);
        }
        final size = await file.length();
        if (size <= 0) {
          throw const DocumentException(DocumentErrorCode.emptyFile);
        }
        if (size > maxFileSize) {
          throw const DocumentException(DocumentErrorCode.fileTooLarge);
        }
        return size;
      });

  String _generateFileName(String extension) {
    final random = Random.secure();
    final identifier = List.generate(
      16,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    return '$identifier.$extension';
  }

  Future<StoredDocumentFile> _storeFile({
    required File source,
    required String originalName,
  }) => _guard(DocumentErrorCode.fileCopyFailed, () async {
    final extension = _getExtension(originalName);
    final fileSize = await _validateFile(source, extension);
    final directory = await _getStorageDirectory();
    late String storedName;
    late File destination;
    do {
      storedName = _generateFileName(extension);
      destination = File(
        '${directory.path}${Platform.pathSeparator}$storedName',
      );
    } while (await destination.exists());

    try {
      await source.copy(destination.path);
      final savedSize = await destination.length();
      if (savedSize != fileSize) {
        throw const DocumentException(
          DocumentErrorCode.fileCopyFailed,
          technicalMessage: 'Document copy is incomplete.',
        );
      }
      return StoredDocumentFile(
        filePath: storedName,
        fileName: originalName,
        fileType: extension,
        fileSize: savedSize,
      );
    } catch (error, stackTrace) {
      try {
        if (await destination.exists()) {
          await destination.delete();
        }
      } catch (cleanupError, cleanupStackTrace) {
        throw DocumentException(
          DocumentErrorCode.fileCleanupFailed,
          cause: error,
          stackTrace: stackTrace,
          cleanupCause: cleanupError,
          cleanupStackTrace: cleanupStackTrace,
        );
      }
      rethrow;
    }
  });

  Future<File> _resolveFile(String filePath) async {
    final validName = RegExp(r'^[a-f0-9]{32}\.(pdf|jpg|jpeg|png)$');
    if (!validName.hasMatch(filePath)) {
      throw const DocumentException(DocumentErrorCode.invalidFileReference);
    }
    final directory = await _getStorageDirectory();
    return File('${directory.path}${Platform.pathSeparator}$filePath');
  }

  Future<bool> documentExists(String filePath) =>
      _guard(DocumentErrorCode.fileAccessFailed, () async {
        final file = await _resolveFile(filePath);
        return file.exists();
      });

  Future<void> openDocument(String filePath) =>
      _guard(DocumentErrorCode.fileOpenFailed, () async {
        final file = await _resolveFile(filePath);
        if (!await file.exists()) {
          throw const DocumentException(DocumentErrorCode.fileNotFound);
        }
        final result = await OpenFilex.open(file.path);
        if (result.type != ResultType.done) {
          throw DocumentException(
            DocumentErrorCode.fileOpenFailed,
            technicalMessage: result.message,
          );
        }
      });

  Future<void> deleteDocument(String filePath) =>
      _guard(DocumentErrorCode.fileDeleteFailed, () async {
        final file = await _resolveFile(filePath);
        if (await file.exists()) {
          await file.delete();
        }
      });

  Future<int> getTotalStorageUsage() =>
      _guard(DocumentErrorCode.storageUsageFailed, () async {
        final directory = await _getStorageDirectory();
        int totalBytes = 0;
        await for (final entity in directory.list(followLinks: false)) {
          if (entity is File) {
            totalBytes += await entity.length();
          }
        }
        return totalBytes;
      });
}
