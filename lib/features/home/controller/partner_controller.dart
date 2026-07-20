import 'package:fahader1/features/home/controller/home_controller.dart';
import 'package:fahader1/features/home/data/model/snippet_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_workers/rx_workers.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../data/model/partners_model.dart';
import '../data/repository/partner_repo.dart';

class PartnerController extends GetxController {
  final DioClient dioClient;
  final PartnersRepo partnerRepo;

  PartnerController({
    required this.dioClient,
    required this.partnerRepo,
  });

  var partnerId = "".obs;
  var imageLink = "".obs;
  var partnerName = "".obs;
  var isPartnerLoading = false.obs;
  var isSnippetLoading = false.obs;
  var partnerModel = Rxn<PartnerModel>();
  var snippetModel = Rxn<SnippetModel>();
  var  searchController = TextEditingController().obs;


  @override
  void onInit() {
    final HomeController homeController = Get.find<HomeController>();
    ever<String>(partnerId, (id) {
      if (id.isNotEmpty) {
        getPartnerData(id,homeController.userId.value.toString());
      }
    });
    super.onInit();
  }

  Future<void> getPartnerData(String id,String userId) async {
    isPartnerLoading.value = true;
    try {
      ApiResponse apiResponse = await partnerRepo.getPartnerData(id,userId);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        partnerModel.value =
            PartnerModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', "Failed to load partner's data");
      debugPrint("Error: $e");
    } finally {
      isPartnerLoading.value = false;
    }
  }

  Future<void> getExploreBySnippetData(
      String id,
      String key,
      String catId,
      String cityId,
      String priceMin,
      String priceMax,
      String gender,
      String instructorGender,
      String ageMin,
      String ageMax,
      String acceptsSpecialNeeds,
      String subscriptionType,
      String userId
      ) async {
    isSnippetLoading.value = true;
    try {
      ApiResponse apiResponse = await partnerRepo.getSnippetData(
          id,
          key,
        catId,
        cityId,
        priceMin,
        priceMax,
        gender,
        instructorGender,
        ageMin,
        ageMax,
        acceptsSpecialNeeds,
        subscriptionType,
        userId
      );

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        snippetModel.value = SnippetModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', "Failed to load snippet data");
      debugPrint("Error: $e");
    } finally {
      isSnippetLoading.value = false;
    }
  }

}
