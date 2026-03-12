import 'package:get/get.dart';
import '../models/movie_model.dart';
import '../models/anime_model.dart';
import '../services/api_service.dart';
import '../services/gql_service.dart';

class MovieController extends GetxController {
  final ApiService _apiService = ApiService();
  final GqlService _gqlService = GqlService();

  // Estados para REST
  var restMovies = <Movie>[].obs;
  var isRestLoading = false.obs;

  // Estados para GraphQL
  var gqlAnimes = <Anime>[].obs;
  var isGqlLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchRestMovies();
    fetchGqlAnimes();
  }

  void fetchRestMovies() async {
    isRestLoading.value = true;
    try {
      restMovies.value = await _apiService.getMovies();
    } finally {
      isRestLoading.value = false;
    }
  }

  void fetchGqlAnimes() async {
    isGqlLoading.value = true;
    try {
      gqlAnimes.value = await _gqlService.getAnimes();
    } finally {
      isGqlLoading.value = false;
    }
  }
}