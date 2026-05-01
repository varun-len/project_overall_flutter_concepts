import 'package:all_concepts_practice/framework/provider/network/dio/dio_client.dart';
import 'package:injectable/injectable.dart';
import '../contract/tripContract.dart';
import '../model/tripModel.dart';

@LazySingleton(as: TripContract)
class TripRepository implements TripContract {
  final DioClient _dioClient;

  TripRepository(this._dioClient);

  @override
  Future<TripResponse> getTripList(String token, int pageNumber) async {
    // Ensuring the exact URL and POST method as requested.
    // Some APIs require a JSON body even if empty for POST list requests.
    final response = await _dioClient.post(
      'field-go/agent/trip/list',
      data: {}, // Sending empty body for the POST request
      queryParams: {
        'pageNumber': pageNumber,
        'pageSize': 15,
      },
    );

    if (response.isSuccess && response.data != null) {
      return TripResponse.fromJson(response.data);
    } else {
      throw Exception(response.error ?? 'Failed to fetch trips or empty response_handlers');
    }
  }
}
