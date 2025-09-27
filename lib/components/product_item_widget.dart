import 'package:eazydoctor/models/product_item.dart';
import 'package:eazydoctor/utils/theme_extensions.dart';
import 'package:flutter/material.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({
    super.key,
    required ProductItem product,
    this.isWishlist = false,
  }) : _product = product;

  final ProductItem _product;
  final bool isWishlist;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: context.scaffoldBackgroundColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              alignment: AlignmentDirectional.bottomStart,
              children: [
                Image.asset(_product.image),
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.symmetric(
                    vertical: 3,
                    horizontal: 6,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xff10ab2f),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star,
                        color: context.scaffoldBackgroundColor,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _product.rating.toString(),
                        style: context.titleSmall?.copyWith(
                          color: context.scaffoldBackgroundColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Text(
            _product.title,
            style: context.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                '\$ ${_product.displayAmount}',
                style: context.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '\$${_product.cutAmount}',
                  style: context.bodySmall?.copyWith(
                    color: context.hintColor,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ),
              Icon(
                Icons.favorite_outlined,
                color: context.primaryColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
