part of 'notification_cubit.dart';

abstract class NotificationState extends Equatable {
  const NotificationState();
  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState {}
class NotificationPermissionDenied extends NotificationState {}
class NotificationReady extends NotificationState {
  final String? fcmToken;
  const NotificationReady({this.fcmToken});
  @override
  List<Object?> get props => [fcmToken];
}
class NotificationReceived extends NotificationState {
  final String title;
  final String body;
  final String? urlToOpen;
  const NotificationReceived({required this.title, required this.body, this.urlToOpen});
  @override
  List<Object?> get props => [title, body, urlToOpen];
}

abstract class WebViewState extends Equatable {
  const WebViewState();
  @override
  List<Object?> get props => [];
}
class WebViewLoading extends WebViewState {
  final int progress;
  const WebViewLoading(this.progress);
  @override
  List<Object?> get props => [progress];
}
class WebViewLoaded extends WebViewState {}
class WebViewError extends WebViewState {
  final String errorMessage;
  const WebViewError(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}