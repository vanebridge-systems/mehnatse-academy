import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mehnatse_product/newdesign/controller/mahnetcontroller.dart';

class CoursePurchasePage extends GetResponsiveView<MehnatController> {
   CoursePurchasePage({super.key});

  @override
  Widget? builder() {
    if (screen.isDesktop || screen.isTablet) {
      return Scaffold(
        appBar: AppBar(title: const Text('Course Checkout')),
        body: Center(child: _buildCheckoutBody(maxWidth: 640)),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Course Checkout')),
      body: _buildCheckoutBody(maxWidth: double.infinity),
    );
  }

  Widget _buildCheckoutBody({required double maxWidth}) {
    return Obx(() {
      final course = controller.selectedCourse.value ?? controller.courses.first;
      return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(course.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Instructor: ${course.instructor}'),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Course Fee'),
                      Text('₹${course.price}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Promo Code (MEHNAT300)'),
                      TextButton(
                        onPressed: () => controller.promoApplied.value = !controller.promoApplied.value,
                        child: Text(controller.promoApplied.value ? 'Applied (-₹300)' : 'Apply ₹300 Off'),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Payable', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                      Text('₹${controller.payableAmount}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: controller.goToPaymentGateway,
                    child: const Text('Proceed to Payment Gateway'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class PaymentGatewayPage extends GetResponsiveView<MehnatController> {
   PaymentGatewayPage({super.key});

  @override
  Widget? builder() {
    if (screen.isDesktop || screen.isTablet) {
      return Scaffold(
        appBar: AppBar(title: const Text('MehnatSe Secure Payment Gateway')),
        body: Center(child: _buildPaymentContent(maxWidth: 680)),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('MehnatSe Secure Payment Gateway')),
      body: _buildPaymentContent(maxWidth: double.infinity),
    );
  }

  Widget _buildPaymentContent({required double maxWidth}) {
    return Obx(
          () => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Payable Amount: ₹${controller.payableAmount}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'UPI', label: Text('UPI')),
                  ButtonSegment(value: 'Card', label: Text('Card')),
                  ButtonSegment(value: 'Net Banking', label: Text('Net Banking')),
                ],
                selected: {controller.selectedPaymentMethod.value},
                onSelectionChanged: (set) => controller.selectedPaymentMethod.value = set.first,
              ),
              const SizedBox(height: 16),
              _buildMethodPanel(),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: controller.isProcessingPayment.value ? null : controller.completePayment,
                child: Text(controller.isProcessingPayment.value ? 'Processing...' : 'Pay ₹${controller.payableAmount}'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMethodPanel() {
    final method = controller.selectedPaymentMethod.value;
    if (method == 'Card') {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                keyboardType: TextInputType.number,
                onChanged: (v) => controller.cardNumber.value = v,
                decoration: const InputDecoration(labelText: 'Card Number', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (v) => controller.cardExpiry.value = v,
                      decoration: const InputDecoration(labelText: 'MM/YY', border: OutlineInputBorder()),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      obscureText: true,
                      onChanged: (v) => controller.cardCvv.value = v,
                      decoration: const InputDecoration(labelText: 'CVV', border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
    if (method == 'Net Banking') {
      final banks = ['HDFC Bank', 'State Bank of India', 'ICICI Bank', 'Axis Bank'];
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: DropdownButtonFormField<String>(
            value: controller.selectedBank.value,
            items: banks.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
            onChanged: (val) {
              if (val != null) controller.selectedBank.value = val;
            },
            decoration: const InputDecoration(labelText: 'Select Bank', border: OutlineInputBorder()),
          ),
        ),
      );
    }
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: TextField(
          decoration: InputDecoration(labelText: 'Enter UPI ID (e.g. student@okaxis)', border: OutlineInputBorder()),
        ),
      ),
    );
  }
}