import 'package:display/core/index.dart';
import 'package:display/shared/models/ticket_model.dart';
import 'scenarios/index.dart';

class ScenarioManager {
  static final ScenarioManager _instance = ScenarioManager._internal();
  factory ScenarioManager() => _instance;
  ScenarioManager._internal();

  String _currentScenario = 'ti_busy';

  void setScenario(String scenarioName) {
    if (_scenarios.containsKey(scenarioName)) {
      _currentScenario = scenarioName;
      AppLogger.info('Escenario cambiado a: $scenarioName');
    }
  }

  Map<String, dynamic> get currentScenario {
    switch (_currentScenario) {
      case 'ti_default':
        return TIDefaultScenario.config;
      case 'ti_busy':
        return TIBusyScenario.config;
      default:
        return TIDefaultScenario.config;
    }
  }

  List<String> get availableScenarios => _scenarios.keys.toList();

  Map<String, String> getScenariosInfo() {
    final info = <String, String>{};
    for (final scenario in _scenarios.keys) {
      switch (scenario) {
        case 'ti_default':
          info[scenario] = TIDefaultScenario.config['name'];
          break;
        case 'ti_busy':
          info[scenario] = TIBusyScenario.config['name'];
          break;
      }
    }
    return info;
  }

  List<TicketModel> generateCurrentScenarioTickets() {
    switch (_currentScenario) {
      case 'ti_default':
        return TIDefaultScenario.generateTickets();
      case 'ti_busy':
        return TIBusyScenario.generateTickets();
      default:
        return TIDefaultScenario.generateTickets();
    }
  }

  Map<String, Map<String, dynamic>> get _scenarios => {
    'ti_default': TIDefaultScenario.config,
    'ti_busy': TIBusyScenario.config,
  };
}
