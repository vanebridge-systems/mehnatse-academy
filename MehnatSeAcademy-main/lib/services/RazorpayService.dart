import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

class RazorpayWebService {
  static void openCheckout({
    required String key,
    required String orderId,
    required int amount,
    required String name,
    required String email,
    required String mobile,
  }) {
    final jsFunction =
    web.window.getProperty(
      'openRazorpayCheckout'.toJS,
    );

    if (jsFunction == null) {
      throw Exception(
        'Razorpay Checkout JavaScript function not found.',
      );
    }

    (jsFunction as JSFunction).callAsFunction(
      null,

      key.toJS,

      orderId.toJS,

      amount.toJS,

      name.toJS,


    );

  }
}
