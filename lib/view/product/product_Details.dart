import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:visko/controller/product_controller.dart';
import 'package:visko/model/product_model.dart';

class ProductDetails extends StatefulWidget {
  final Productmodel productmodel;

  const ProductDetails({super.key, required this.productmodel});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              onPressed: () {
                SharePlus.instance.share(
                  ShareParams(
                    text:
                        "https://fakestoreapi.com/products/${widget.productmodel.id}",
                  ),
                );
              },
              icon: Icon(Icons.share),
            ),
          ],
        ),
        body: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.network(
                  widget.productmodel.image ?? "",
                  height: 250,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.productmodel.title ?? "",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              "\$ ${widget.productmodel.price ?? ""}",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              " ${widget.productmodel.category ?? ""}",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
            ),
            const SizedBox(height: 10),
            Text(
              widget.productmodel.description ?? "",
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
            ),
            const SizedBox(height: 10),
            widget.productmodel.qty == 0
                ? InkWell(
                    onTap: () {
                      controller.updateCartAdd(widget.productmodel);
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey,
                            blurStyle: BlurStyle.outer,
                            blurRadius: 1,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(child: Text("Add To Cart")),
                    ),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            controller.updateCartAdd(widget.productmodel);
                          },
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey,
                                  blurStyle: BlurStyle.outer,
                                  blurRadius: 1,
                                ),
                              ],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(child: Text("+")),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 1,
                              ),
                            ],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text("${widget.productmodel.qty ?? 0}"),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            controller.updateCartRemove(widget.productmodel);
                          },
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey,
                                  blurStyle: BlurStyle.outer,
                                  blurRadius: 1,
                                ),
                              ],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(child: Text("-")),
                          ),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
