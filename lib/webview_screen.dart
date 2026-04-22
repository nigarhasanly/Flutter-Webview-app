import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'webview_cubit.dart';
import 'notification_cubit.dart';

class WebViewScreen extends StatelessWidget {
  const WebViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final webCubit = context.read<WebViewCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter WebView"),
        actions: [
          IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => webCubit.goBack()),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => webCubit.reload()),
        ],
      ),
      body: BlocListener<NotificationCubit, NotificationState>(
        listener: (context, state) {
          if (state is NotificationReceived && state.urlToOpen != null) {
            webCubit.controller.loadRequest(Uri.parse(state.urlToOpen!));
          }
        },
        child: BlocBuilder<WebViewCubit, WebViewState>(
          builder: (context, state) {
            return Stack(
              children: [
                WebViewWidget(controller: webCubit.controller),
                if (state is WebViewLoading && state.progress < 100)
                  LinearProgressIndicator(value: state.progress / 100.0),
                if (state is WebViewError)
                  Center(child: Text("Xəta: ${state.errorMessage}")),
              ],
            );
          },
        ),
      ),
    );
  }
}