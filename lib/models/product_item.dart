import 'package:eazydoctor/models/order_status.dart';

class ProductItem {
  int id;
  String image;
  String title;
  double displayAmount;
  double cutAmount;
  double rating;
  int count;
  OrderStatus orderStatus;

  ProductItem(
    this.id,
    this.image,
    this.title,
    this.displayAmount,
    this.cutAmount,
    this.rating, {
    this.count = 1,
    this.orderStatus = OrderStatus.placed,
  });
}
