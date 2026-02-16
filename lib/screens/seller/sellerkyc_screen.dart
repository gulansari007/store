import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/seller/sellerkyc_controller.dart';
import 'package:get/get.dart';

class SellerKycScreen extends StatelessWidget {
  final c = Get.put(SellerKycController());

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  SellerKycScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Seller KYC")),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(labelText: "Legal Name"),
              onChanged: (v) => c.name.value = v,
            ),

            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(labelText: "Email"),
              onChanged: (v) => c.email.value = v,
            ),

            TextField(
              controller: phoneCtrl,
              decoration: InputDecoration(labelText: "Phone"),
              onChanged: (v) => c.phone.value = v,
            ),

            SizedBox(height: 24),

            Obx(
              () => ElevatedButton(
                onPressed: c.loading.value
                    ? null
                    : () {
                        c.submitKyc();
                      },
                child: c.loading.value
                    ? CircularProgressIndicator()
                    : Text("Submit KYC"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
