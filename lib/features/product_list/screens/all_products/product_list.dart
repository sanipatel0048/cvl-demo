import 'package:cvl/common/widgets/layouts/templates/site_template.dart';
import 'package:cvl/features/product_list/screens/all_products/responsive_screens/product_list_desktop.dart';
import 'package:cvl/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteTemplate(
      title: Texts.productList,
      desktop: ProductListDesktop(),
    );
  }
}
