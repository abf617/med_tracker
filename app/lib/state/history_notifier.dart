import 'package:flutter/foundation.dart';

import '../domain/models/dose_log.dart';
import '../domain/repositories/dose_log_repository.dart';

class HistoryNotifier extends ChangeNotifier {
  HistoryNotifier({required DoseLogRepository doseLogRepository}) : _doseLogRepository = doseLogRepository;

  final DoseLogRepository _doseLogRepository;

  bool isLoading = false;
  List<DoseLog> logs = const [];
  String? errorMessage;

  Future<void> load({DateTime? day}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final base = day ?? DateTime.now();
      final start = DateTime(base.year, base.month, base.day);
      final end = start.add(const Duration(days: 1)).subtract(const Duration(milliseconds: 1));
      logs = await _doseLogRepository.listByDateRange(start, end);
    } catch (error, stackTrace) {
      errorMessage = error.toString();
      debugPrintStack(stackTrace: stackTrace, label: 'HistoryNotifier.load failed');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

