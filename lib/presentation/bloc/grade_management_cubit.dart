import 'package:flutter/material.dart';
//
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
//
import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/models/academic_program_data_model.dart';
import 'package:moadaly/utils/grade_calculator.dart';
import 'package:moadaly/utils/logger.dart';

/// Cubit to manage grade state and calculations
class GradeManagementCubit extends Cubit<GradeState> {
  GradeManagementCubit({
    required this.programData,
    required this.programCode,
    required this.programRepo,
  }) : super(GradeState.initial()) {
    _loadGrades();
  }

  final String programCode;
  final ProgramRepo programRepo;
  final AcademicProgramDataModel programData;
  final _formKey = GlobalKey<FormBuilderState>();

  GlobalKey<FormBuilderState> get formKey => _formKey;

  /// Load saved grades from SharedPreferences
  Future<void> _loadGrades() async {
    try {
      final localGrades = await programRepo.loadGrade(programCode);

      if (localGrades != null) {
        final semester1Grades = Map<String, Map<String, double>>.from(
          (localGrades['semester1'] as Map).map(
            (key, value) => MapEntry(key, Map<String, double>.from(value)),
          ),
        );
        final semester2Grades = Map<String, Map<String, double>>.from(
          (localGrades['semester2'] as Map).map(
            (key, value) => MapEntry(key, Map<String, double>.from(value)),
          ),
        );

        emit(
          state.copyWith(
            semester1Grades: semester1Grades,
            semester2Grades: semester2Grades,
            isLoaded: true,
          ),
        );

        _recalculate();
      } else {
        emit(state.copyWith(isLoaded: true));
      }
    } catch (error, stackTrace) {
      emit(state.copyWith(isLoaded: true));
      addError(error, stackTrace);
    }
  }

  /// Save grades to SharedPreferences
  Future<void> saveGrades() async {
    try {
      final data = {
        'semester1': state.semester1Grades,
        'semester2': state.semester2Grades,
        'lastUpdated': DateTime.now().toIso8601String(),
      };
      await programRepo.saveGrade(programCode, data);
    } catch (error, stackTrace) {
      addError(error, stackTrace);
    }
  }

  /// Update a grade value
  void updateGrade({
    required String semesterKey,
    required String moduleCode,
    required String gradeType,
    required double? value,
  }) {
    logger.t("$semesterKey, $moduleCode, $gradeType, $value");

    final grades = semesterKey == 'semester1'
        ? Map<String, Map<String, double>>.from(state.semester1Grades)
        : Map<String, Map<String, double>>.from(state.semester2Grades);

    if (!grades.containsKey(moduleCode)) {
      grades[moduleCode] = {};
    }

    if (value == null) {
      grades[moduleCode]!.remove(gradeType);
    } else {
      grades[moduleCode]![gradeType] = value;
    }

    if (semesterKey == 'semester1') {
      emit(state.copyWith(semester1Grades: grades));
    } else {
      emit(state.copyWith(semester2Grades: grades));
    }

    _recalculate();
    saveGrades();
  }

  /// Recalculate all averages and credits
  void _recalculate() {
    final result = GradeCalculator.calculateYear(
      program: programData,
      semester1Grades: state.semester1Grades,
      semester2Grades: state.semester2Grades,
    );

    emit(state.copyWith(yearResult: result));
  }
}

/// State for grade management
class GradeState {
  final Map<String, Map<String, double>> semester1Grades;
  final Map<String, Map<String, double>> semester2Grades;
  final YearResult? yearResult;
  final bool isLoaded;

  GradeState({
    required this.semester1Grades,
    required this.semester2Grades,
    this.yearResult,
    required this.isLoaded,
  });

  factory GradeState.initial() => GradeState(
    semester1Grades: {},
    semester2Grades: {},
    yearResult: null,
    isLoaded: false,
  );

  GradeState copyWith({
    Map<String, Map<String, double>>? semester1Grades,
    Map<String, Map<String, double>>? semester2Grades,
    YearResult? yearResult,
    bool? isLoaded,
  }) => GradeState(
    semester1Grades: semester1Grades ?? this.semester1Grades,
    semester2Grades: semester2Grades ?? this.semester2Grades,
    yearResult: yearResult ?? this.yearResult,
    isLoaded: isLoaded ?? this.isLoaded,
  );
}
