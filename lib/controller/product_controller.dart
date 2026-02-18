import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:visko/model/product_model.dart';

class ProductController extends GetxController with GetxServiceMixin {
  List<Productmodel> productList = [];
  List<Productmodel> cartList = [];

  double total = 0;
  double totalQty = 0;

  void calculateTotal() {
    total = cartList.fold(
      0.0,
      (sum, e) => sum + (e.qty * (e.price?.toInt() ?? 0)),
    );
    totalQty = cartList.fold(0.0, (sum, e) => sum + e.qty);
    update();
  }

  Future getProduct() async {
    try {
      final data = await http.get(
        Uri.parse("https://fakestoreapi.com/products"),
      );
      if (data.statusCode == 200) {
        productList = productmodelFromJson(data.body);
      }
      update();
    } catch (e) {
      print(e);
    }
  }

  void getCartList(Productmodel product) {
    if (!cartList.contains(product)) {
      cartList.add(product);
    }
    update();
  }

  updateCartAdd(Productmodel product) {
    int index = productList.indexWhere((e) => e.id == product.id);
    if (cartList.contains(product)) {
      int indexcart = cartList.indexWhere((e) => e.id == product.id);
      cartList[indexcart].qty++;
      print(productList[index].qty);
      productList[index].qty = cartList[indexcart].qty;
      print(productList[index].qty);
    } else {
      cartList.add(product);
      productList[index].qty = 1;
    }
    calculateTotal();
    update();
  }

  updateCartRemove(Productmodel product) {
    int index = productList.indexWhere((e) => e.id == product.id);
    if (cartList.contains(product)) {
      int indexcart = cartList.indexWhere((e) => e.id == product.id);
      if (cartList[indexcart].qty >= 1) {
        cartList[indexcart].qty--;
        if (cartList[indexcart].qty == 0) {
          cartList.removeAt(indexcart);
        }
      }
      productList[index].qty = cartList[indexcart].qty;
    } else {
      productList[index].qty = 0;
    }
    calculateTotal();
    update();
  }
}
