import 'address_verification_helper.dart';

/// Service for generating Nigerian address verification descriptions
/// strictly on-device using deterministic local NLP synthesis (no third-party AI calls).
class AiAddressVerificationService {
  /// Generates a compliant, articulate address verification description locally.
  static Future<String> generateDescription({
    String? busStopOrLandmark,
    String? fillingStation,
    String? nearestBuilding,
    String? houseNumber,
    String? houseColor,
    String? streetName,
    String? city,
    String? state,
    String? userNotes,
    String? rawAddress,
  }) async {
    final busStop = AddressVerificationHelper.resolveBusStop(busStopOrLandmark);
    final station = AddressVerificationHelper.resolveFillingStation(fillingStation);
    final building = AddressVerificationHelper.resolveNearestBuilding(nearestBuilding);
    final houseNo = AddressVerificationHelper.resolveHouseNumber(houseNumber);
    final color = AddressVerificationHelper.resolveHouseColor(houseColor);
    final route = AddressVerificationHelper.resolveRouteDescription(userNotes);

    return synthesizeSmartDescription(
      busStop: busStop,
      station: station,
      building: building,
      houseNo: houseNo,
      color: color,
      street: streetName,
      city: city,
      state: state,
      userNotes: route,
      rawAddress: rawAddress,
    );
  }

  /// Refines an existing user draft or rough text, extracting missing details if possible.
  static Future<String> enhanceUserDraft(String rawDraft, {
    String? busStopOrLandmark,
    String? fillingStation,
    String? nearestBuilding,
    String? houseNumber,
    String? houseColor,
    String? streetName,
    String? rawAddress,
  }) async {
    var resolvedBusStop = AddressVerificationHelper.resolveBusStop(busStopOrLandmark);
    var resolvedStation = AddressVerificationHelper.resolveFillingStation(fillingStation);
    var resolvedBuilding = AddressVerificationHelper.resolveNearestBuilding(nearestBuilding);
    var resolvedHouseNo = AddressVerificationHelper.resolveHouseNumber(houseNumber);
    var resolvedColor = AddressVerificationHelper.resolveHouseColor(houseColor);

    // Extract any obvious cues from rawDraft if discrete fields are empty
    final lower = rawDraft.toLowerCase();
    if (resolvedBusStop.isEmpty) {
      final busMatch = RegExp(r'(?:from|near|at|around)\s+([a-zA-Z0-9\s]+(?:bus\s*stop|junction|roundabout|expressway|bridge))', caseSensitive: false).firstMatch(rawDraft);
      if (busMatch != null) resolvedBusStop = busMatch.group(1)?.trim() ?? '';
    }
    if (resolvedStation.isEmpty) {
      final stationMatch = RegExp(r'([a-zA-Z0-9\s]+(?:filling\s*station|petrol\s*station|station|oil|fuel))', caseSensitive: false).firstMatch(rawDraft);
      if (stationMatch != null) resolvedStation = stationMatch.group(1)?.trim() ?? '';
    }
    if (resolvedColor.isEmpty) {
      final colorMatch = RegExp(r'\b(white|yellow|blue|green|cream|grey|gray|brown|orange|pink|black|red)\b\s+(?:duplex|bungalow|storey|building|house|gate|compound)?', caseSensitive: false).firstMatch(rawDraft);
      if (colorMatch != null) resolvedColor = colorMatch.group(0)?.trim() ?? '';
    }
    if (resolvedHouseNo.isEmpty) {
      final noMatch = RegExp(r'(?:house|number|no\.?|plot|flat)\s*(\d+[a-zA-Z]?)', caseSensitive: false).firstMatch(rawDraft);
      if (noMatch != null) resolvedHouseNo = noMatch.group(1)?.trim() ?? '';
    }

    return generateDescription(
      busStopOrLandmark: resolvedBusStop,
      fillingStation: resolvedStation,
      nearestBuilding: resolvedBuilding,
      houseNumber: resolvedHouseNo,
      houseColor: resolvedColor,
      streetName: streetName,
      userNotes: rawDraft,
      rawAddress: rawAddress,
    );
  }

  /// Synthesizes an articulate, regulatory-compliant narrative locally.
  static String synthesizeSmartDescription({
    String? busStop,
    String? station,
    String? building,
    String? houseNo,
    String? color,
    String? street,
    String? city,
    String? state,
    String? userNotes,
    String? rawAddress,
  }) {
    final bStop = _cleanName(busStop);
    final fStation = _cleanName(station);
    final nBuilding = _cleanName(building);
    final hNo = _cleanName(houseNo);
    final hColor = _cleanName(color);
    final sName = _cleanName(street);
    final cName = _cleanName(city);
    final notes = (userNotes ?? '').trim();

    final buffer = StringBuffer();

    // 1. Mandatory requirement: Begin with a popular landmark / bus stop
    if (bStop.isNotEmpty) {
      buffer.write('Starting from $bStop, ');
    } else {
      buffer.write('Starting from the popular landmark along the main access corridor, ');
    }

    // 2. Navigation route and filling station
    if (notes.isNotEmpty && !notes.toLowerCase().startsWith('standard occupied')) {
      var cleanNotes = notes;
      // Strip redundant starting prefix if user repeated the bus stop
      if (bStop.isNotEmpty) {
        final prefixRegex = RegExp(r'^(?:starting\s+from|from)\s+' + RegExp.escape(bStop) + r'[,:\s]*', caseSensitive: false);
        cleanNotes = cleanNotes.replaceAll(prefixRegex, '').trim();
      }
      if (cleanNotes.isNotEmpty) {
        if (cleanNotes.endsWith('.')) cleanNotes = cleanNotes.substring(0, cleanNotes.length - 1);
        buffer.write(cleanNotes);
        if (fStation.isNotEmpty && !cleanNotes.toLowerCase().contains(fStation.toLowerCase())) {
          buffer.write(', continuing past $fStation');
        }
        buffer.write('. ');
      }
    } else {
      if (sName.isNotEmpty) {
        if (fStation.isNotEmpty) {
          buffer.write('proceed straight along $sName past $fStation. ');
        } else {
          buffer.write('proceed straight along $sName into the neighborhood. ');
        }
      } else if (fStation.isNotEmpty) {
        buffer.write('proceed along the primary access road, continuing past $fStation. ');
      } else {
        buffer.write('follow the main access road directly into the street. ');
      }
    }

    // 3. House location and nearest building
    final houseLabel = hNo.isNotEmpty ? 'House $hNo' : 'the residential premises';
    if (nBuilding.isNotEmpty) {
      if (sName.isNotEmpty && !buffer.toString().toLowerCase().contains(sName.toLowerCase())) {
        buffer.write('Locate $houseLabel on $sName, situated directly beside $nBuilding. ');
      } else {
        buffer.write('Locate $houseLabel, situated directly beside $nBuilding. ');
      }
    } else {
      if (sName.isNotEmpty && !buffer.toString().toLowerCase().contains(sName.toLowerCase())) {
        buffer.write('Locate $houseLabel positioned along $sName. ');
      } else {
        buffer.write('Locate $houseLabel positioned along the street. ');
      }
    }

    // 4. Colour of the house / architectural description
    if (hColor.isNotEmpty) {
      final colorLower = hColor.toLowerCase();
      if (colorLower.contains('building') ||
          colorLower.contains('house') ||
          colorLower.contains('duplex') ||
          colorLower.contains('bungalow') ||
          colorLower.contains('storey') ||
          colorLower.contains('compound')) {
        buffer.write('The property is an easily identified $hColor. ');
      } else {
        buffer.write('The property is an easily identified $hColor painted residential building. ');
      }
    }

    // 5. Physical verification closing confirmation
    buffer.write('Premises physically sighted and verified as an occupied residential property.');

    return buffer.toString().replaceAll('  ', ' ').trim();
  }

  static String _cleanName(String? val) {
    if (val == null) return '';
    var s = val.trim();
    if (s.isEmpty) return '';
    // Capitalize first character if lowercase
    return s[0].toUpperCase() + s.substring(1);
  }
}
