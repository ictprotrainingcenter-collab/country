import 'package:country/app/data/model/country_model.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class CountryController extends GetxController {
  RxList<CountryModel> contries = RxList([]);
  RxBool isLoading = RxBool(true);
  late Dio _dio;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _dio = Dio(
      BaseOptions(baseUrl: "https://api.restcountries.com/countries/v5"),
    );
    getAllCountries();
  }

  Future<void> getAllCountries() async {
    try {
      final response = await _dio.get(
        "?limit=100&pretty=1",
        options: Options(
          headers: {
            "Authorization": "Bearer rc_live_78a31861ebad42a8919eaca269760800",
          },
        ),
      );
      if (response.statusCode == 200) {
        isLoading.value = false;
        final List<dynamic> data = response.data["data"]["objects"];
        contries.value = data
            .map<CountryModel>((e) => CountryModel.fromJson(e))
            .toList();
      }
    } on DioException catch (e) {
      print("Error dio exception $e.");
    } catch (e) {
      print("Error exception $e");
    }
  }
}
