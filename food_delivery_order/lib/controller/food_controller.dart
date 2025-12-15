import 'package:food_delivery_order/model/food_model.dart';
import 'package:food_delivery_order/view/page/detail.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:url_launcher/url_launcher.dart';

class FoodController extends GetxController {

  void openDetailsPage(FoodModel item){
    Get.to(DetailPage(item: item));
  }

  void launchWhatsApp(String food) async {
    var contact = "+6282218887613";
    var url = "whatsapp://send?phone=$contact&text=Permisi, Saya mau order $food";

    try{
      await launchUrl(Uri.parse(url));
    } on Exception {
      print('WhatsApp is not installed');
    }
  }

}

class GetxController {
}