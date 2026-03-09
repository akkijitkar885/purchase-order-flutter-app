import 'package:flutter/material.dart';
import '../controllers/po_controller.dart';
import '../services/po_list_page.dart';

class PoScreen extends StatefulWidget {
  @override
  State<PoScreen> createState() => _PoScreenState();
}

class _PoScreenState extends State<PoScreen> {
  final PoController controller = PoController();

  @override
  void initState() {
    super.initState();

    controller.init();

    controller.onOpenLatestUI = openLatestPo;
    controller.onNextUI = nextPo;
    controller.onPreviousUI = previousPo;
    controller.onApproveUI = approvePo;
    controller.onRejectUI = rejectPo;
    controller.onCloseUI = closePo;
  }

  void openLatestPo() {
    print("UI: open latest");
    controller.pdfOpen = true;

    controller.speak("Latest PO opened");
  }

  void nextPo() {
    print("UI: next PO");
    controller.speak("Next PO opened");
  }

  void previousPo() {
    print("UI: previous PO");
    controller.speak("Previous PO opened");
  }

  void approvePo() {
    print("UI: approve");
    controller.speak("PO approved");
  }

  void rejectPo() {
    print("UI: reject");
    controller.speak("PO rejected");
  }

  void closePo() {
    print("UI: close");

    controller.pdfOpen = false;
    controller.speak("PO closed");

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const POListPage()),
          (route) => false,
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("PO Screen")),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.startMic,
        child: Icon(Icons.mic),
      ),
      body: Center(child: Text("Your PO UI here")),
    );
  }
}
