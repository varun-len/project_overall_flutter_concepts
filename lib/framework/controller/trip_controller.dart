import 'package:all_concepts_practice/framework/repository/Trip/contract/tripContract.dart';
import 'package:all_concepts_practice/framework/repository/Trip/model/tripModel.dart';
import 'package:all_concepts_practice/framework/util/session.dart';
import 'package:all_concepts_practice/framework/util/ui_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:get_it/get_it.dart';

final tripControllerProvider = ChangeNotifierProvider<TripController>((ref) {
  return TripController(GetIt.I<TripContract>());
});

class TripController extends ChangeNotifier {
  final TripContract _tripContract;

  TripController(this._tripContract) {
    getTrips();
  }

  UIState<List<TripData>> _tripState = UIState(isLoading: true);
  UIState<List<TripData>> get tripState => _tripState;

  Future<void> getTrips() async {
    try {
      _tripState = UIState(isLoading: true);
      notifyListeners();

      final response = await _tripContract.getTripList(Session.userAccessToken, 1);
      
      if (response.data.isEmpty) {
         _tripState = UIState(isLoading: false, success: []);
      } else {
        _tripState = UIState(isLoading: false, success: response.data);
      }
      notifyListeners();
    } catch (e) {
      _tripState = UIState(isLoading: false, request: e.toString());
      notifyListeners();
    }
  }

  Future<void> onRefresh() async {
    await getTrips();
  }
}
