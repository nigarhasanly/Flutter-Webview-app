import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'notification_cubit.dart'; 

class WebViewCubit extends Cubit<WebViewState> {
  late final WebViewController controller;

  WebViewCubit({required String initialUrl}) : super(const WebViewLoading(0)) {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) => emit(WebViewLoading(progress)),
          onPageStarted: (url) => emit(const WebViewLoading(0)),
          onPageFinished: (url) => emit(WebViewLoaded()),
          onWebResourceError: (error) => emit(WebViewError(error.description)),
        ),
      )
      ..loadRequest(Uri.parse(initialUrl));
  }

  void reload() => controller.reload();
  Future<void> goBack() async { if (await controller.canGoBack()) await controller.goBack(); }
  Future<void> goForward() async { if (await controller.canGoForward()) await controller.goForward(); }
}