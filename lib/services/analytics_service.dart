import 'sap_odata_service.dart';

class AnalyticsService {

  final SapOdataService sap = SapOdataService();

  Future<Map<String, dynamic>> getAnalytics(String po) async {

    final materials = await sap.getPoMaterials(po);
    final delay = await sap.getDelay(po);
    final rejection = await sap.getRejection(po);

    return {
      "materials": materials,
      "delay": delay,

      "rejection": rejection
    };
  }
}
