import 'package:flutter/material.dart';
import 'package:mehnatse_product/models/course/Course.dart';
import 'package:mehnatse_product/pages/PaymentSection.dart';
import 'package:mehnatse_product/pages/ProductSection.dart';
import 'package:mehnatse_product/pages/WebsiteFooter.dart';

class CheckoutPage extends StatelessWidget {
  final Course product;
  const CheckoutPage({super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      body: LayoutBuilder(
        builder: (context, constraints) {

          final isMobile = constraints.maxWidth < 700;

          return SingleChildScrollView(
            padding: EdgeInsets.all(isMobile ? 16 : 40),

            child: Column(
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 1050,
                    ),

                    child:
                    // isMobile
                    //     ? const MobileCheckout()
                      //  :
                    DesktopCheckout(product: product),
                  ),
                ),
                WebsiteFooter(),
              ],
            ),
          );
        },
      ),
    );
  }
}
class DesktopCheckout extends StatelessWidget {
  final Course product;

  const DesktopCheckout({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // LEFT
        Expanded(
          flex: 2,
          child: ProductItem(
            product: product,
          ),
        ),

        const SizedBox(width: 24),

        // RIGHT
        SizedBox(
          width: 320,
          child: PaymentSection(
            product: product,
          ),
        ),
      ],
    );
  }

}









