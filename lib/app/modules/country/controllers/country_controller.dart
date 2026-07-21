import 'package:country/app/data/model/country_model.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class CountryController extends GetxController {
  RxList<CountryModel> contries = RxList([]);
  RxBool isLoading = RxBool(true);
  late Dio _dio;
  RxInt limit = RxInt(20);
  RxInt offset = RxInt(0);
  RxBool hasMore = RxBool(true);
  RxBool isLoadingMore = RxBool(false);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _dio = Dio(
      BaseOptions(baseUrl: "https://api.restcountries.com/countries/v5"),
    );
    refreshUI();
  }

  Future<void> refreshUI({bool isRefresh = false}) async {
    if(isRefresh){
      offset.value = 0;
      hasMore.value = true;
      contries.clear();
    }
    isLoading.value = true;
    await getAllCountries();
    isLoading.value = false;
  }

  Future<void> loadingMore() async {
    if(isLoadingMore.value || !hasMore.value) return;
    isLoadingMore.value = true;
    await getAllCountries();
    isLoadingMore.value = false;
  }

  Future<void> getAllCountries() async {
    try {
      final response = await _dio.get(
        "?pretty=1",
        options: Options(
          headers: {
            "Authorization": "Bearer rc_live_78a31861ebad42a8919eaca269760800",
          },
        ),
        queryParameters: {
          "limit" : limit.value,
          "offset" : offset.value
        }
      );
      if (response.statusCode == 200) {
        isLoading.value = false;
        final List<dynamic> data = response.data["data"]["objects"];
        final meta = response.data["data"]["meta"];
        final newData = data
            .map<CountryModel>((e) => CountryModel.fromJson(e))
            .toList();

        contries.addAll(newData);
        offset.value = offset.value + limit.value;
        hasMore.value = meta["more"];
      }
    } on DioException catch (e) {
      print("Error dio exception $e.");
    } catch (e) {
      print("Error exception $e");
    }
  }
}
