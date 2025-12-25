import 'package:hive/hive.dart';

/// =======================
/// GOAL MODEL
/// =======================
class Goal {
  String title;
  List<GoalStep> steps;
  bool isPinned;
  bool isExpanded;

  Goal({
    required this.title,
    required this.steps,
    this.isPinned = false,
    this.isExpanded = false,
  });

  double get progress {
    if (steps.isEmpty) return 0;
    return steps.where((s) => s.isDone).length / steps.length;
  }

  int get completedSteps => steps.where((s) => s.isDone).length;
  int get totalSteps => steps.length;
}

/// =======================
/// GOAL STEP MODEL
/// =======================
class GoalStep {
  String name;
  bool isDone;

  GoalStep({required this.name, this.isDone = false});
}

/// =======================
/// GOAL ADAPTER (MANUAL)
/// =======================
class GoalAdapter extends TypeAdapter<Goal> {
  @override
  final int typeId = 0;

  @override
  Goal read(BinaryReader reader) {
    return Goal(
      title: reader.readString(),
      steps: reader.readList().cast<GoalStep>(),
      isPinned: reader.readBool(),
      isExpanded: reader.readBool(),
    );
  }

  @override
  void write(BinaryWriter writer, Goal obj) {
    writer.writeString(obj.title);
    writer.writeList(obj.steps);
    writer.writeBool(obj.isPinned);
    writer.writeBool(obj.isExpanded);
  }
}

/// =======================
/// GOAL STEP ADAPTER (MANUAL)
/// =======================
class GoalStepAdapter extends TypeAdapter<GoalStep> {
  @override
  final int typeId = 1;

  @override
  GoalStep read(BinaryReader reader) {
    return GoalStep(name: reader.readString(), isDone: reader.readBool());
  }

  @override
  void write(BinaryWriter writer, GoalStep obj) {
    writer.writeString(obj.name);
    writer.writeBool(obj.isDone);
  }
}
