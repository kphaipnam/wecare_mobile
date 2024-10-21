import 'package:flutter/cupertino.dart';

class SurveyProvider extends ChangeNotifier {
  final TextEditingController weightController = TextEditingController();
  List<String> _selectedDisease = [];
  List<String> get selectedDisease  => _selectedDisease;
  double? _tempWeight = null;
  double? get tempWeight => _tempWeight;
  double? _weight;
  double? get weight => _weight;

  int _completedFields = 0;
  int get completedFields => _completedFields;
  int _totalFields = 2;
  int get totalFields => _totalFields;
  int _currentStep = 1;
  int get currentStep => _currentStep;

  void toggleDisease(String condition) {
    if (_selectedDisease.contains(condition)) {
      _selectedDisease.remove(condition);
      _completedFields--;
    } else {
      _selectedDisease.add(condition);
      _completedFields++;
    }
    notifyListeners();
  }

  void updateStep(int step) {
    _currentStep = step;
    notifyListeners();
  }
  void updateTempWeight(double? weight) {
    _tempWeight = weight;
    notifyListeners();
  }


  void updateSelectedDisease(List<String> disease) {
    _selectedDisease = disease;
    _completedFields = 0;
    if (_selectedDisease.length >= 1) {
      _completedFields++;
      _currentStep++;
      print(_selectedDisease);
      print(_completedFields);
    }
    notifyListeners();
  }
  void submitSurvey() {
    _selectedDisease = List.from(_selectedDisease);
    _weight = _tempWeight;
    _completedFields = 2;
    _currentStep = 3;
    print(_selectedDisease);
    notifyListeners();
  }
}
