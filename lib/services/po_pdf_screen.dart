import 'dart:io';
import 'package:flutter/material.dart';
import 'package:purchase_order_app/services/po_api_service.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../controllers/po_controller.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/vendor_contact_service.dart';



final PoController controller = PoController();
class PoPdfScreen extends StatelessWidget {
  final File file;
  final String poNumber;


  const PoPdfScreen({
    super.key,
    required this.file,
    required this.poNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("PO $poNumber"),
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.volume_mute),
      //       onPressed: () {
      //         controller.stopSpeaking();
      //       },
      //     )
      //   ],
      // ),
      // appBar: AppBar(
      //   title: Text("PO $poNumber"),
      //   actions: [
      //     Padding(
      //       padding: const EdgeInsets.only(right: 10),
      //       child: GestureDetector(
      //         onTap: () {
      //           controller.stopSpeaking();
      //         },
      //         child: Container(
      //           padding: const EdgeInsets.all(6),
      //           decoration: BoxDecoration(
      //             color: Colors.red.shade50,
      //             shape: BoxShape.circle,
      //           ),
      //           child: const Icon(
      //             Icons.volume_off,
      //             size: 20,
      //             color: Colors.red,
      //           ),
      //         ),
      //       ),
      //     )
      //   ],
      // ),

      //sr-120326
      appBar: AppBar(
        title: Text("PO $poNumber"),
        actions: [

          /// 📞 CALL VENDOR
          IconButton(
            icon: const Icon(Icons.phone, color: Colors.green),
            onPressed: () async {

              final contact =
              await VendorContactService.getVendorContact(poNumber);

              final phone = contact["phone"];

              if (phone == null || phone.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Phone number not available")),
                );
                return;
              }

              final Uri callUri = Uri.parse("tel:$phone");

              await launchUrl(callUri);
            },
          ),

          /// ✉️ EMAIL VENDOR
          IconButton(
            icon: const Icon(Icons.email, color: Colors.blue),
            onPressed: () async {

              final contact =
              await VendorContactService.getVendorContact(poNumber);

              final email = contact["email"];

              if (email == null || email.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Email not available")),
                );
                return;
              }

              final Uri emailUri = Uri.parse("mailto:$email");

              await launchUrl(emailUri);
            },
          ),

          /// 🔇 STOP VOICE
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                controller.stopSpeaking();
              },
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.volume_off,
                  size: 20,
                  color: Colors.red,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // ✅ PDF Viewer
          SfPdfViewer.file(file),

          // ✅ Floating Buttons (Bottom)
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: Row(
              children: [
                // CLOSE
                // Expanded(
                //   child: FloatingActionButton.extended(
                //     heroTag: "close",
                //     backgroundColor: Colors.grey,
                //     onPressed: () {
                //       Navigator.pop(context);
                //     },
                //     label: const Text("Close"),
                //     icon: const Icon(Icons.close),
                //   ),
                // ),
                Expanded(
                  child: FloatingActionButton.extended(
                    heroTag: "close",
                    backgroundColor: Colors.grey,
                    onPressed: () {
                      controller.speak("Purchase order closed");
                      Navigator.pop(context);
                    },
                    label: const Text("Close"),
                    icon: const Icon(Icons.close),
                  ),
                ),

                const SizedBox(width: 10),

                // REJECT
                Expanded(
                  child: FloatingActionButton.extended(
                    heroTag: "reject",
                    backgroundColor: Colors.red,
                    onPressed: () async {
                      try {
                        final service = PoApiService();

                        final csrf = await service.getCsrfToken();

                        final payload = {
                          "Purchase_Order": poNumber,
                          "Rel_ind": "R",
                          "Rel_status": "RJ",
                          "Action": "reject"
                        };

                        await service.updatePoRecord(
                          poNumber: poNumber,
                          data: payload,
                          csrfToken: csrf['token']!,
                          cookie: csrf['cookie']!,
                        );

                        // 🔊 Speak after rejection
                        controller.speak("Purchase order rejected");

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("PO Rejected")),
                        );

                        Navigator.pop(context);
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Rejection failed: $e")),
                        );
                      }
                    },
                    label: const Text("Reject"),
                    icon: const Icon(Icons.thumb_down),
                  ),
                ),

                const SizedBox(width: 10),

                // APPROVE
                Expanded(
                  child: FloatingActionButton.extended(
                    heroTag: "approve",
                    backgroundColor: Colors.green,
                    onPressed: () async {
                      try {
                        final service = PoApiService();

                        final csrf = await service.getCsrfToken();

                        final payload = {
                          "Purchase_Order": poNumber,
                          "Rel_ind": "G",
                          "Rel_status": "A1",
                          "Action": "approved"
                        };

                        await service.updatePoRecord(
                          poNumber: poNumber,
                          data: payload,
                          csrfToken: csrf['token']!,
                          cookie: csrf['cookie']!,
                        );

                        // 🔊 Speak after rejection
                        controller.speak("Purchase order Approved Successfully");

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("PO Approved Successfully")),
                        );

                        Navigator.pop(context); // close PDF
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Approval failed: $e")),
                        );
                      }
                    },
                    label: const Text("Approve"),
                    icon: const Icon(Icons.thumb_up),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}