import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityCubit extends Cubit<ConnectivityResult> {
  ConnectivityCubit() : super(ConnectivityResult.none) {
    addConnectionListener();
  }

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  StreamSubscription<List<ConnectivityResult>>? get subscription => _subscription;

  void addConnectionListener() async {
    _subscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> result,
    ) {
      _setState(result);
    });
  }

  Future<bool> checkConnectivity() async {
    final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());
    bool hasConnection = _setState(connectivityResult);
    return hasConnection;
  }

  bool _setState(List<ConnectivityResult> connectivityResult) {
    bool hasConnection = true;

    if (connectivityResult.contains(ConnectivityResult.mobile)) {
      emit(ConnectivityResult.mobile);
    } else if (connectivityResult.contains(ConnectivityResult.wifi)) {
      emit(ConnectivityResult.wifi);
    } else if (connectivityResult.contains(ConnectivityResult.ethernet)) {
      emit(ConnectivityResult.ethernet);
    } else if (connectivityResult.contains(ConnectivityResult.vpn)) {
      emit(ConnectivityResult.vpn);
    } else if (connectivityResult.contains(ConnectivityResult.bluetooth)) {
      emit(ConnectivityResult.bluetooth);
    } else if (connectivityResult.contains(ConnectivityResult.other)) {
      emit(ConnectivityResult.other);
    } else if (connectivityResult.contains(ConnectivityResult.none)) {
      hasConnection = false;
      emit(ConnectivityResult.none);
    }

    return hasConnection;
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
