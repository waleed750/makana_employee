// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:makanah/core/blocks/generic_cubit/generic_cubit.dart';
import 'package:makanah/core/utilities/utils_functions/network_info.dart';
import 'package:path_provider/path_provider.dart';

class DownloadProgress extends Equatable {
  final String id;
  final String fileName;
  final String path;
  final int progress;
  final DownloadTaskStatus status;

  const DownloadProgress({
    this.id = '',
    this.progress = 0,
    this.fileName = '',
    this.path = '',
    this.status = DownloadTaskStatus.undefined,
  });

  DownloadProgress copyWith({
    String? id,
    int? progress,
    String? path,
    String? fileName,
    DownloadTaskStatus? status,
  }) {
    return DownloadProgress(
      id: id ?? this.id,
      path: path ?? this.path,
      fileName: fileName ?? this.fileName,
      progress: progress ?? this.progress,
      status: status ?? this.status,
    );
  }

  @override
  String toString() {
    return 'DownloadProgress(id: $id, progress: $progress, path: $path, fileName: $fileName, status: $status)';
  }

  @override
  List<Object> get props => [id, progress, path, fileName, status];
}

@pragma('vm:entry-point')
void downloadCallback(String id, int status, int progress) {
  final SendPort? send = IsolateNameServer.lookupPortByName('downloader_send_port');
  send?.send([id, status, progress]);
}

class FlutterDownloaderHelper {
  static final FlutterDownloaderHelper instance = FlutterDownloaderHelper._internal();
  factory FlutterDownloaderHelper() => instance;
  FlutterDownloaderHelper._internal();

  GenericBloc<DownloadProgress>? progressCubit;

  Future<void> initializeDownloader() async {
    return await FlutterDownloader.initialize(ignoreSsl: true);
  }

  void listenToDownloadProgress() {
    progressCubit = GenericBloc<DownloadProgress>(const DownloadProgress());
    final ReceivePort port = ReceivePort();
    final isSuccess = IsolateNameServer.registerPortWithName(port.sendPort, 'downloader_send_port');
    if (!isSuccess) {
      disconnetPort();
      listenToDownloadProgress();
      return;
    }

    port.listen((dynamic data) {
      DownloadTaskStatus status = DownloadTaskStatus.fromInt(data[1]);
      final downloadProgress = DownloadProgress(
        id: data[0],
        status: status,
        progress: data[2],
        path: progressCubit!.state.data.path,
        fileName: progressCubit!.state.data.fileName,
      );
      progressCubit?.onUpdateData(downloadProgress);
    });
  }

  void disconnetPort() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }

  Future<String> _getPathBasedOnPlatform() async {
    final directory = Platform.isAndroid ? Directory('/storage/emulated/0/Download/') : await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<String?> enqueueDownload(String url, {String extension = 'pdf'}) async {
    final fileName = "${url.split("/").last} - ${DateTime.now().millisecondsSinceEpoch}.$extension";
    final path = "${await _getPathBasedOnPlatform()}/$fileName";
    progressCubit?.onUpdateData(progressCubit!.state.data.copyWith(path: path, status: DownloadTaskStatus.enqueued, fileName: fileName));
    if (!await NetworkInfoImpl().isConnected) {
      progressCubit?.onUpdateData(progressCubit!.state.data.copyWith(status: DownloadTaskStatus.failed, fileName: fileName));
      await Future.delayed(const Duration(seconds: 3));
      progressCubit?.onUpdateData(progressCubit!.state.data.copyWith(status: DownloadTaskStatus.undefined, fileName: fileName));
      return null;
    }

    final taskId = await FlutterDownloader.enqueue(
      url: url,
      savedDir: await _getPathBasedOnPlatform(),
      fileName: fileName,
      saveInPublicStorage: true,
      timeout: 60000,
    );

    return taskId;
  }

  Future<void> cancelDownload(String id) async {
    return await FlutterDownloader.cancel(taskId: id);
  }

  Future<void> pauseDownload(String id) async {
    return await FlutterDownloader.pause(taskId: id);
  }

  Future<String?> resumeDownload(String id) async {
    return await FlutterDownloader.resume(taskId: id);
  }

  Future<String?> retryDownload(String id) async {
    return await FlutterDownloader.retry(taskId: id);
  }

  Future<void> deleteDownload(String id) async {
    return await FlutterDownloader.remove(taskId: id, shouldDeleteContent: true);
  }

  void dispose() {
    disconnetPort();
    progressCubit?.close();
    progressCubit = null;
  }
}
