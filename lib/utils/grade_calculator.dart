import 'dart:math';

import 'package:moadaly/utils/math.dart';
import 'package:moadaly/models/academic_program_data_model.dart';

/// Manages grade calculation and persistence for academic programs
class GradeCalculator {
  /// Calculate module average based on weights
  /// weights: [exam%, td%, tp%] where sum should be 100
  static double calculateModuleAverage({
    required List<int> weights,
    double? examGrade,
    double? tdGrade,
    double? tpGrade,
  }) {
    double average = 0.0;

    if (weights.length != 3) return 0.0;

    // Validate grades (0-20 range)
    if (examGrade != null && (examGrade < 0 || examGrade > 20)) examGrade = 0;
    if (tdGrade != null && (tdGrade < 0 || tdGrade > 20)) tdGrade = 0;
    if (tpGrade != null && (tpGrade < 0 || tpGrade > 20)) tpGrade = 0;

    // Calculate weighted average
    if (weights[0] > 0 && examGrade != null) {
      average += examGrade * (weights[0] / 100.0);
    }
    if (weights[1] > 0 && tdGrade != null) {
      average += tdGrade * (weights[1] / 100.0);
    }

    if (weights[2] > 0 && tpGrade != null) {
      average += tpGrade * (weights[2] / 100.0);
    }

    return roundTo(average, 3);
  }

  /// Calculate Module credits based on average
  static int calculateModuleCredits({
    required ModuleGrade module,
    required double unitAverage,
    required double semesterAverage,
    required double yearAverage,
  }) {
    // Get the best average to determine credit acquisition
    double bestAverage = [unitAverage, semesterAverage, yearAverage, module.average].reduce(max);

    if (bestAverage >= 10) {
      return module.originalCredit;
    }
    return 0;
  }

  /// Calculate teaching unit (unite) average
  static double calculateUnitAverage(List<ModuleGrade> modules) {
    if (modules.isEmpty) return 0.0;

    double totalWeighted = 0.0;
    int totalCoef = 0;

    for (var module in modules) {
      totalWeighted += module.average * module.coefficient;
      totalCoef += module.coefficient;
    }

    var average = totalCoef > 0 ? totalWeighted / totalCoef : 0.0;
    return roundTo(average, 3);
  }

  /// Calculate unit credits based on average
  static int calculateUnitCredits({
    required List<ModuleGrade> modules,
    required double unitAverage,
    required double semesterAverage,
    required double yearAverage,
  }) {
    int totalCredits = 0;

    // Get the best average to determine credit acquisition
    double bestAverage = [unitAverage, semesterAverage, yearAverage].reduce(max);

    for (var module in modules) {
      // Module gets credits if any of: unit avg >= 10, semester avg >= 10, or year avg >= 10
      if (bestAverage >= 10 || module.average >= 10) {
        totalCredits += module.originalCredit;
      }
    }

    return totalCredits;
  }

  /// Calculate semester average
  static double calculateSemesterAverage(List<UnitGrade> units) {
    if (units.isEmpty) return 0.0;

    double totalWeighted = 0.0;
    int totalCoef = 0;

    for (var unit in units) {
      totalWeighted += unit.average * unit.coefficient;
      totalCoef += unit.coefficient;
    }

    return totalCoef > 0 ? totalWeighted / totalCoef : 0.0;
  }

  /// Calculate semester credits
  static int calculateSemesterCredits({
    required List<UnitGrade> units,
    required double semesterAverage,
    required double yearAverage,
  }) {
    int totalCredits = 0;

    for (var unit in units) {
      // Unit gets credits if semester avg >= 10 or year avg >= 10
      double bestAverage = [semesterAverage, yearAverage, unit.average].reduce((a, b) => a > b ? a : b);

      if (bestAverage >= 10) {
        totalCredits += unit.originalCredits;
      }
    }

    return totalCredits;
  }

  /// Calculate year average
  static double calculateYearAverage({
    required double semester1Average,
    required int semester1Coef,
    required double semester2Average,
    required int semester2Coef,
  }) {
    int totalCoef = semester1Coef + semester2Coef;
    if (totalCoef == 0) return 0.0;

    return (semester1Average * semester1Coef + semester2Average * semester2Coef) / totalCoef;
  }

  /// Calculate total year credits
  static int calculateYearCredits({
    required double yearAverage,
    required int semester1Credits,
    required int semester2Credits,
  }) {
    // If year average >= 10, student gets all 60 credits
    if (yearAverage >= 10) {
      return 60;
    }
    // Otherwise, sum of acquired credits from both semesters
    return semester1Credits + semester2Credits;
  }

  /// Determine if a module needs retake (rattrapage)
  static bool needsRetake({
    required double moduleAverage,
    required double unitAverage,
    required double semesterAverage,
    required double yearAverage,
  }) {
    // Module needs retake if all averages are below 10
    return yearAverage < 10 && semesterAverage < 10 && unitAverage < 10 && moduleAverage < 10;
  }

  /// Process complete academic year calculation
  static YearResult calculateYear({
    required AcademicProgramDataModel program,
    required Map<String, Map<String, double>> semester1Grades,
    required Map<String, Map<String, double>> semester2Grades,
  }) {
    // Calculate Semester 1
    SemesterResult sem1Result = _calculateSemester(
      semester: program.semester1!,
      grades: semester1Grades,
      yearAverage: 0, // Will be updated later
    );

    // Calculate Semester 2
    SemesterResult sem2Result = _calculateSemester(
      semester: program.semester2!,
      grades: semester2Grades,
      yearAverage: 0, // Will be updated later
    );

    // Calculate year average
    double yearAverage = calculateYearAverage(
      semester1Average: sem1Result.average,
      semester1Coef: program.semester1!.coefficient ?? 0,
      semester2Average: sem2Result.average,
      semester2Coef: program.semester2!.coefficient ?? 0,
    );

    // Recalculate with correct year average for credit determination
    sem1Result = _calculateSemester(
      semester: program.semester1!,
      grades: semester1Grades,
      yearAverage: yearAverage,
    );

    sem2Result = _calculateSemester(
      semester: program.semester2!,
      grades: semester2Grades,
      yearAverage: yearAverage,
    );

    // Calculate final credits
    int yearCredits = calculateYearCredits(
      yearAverage: yearAverage,
      semester1Credits: sem1Result.credits,
      semester2Credits: sem2Result.credits,
    );

    return YearResult(
      yearAverage: yearAverage,
      yearCredits: yearCredits,
      semester1: sem1Result,
      semester2: sem2Result,
    );
  }

  /// Internal method to calculate semester results
  static SemesterResult _calculateSemester({
    required Semester semester,
    required Map<String, Map<String, double>> grades,
    required double yearAverage,
  }) {
    List<UnitGrade> unitGrades = [];

    // Calculate each unit
    for (var unit in semester.units ?? <TeachingUnit>[]) {
      List<ModuleGrade> moduleGrades = [];

      // Calculate each module
      for (var module in unit.modules ?? <CourseModule>[]) {
        Map<String, double> moduleGrade = grades[module.code] ?? {};

        double moduleAverage = calculateModuleAverage(
          weights: module.weights ?? [100, 0, 0],
          examGrade: moduleGrade['exam'],
          tdGrade: moduleGrade['td'],
          tpGrade: moduleGrade['tp'],
        );

        moduleGrades.add(
          ModuleGrade(
            code: module.code ?? '',
            average: moduleAverage,
            coefficient: module.coefficient ?? 0,
            originalCredit: module.credit ?? 0,
          ),
        );
      }

      double unitAverage = calculateUnitAverage(moduleGrades);

      unitGrades.add(
        UnitGrade(
          code: unit.code ?? '',
          average: unitAverage,
          coefficient: unit.coefficient ?? 0,
          originalCredits: unit.originalCredits ?? 0,
          modules: moduleGrades,
        ),
      );
    }

    double semesterAverage = calculateSemesterAverage(unitGrades);

    // Calculate credits for each unit now that we have semester average
    for (var unit in unitGrades) {
      unit.obtainedCredits = calculateUnitCredits(
        modules: unit.modules,
        unitAverage: unit.average,
        semesterAverage: semesterAverage,
        yearAverage: yearAverage,
      );
    }

    int semesterCredits = calculateSemesterCredits(
      units: unitGrades,
      semesterAverage: semesterAverage,
      yearAverage: yearAverage,
    );

    // Determine retakes
    List<String> retakeModules = [];
    for (var unit in unitGrades) {
      for (var module in unit.modules) {
        module.obtainedCredits = calculateModuleCredits(
          module: module,
          unitAverage: unit.average,
          semesterAverage: semesterAverage,
          yearAverage: yearAverage,
        );

        if (needsRetake(
          moduleAverage: module.average,
          unitAverage: unit.average,
          semesterAverage: semesterAverage,
          yearAverage: yearAverage,
        )) {
          retakeModules.add(module.code);
        }
      }
    }

    return SemesterResult(
      average: semesterAverage,
      credits: semesterCredits,
      units: unitGrades,
      retakeModules: retakeModules,
    );
  }
}

// ==================== DATA CLASSES ====================

/// Represents saved grades data
class SavedGrades {
  final String programCode;
  final DateTime lastUpdated;
  final Map<String, Map<String, double>> semester1Grades;
  final Map<String, Map<String, double>> semester2Grades;

  SavedGrades({
    required this.programCode,
    required this.lastUpdated,
    required this.semester1Grades,
    required this.semester2Grades,
  });
}

/// Represents complete year calculation result
class YearResult {
  final double yearAverage;
  final int yearCredits;
  final SemesterResult semester1;
  final SemesterResult semester2;

  YearResult({
    required this.yearAverage,
    required this.yearCredits,
    required this.semester1,
    required this.semester2,
  });

  Map<String, dynamic> toJson() => {
    'yearAverage': yearAverage,
    'yearCredits': yearCredits,
    'semester1': semester1.toJson(),
    'semester2': semester2.toJson(),
  };
}

/// Represents semester calculation result
class SemesterResult {
  final double average;
  final int credits;
  final List<UnitGrade> units;
  final List<String> retakeModules;

  SemesterResult({
    required this.average,
    required this.credits,
    required this.units,
    required this.retakeModules,
  });

  Map<String, dynamic> toJson() => {
    'average': average,
    'credits': credits,
    'units': units.map((u) => u.toJson()).toList(),
    'retakeModules': retakeModules,
  };
}

/// Represents unit grade information
class UnitGrade {
  final String code;
  final double average;
  final int coefficient;
  final int originalCredits;
  final List<ModuleGrade> modules;

  int obtainedCredits;

  UnitGrade({
    required this.code,
    required this.average,
    required this.coefficient,
    required this.originalCredits,
    this.obtainedCredits = 0,
    required this.modules,
  });

  Map<String, dynamic> toJson() => {
    'code': code,
    'average': average,
    'coefficient': coefficient,
    'originalCredits': originalCredits,
    'obtainedCredits': obtainedCredits,
    'modules': modules.map((m) => m.toJson()).toList(),
  };
}

/// Represents module grade information
class ModuleGrade {
  final String code;
  final double average;
  final int coefficient;
  final int originalCredit;

  int obtainedCredits;

  ModuleGrade({
    required this.code,
    required this.average,
    required this.coefficient,
    required this.originalCredit,
    this.obtainedCredits = 0,
  });

  Map<String, dynamic> toJson() => {
    'code': code,
    'average': average,
    'coefficient': coefficient,
    'originalCredit': originalCredit,
    'obtainedCredits': obtainedCredits,
  };
}
