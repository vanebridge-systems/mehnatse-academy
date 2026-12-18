import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:mehnatse_product/models/course/Course.dart';
import 'package:mehnatse_product/network/ApiConfig.dart';
import 'package:mehnatse_product/pages/course/CourseDetailsPage.dart';
import 'package:mehnatse_product/services/RazorpayService.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web/web.dart' as web;


class PaymentSection extends StatefulWidget {
  final Course product;

  const PaymentSection({
    super.key,
    required this.product,
  });

  @override
  State<PaymentSection> createState() => _PaymentSectionState();
}


class _PaymentSectionState extends State<PaymentSection> {
  bool acceptedTerms = false;
  bool loading = false;

  // GLOBAL / CLASS LEVEL
  String? orderId;




  late final JSFunction _successListener;
  late final JSFunction _failedListener;
  @override
  void initState() {
    super.initState();

    // SUCCESS LISTENER
    _successListener = ((web.Event event) {

      final customEvent =
      event as web.CustomEvent;

      final detail =
          customEvent.detail;

      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */

      // Yahan API call karenge
      _handlePaymentSuccess(detail);

    }).toJS;

    web.window.addEventListener(
      'razorpay_success',
      _successListener,
    );


    // FAILED LISTENER
    _failedListener = ((web.Event event) {

      final customEvent =
      event as web.CustomEvent;

      final detail =
          customEvent.detail;

      /* diagnostic logging removed for security */
      /* diagnostic logging removed for security */

      _handlePaymentFailed(detail);

    }).toJS;

    web.window.addEventListener(
      'razorpay_failed',
      _failedListener,
    );
  }


  @override
  void dispose() {

    web.window.removeEventListener(
      'razorpay_success',
      _successListener,
    );

    web.window.removeEventListener(
      'razorpay_failed',
      _failedListener,
    );

    super.dispose();
  }
  Future<void> _handlePaymentSuccess(
      JSAny? detail) async {

    /* diagnostic logging removed for security */

    /* diagnostic logging removed for security */

    // detail se payment/order/signature nikalna
    final jsDetail =
    detail as JSObject;

    final paymentId =
    jsDetail
        .getProperty('payment_id'.toJS)
        .dartify()
        ?.toString();



    final signature = jsDetail
        .getProperty('signature'.toJS)
        .dartify()
        ?.toString();


    /* diagnostic logging removed for security */
    /* diagnostic logging removed for security */
    /* diagnostic logging removed for security */


    final prefs = await SharedPreferences.getInstance();
    final userid = prefs.getString("user_id");

    final response = await http.post(

      Uri.parse(
        ApiConfig.baseUrl+"/course/payment_status.php",
      ),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "user_id": userid,

        "course_id": widget.product.id,

        "order_id": orderId,

        "payment_id": paymentId,

        "signature": signature,

        "status": "success",

      }),
    );


    /* diagnostic logging removed for security */
    /* diagnostic logging removed for security */


    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      if (data["success"] == true) {

        /* diagnostic logging removed for security */

        /* diagnostic logging removed for security */

        if (!context!.mounted) return;

        Navigator.pushAndRemoveUntil(
          context!,
          MaterialPageRoute(builder: (context) =>  CourseDetailsPage(
            courseId: widget.product.id, 
            userId: int.parse(userid!),
          )
          ),
              (Route<dynamic> route) => false, // Clears the entire stack
        );


      } else {

        /* diagnostic logging removed for security */
      }
    }
  }




  Future<void> _handlePaymentFailed(
      JSAny? detail) async {

    /* diagnostic logging removed for security */

    final jsDetail = detail as JSObject;

    final code =
    jsDetail.getProperty('code'.toJS)
        .dartify()
        ?.toString();

    final description =
    jsDetail
        .getProperty('description'.toJS)
        .dartify()
        ?.toString();

    /* diagnostic logging removed for security */
    /* diagnostic logging removed for security */

    final prefs = await SharedPreferences.getInstance();
    final userid = prefs.getString("user_id");
    final response = await http.post(

      Uri.parse(
        ApiConfig.baseUrl+"/course/payment_status.php",
      ),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "user_id": userid,

        "course_id": widget.product.id,

        "order_id": orderId,

        "payment_id": "",

        "signature": "",

        "status": "failed",

        "error_code": code,

        "error_description": description,

      }),
    );


    /* diagnostic logging removed for security */
    /* diagnostic logging removed for security */
  }


  @override
  Widget build(BuildContext context) {
    final double price = widget.product.price ?? 0;

    final double gst = price * 0.05;

    final double total = price + gst;

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 12,
          ),
          decoration: const BoxDecoration(
            color: Color(0xff08639b),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(6),
            ),
          ),
          child: const Center(
            child: Text(
              "One Time Payment",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        Card(
          elevation: 10,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Text(
                  "Payment Details",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 20),

                paymentRow(
                  "Total Price",
                  "₹${price.toStringAsFixed(2)}",
                ),

                paymentRow(
                  "GST",
                  "₹${gst.toStringAsFixed(2)}",
                ),

                const Divider(),

                paymentRow(
                  "To Pay",
                  "₹${total.toStringAsFixed(2)}",
                  bold: true,
                ),

                const SizedBox(height: 10),

                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: acceptedTerms,
                  onChanged: loading
                      ? null
                      : (value) {
                    setState(() {
                      acceptedTerms =
                          value ?? false;
                    });
                  },
                  title: const Text(
                    "I agree to the Terms & Conditions",
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed:
                    acceptedTerms && !loading
                        ? startPayment
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xff08639b),
                    ),
                    child: loading
                        ? const SizedBox(
                      height: 22,
                      width: 22,
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Text(
                      "Proceed To Checkout →",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  Future<void> startPayment() async {
    if (!acceptedTerms) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {

      // ==========================================
      // USER + COURSE
      // ==========================================

      const int courseId = 1;

      const int userId = 3;


      // ==========================================
      // CREATE ORDER REQUEST
      // ==========================================

      final response = await http.post(
        Uri.parse(ApiConfig.createOrderUrl),

        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },

        body: jsonEncode({
          "user_id": userId,
          "course_id": courseId,
        }),
      );


      /* diagnostic logging removed for security */

      /* diagnostic logging removed for security */


      // ==========================================
      // SERVER ERROR
      // ==========================================

      if (response.statusCode != 200) {

        throw Exception(
          "Server error: ${response.statusCode}",
        );
      }


      // ==========================================
      // DECODE RESPONSE
      // ==========================================

      final Map<String, dynamic> data =
      jsonDecode(response.body);


      // ==========================================
      // CHECK SUCCESS
      // ==========================================

      if (data["success"] != true) {

        throw Exception(
          data["message"] ??
              "Unable to create Razorpay order",
        );
      }


      // ==========================================
      // GET RAZORPAY DATA
      // ==========================================

      final String key = data["key_id"].toString();


    orderId = data["order_id"].toString();


      final int amount =
          int.tryParse(
            data["amount"].toString(),
          ) ??
              0;


      // ==========================================
      // VALIDATE
      // ==========================================

      if (key.isEmpty) {

        throw Exception(
          "Razorpay key missing",
        );
      }


      if (orderId!.isEmpty) {

        throw Exception(
          "Razorpay order ID missing",
        );
      }


      if (amount <= 0) {

        throw Exception(
          "Invalid Razorpay amount",
        );
      }


      // ==========================================
      // DEBUG
      // ==========================================

      /* diagnostic logging removed for security */

      /* diagnostic logging removed for security */

      /* diagnostic logging removed for security */


      // ==========================================
      // OPEN RAZORPAY
      // ==========================================

      RazorpayWebService.openCheckout(

        key: key,

        orderId: orderId!,

        amount: amount,

        name: "MehnatSe User",

        email: "user@example.com",

        mobile: "9999999999",

      );

    } catch (e) {

      /* diagnostic logging removed for security */


      if (mounted) {

        ScaffoldMessenger.of(context)
            .showSnackBar(

          SnackBar(
            content: Text(
              e.toString(),
            ),
          ),

        );

      }

    } finally {

      if (mounted) {

        setState(() {
          loading = false;
        });

      }

    }
  }


  // ==========================================
  // PAYMENT ROW
  // ==========================================

  Widget paymentRow(
      String title,
      String value, {
        bool bold = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 7,
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}