import 'package:flutter_test/flutter_test.dart';
import 'package:moadaly/utils/grade_calculator.dart';

void main() {
  group('GradeCalculator - Module Calculation', () {
    test('Pure exam calculation (100%)', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [100, 0, 0],
        examGrade: 15.5,
      );
      expect(avg, equals(15.5));
    });

    test('Exam + TD calculation (60/40)', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [60, 40, 0],
        examGrade: 15.0,
        tdGrade: 12.0,
      );
      expect(avg, equals(13.8));
    });

    test('Exam + TD + TP calculation (60/20/20)', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [60, 20, 20],
        examGrade: 20,
        tdGrade: 10,
        tpGrade: 10,
      );
      expect(avg, 16);

      final avg2 = GradeCalculator.calculateModuleAverage(
        weights: [40, 30, 30],
        examGrade: 20,
        tdGrade: 10,
        tpGrade: 10,
      );
      expect(avg2, 14);
    });

    test('Invalid grade handling (grade > 20)', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [60, 40, 0],
        examGrade: 25.0, // Invalid
        tdGrade: 12.0,
      );
      expect(avg, equals(4.8)); // 0*0.6 + 12*0.4 = 4.8
    });

    test('Invalid grade handling (negative grade)', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [60, 40, 0],
        examGrade: -5.0, // Invalid
        tdGrade: 12.0,
      );
      expect(avg, equals(4.8)); // 0*0.6 + 12*0.4 = 4.8
    });

    test('Null grades are treated as 0', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [60, 40, 0],
        examGrade: 15.0,
        tdGrade: null,
      );
      expect(avg, equals(9.0)); // 15*0.6 + 0*0.4 = 9.0
    });

    test('Invalid weights (not summing to 100)', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [50, 30, 0], // Sum = 80, not 100
        examGrade: 15.0,
        tdGrade: 12.0,
      );
      expect(avg, equals(11.1)); // Still calculates: 15*0.5 + 12*0.3 = 11.1
    });

    test('Empty weights array', () {
      final avg = GradeCalculator.calculateModuleAverage(
        weights: [],
        examGrade: 15.0,
      );
      expect(avg, equals(0.0));
    });
  });

  group('GradeCalculator - Unit Calculation', () {
    test('Calculate unit average with multiple modules', () {
      final modules = [
        ModuleGrade(code: 'M1', average: 15.0, coefficient: 3, originalCredit: 5),
        ModuleGrade(code: 'M2', average: 12.0, coefficient: 4, originalCredit: 7),
        ModuleGrade(code: 'M3', average: 14.0, coefficient: 3, originalCredit: 6),
      ];

      final unitAvg = GradeCalculator.calculateUnitAverage(modules);

      // (15*3 + 12*4 + 14*3) / (3+4+3) = 135/10 = 13.5
      expect(unitAvg, 13.5);
    });

    test('Unit average with single module', () {
      final modules = [
        ModuleGrade(code: 'M1', average: 15.5, coefficient: 3, originalCredit: 5),
      ];

      final unitAvg = GradeCalculator.calculateUnitAverage(modules);
      expect(unitAvg, equals(15.5));
    });

    test('Empty module list returns 0', () {
      final modules = <ModuleGrade>[];
      final unitAvg = GradeCalculator.calculateUnitAverage(modules);
      expect(unitAvg, equals(0.0));
    });

    test('Module with zero coefficient', () {
      final modules = [
        ModuleGrade(code: 'M1', average: 15.0, coefficient: 0, originalCredit: 5),
        ModuleGrade(code: 'M2', average: 12.0, coefficient: 4, originalCredit: 7),
      ];

      final unitAvg = GradeCalculator.calculateUnitAverage(modules);
      // Only M2 counts: 12*4 / 4 = 12.0
      expect(unitAvg, equals(12.0));
    });
  });

  group('GradeCalculator - Semester Calculation', () {
    test('Calculate semester average with multiple units', () {
      final units = [
        UnitGrade(
          code: 'U1',
          average: 13.3,
          coefficient: 10,
          originalCredits: 18,
          modules: [],
        ),
        UnitGrade(
          code: 'U2',
          average: 12.5,
          coefficient: 7,
          originalCredits: 10,
          modules: [],
        ),
        UnitGrade(
          code: 'U3',
          average: 15.0,
          coefficient: 1,
          originalCredits: 2,
          modules: [],
        ),
      ];

      final semAvg = GradeCalculator.calculateSemesterAverage(units);

      // (13.3*10 + 12.5*7 + 15*1) / (10+7+1) = 235.5/18 = 13.083...
      expect(semAvg, closeTo(13.08, 0.01));
    });

    test('Semester average with single unit', () {
      final units = [
        UnitGrade(
          code: 'U1',
          average: 14.5,
          coefficient: 10,
          originalCredits: 18,
          modules: [],
        ),
      ];

      final semAvg = GradeCalculator.calculateSemesterAverage(units);
      expect(semAvg, equals(14.5));
    });

    test('Empty unit list returns 0', () {
      final units = <UnitGrade>[];
      final semAvg = GradeCalculator.calculateSemesterAverage(units);
      expect(semAvg, equals(0.0));
    });
  });

  group('GradeCalculator - Year Calculation', () {
    test('Calculate year average from two semesters', () {
      final yearAvg = GradeCalculator.calculateYearAverage(
        semester1Average: 13.08,
        semester1Coef: 18,
        semester2Average: 14.25,
        semester2Coef: 18,
      );

      // (13.08*18 + 14.25*18) / 36 = 13.665
      expect(yearAvg, closeTo(13.665, 0.01));
    });

    test('Year average with different semester coefficients', () {
      final yearAvg = GradeCalculator.calculateYearAverage(
        semester1Average: 12.0,
        semester1Coef: 15,
        semester2Average: 14.0,
        semester2Coef: 18,
      );

      // (12*15 + 14*18) / 33 = 432/33 = 13.09...
      expect(yearAvg, closeTo(13.09, 0.01));
    });

    test('Year average with zero coefficient returns 0', () {
      final yearAvg = GradeCalculator.calculateYearAverage(
        semester1Average: 12.0,
        semester1Coef: 0,
        semester2Average: 14.0,
        semester2Coef: 0,
      );

      expect(yearAvg, equals(0.0));
    });
  });

  group('GradeCalculator - Retake Logic', () {
    test('All averages below 10 requires retake', () {
      final needsRetake = GradeCalculator.needsRetake(
        moduleAverage: 9.5,
        unitAverage: 9.0,
        semesterAverage: 9.5,
        yearAverage: 9.8,
      );
      expect(needsRetake, isTrue);
    });

    test('Module below 10 but unit >= 10, no retake', () {
      final needsRetake = GradeCalculator.needsRetake(
        moduleAverage: 8.5,
        unitAverage: 10.5,
        semesterAverage: 9.5,
        yearAverage: 9.8,
      );
      expect(needsRetake, isFalse);
    });

    test('Module and unit below 10 but semester >= 10, no retake', () {
      final needsRetake = GradeCalculator.needsRetake(
        moduleAverage: 8.5,
        unitAverage: 9.0,
        semesterAverage: 10.2,
        yearAverage: 9.8,
      );
      expect(needsRetake, isFalse);
    });

    test('Only year average >= 10, no retake', () {
      final needsRetake = GradeCalculator.needsRetake(
        moduleAverage: 8.5,
        unitAverage: 9.0,
        semesterAverage: 9.5,
        yearAverage: 10.1,
      );
      expect(needsRetake, isFalse);
    });

    test('Module >= 10, no retake regardless of other averages', () {
      final needsRetake = GradeCalculator.needsRetake(
        moduleAverage: 10.5,
        unitAverage: 9.0,
        semesterAverage: 9.5,
        yearAverage: 9.8,
      );
      expect(needsRetake, isFalse);
    });

    test('All averages at exactly 10, no retake', () {
      final needsRetake = GradeCalculator.needsRetake(
        moduleAverage: 10.0,
        unitAverage: 10.0,
        semesterAverage: 10.0,
        yearAverage: 10.0,
      );
      expect(needsRetake, isFalse);
    });
  });

  group('GradeCalculator - Credit Acquisition', () {
    test('Year average >= 10 awards all 60 credits', () {
      final credits = GradeCalculator.calculateYearCredits(
        yearAverage: 12.5,
        semester1Credits: 25,
        semester2Credits: 28,
      );
      expect(credits, equals(60));
    });

    test('Year average < 10 sums semester credits', () {
      final credits = GradeCalculator.calculateYearCredits(
        yearAverage: 9.5,
        semester1Credits: 25,
        semester2Credits: 28,
      );
      expect(credits, equals(53));
    });

    test('Year average exactly 10 awards full credits', () {
      final credits = GradeCalculator.calculateYearCredits(
        yearAverage: 10.0,
        semester1Credits: 20,
        semester2Credits: 22,
      );
      expect(credits, equals(60));
    });

    test('Module credits with unit compensation', () {
      final modules = [
        ModuleGrade(code: 'M1', average: 9.5, coefficient: 3, originalCredit: 5),
        ModuleGrade(code: 'M2', average: 10.5, coefficient: 4, originalCredit: 7),
      ];

      final moduleCredits = GradeCalculator.calculateUnitCredits(
        modules: modules,
        unitAverage: 10.1,
        semesterAverage: 9.5,
        yearAverage: 9.8,
      );

      // Unit average >= 10, so both modules get credits
      expect(moduleCredits, equals(12)); // 5 + 7
    });

    test('Module credits with semester compensation', () {
      final modules = [
        ModuleGrade(code: 'M1', average: 9.5, coefficient: 3, originalCredit: 5),
        ModuleGrade(code: 'M2', average: 9.0, coefficient: 4, originalCredit: 7),
      ];

      final moduleCredits = GradeCalculator.calculateUnitCredits(
        modules: modules,
        unitAverage: 9.2,
        semesterAverage: 10.5,
        yearAverage: 9.8,
      );

      // Semester average >= 10, so both modules get credits
      expect(moduleCredits, equals(12));
    });

    test('Module credits with year compensation', () {
      final modules = [
        ModuleGrade(code: 'M1', average: 9.5, coefficient: 3, originalCredit: 5),
        ModuleGrade(code: 'M2', average: 9.0, coefficient: 4, originalCredit: 7),
      ];

      final moduleCredits = GradeCalculator.calculateUnitCredits(
        modules: modules,
        unitAverage: 9.2,
        semesterAverage: 9.5,
        yearAverage: 10.2,
      );

      // Year average >= 10, so both modules get credits
      expect(moduleCredits, equals(12));
    });

    test('Module credits without compensation', () {
      final modules = [
        ModuleGrade(code: 'M1', average: 9.5, coefficient: 3, originalCredit: 5),
        ModuleGrade(code: 'M2', average: 10.5, coefficient: 4, originalCredit: 7),
        ModuleGrade(code: 'M3', average: 8.0, coefficient: 2, originalCredit: 3),
      ];

      final moduleCredits = GradeCalculator.calculateUnitCredits(
        modules: modules,
        unitAverage: 9.2,
        semesterAverage: 9.5,
        yearAverage: 9.8,
      );

      // Only M2 has average >= 10, gets 7 credits
      expect(moduleCredits, equals(7));
    });
  });
}
