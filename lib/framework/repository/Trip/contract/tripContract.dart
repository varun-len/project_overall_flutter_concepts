import '../model/tripModel.dart';

abstract class TripContract {
  Future<TripResponse> getTripList(String token, int pageNumber);
}
