import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:moadaly/data/repositories/program_repo.dart';
import 'package:moadaly/presentation/bloc/grade_management_cubit.dart';
import 'package:moadaly/models/academic_program_data_model.dart';
import 'package:moadaly/utils/extensions.dart';
import 'package:moadaly/utils/grade_calculator.dart';
import 'package:moadaly/utils/logger.dart';

/// Main table builder widget
class ProgramTableBuilder extends StatelessWidget {
  const ProgramTableBuilder({
    required this.programData,
    required this.programCode,
    super.key,
  });

  final AcademicProgramDataModel programData;
  final String programCode;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GradeManagementCubit(
        programData: programData,
        programCode: programCode,
        programRepo: context.read<ProgramRepo>(),
      ),
      child: BlocBuilder<GradeManagementCubit, GradeState>(
        builder: (context, state) {
          if (!state.isLoaded) {
            return const Center(child: CircularProgressIndicator());
          }

          return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: FormBuilder(
              key: context.read<GradeManagementCubit>().formKey,
              child: ListView(
                padding: const EdgeInsets.only(bottom: 10),
                children: [
                  _buildSemesterSection(
                    context,
                    semester: programData.semester1!,
                    semesterKey: 'semester1',
                    semesterResult: state.yearResult?.semester1,
                    title: 'SEMESTER 1',
                  ),
                  const SizedBox(height: 20),
                  _buildSemesterSection(
                    context,
                    semester: programData.semester2!,
                    semesterKey: 'semester2',
                    semesterResult: state.yearResult?.semester2,
                    title: 'SEMESTER 2',
                  ),
                  const SizedBox(height: 20),
                  _buildYearSummary(context, state.yearResult),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSemesterSection(
    BuildContext context, {
    required Semester semester,
    required String semesterKey,
    required SemesterResult? semesterResult,
    required String title,
  }) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        _buildSectionTitle(title),
        _buildSemesterTable(
          context,
          semester: semester,
          semesterKey: semesterKey,
          semesterResult: semesterResult,
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const .symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(color: Colors.grey[800]),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSemesterTable(
    BuildContext context, {
    required Semester semester,
    required String semesterKey,
    required SemesterResult? semesterResult,
  }) {
    return Table(
      border: TableBorder.all(color: Colors.grey[700]!),
      columnWidths: const {
        0: FlexColumnWidth(0.6),
        1: FixedColumnWidth(43),
        2: FixedColumnWidth(43),
        3: FlexColumnWidth(0.4),
        4: FixedColumnWidth(63),
        5: FixedColumnWidth(43),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        _buildTableHeader(),
        ...semester.units?.expand((unit) {
              final unitGrade = semesterResult?.units.firstWhere(
                (u) => u.code == unit.code,
                orElse: () => UnitGrade(
                  code: '',
                  average: 0,
                  coefficient: 0,
                  originalCredits: 0,
                  modules: [],
                ),
              );
              return _buildUnitRows(
                context,
                unit: unit,
                semesterKey: semesterKey,
                unitGrade: unitGrade,
              );
            }) ??
            [],
        _buildSemesterSummaryRow(semester, semesterResult),
      ],
    );
  }

  TableRow _buildTableHeader() {
    return TableRow(
      decoration: BoxDecoration(color: Colors.grey[700]),
      children: [
        _buildHeaderCell('Module'),
        _buildHeaderCell('Coef'),
        _buildHeaderCell('Cred'),
        _buildHeaderCell('Grades'),
        _buildHeaderCell('Average'),
        _buildHeaderCell('Cred'),
      ],
    );
  }

  Widget _buildHeaderCell(String text) {
    return Container(
      height: 40,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(4),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  List<TableRow> _buildUnitRows(
    BuildContext context, {
    required TeachingUnit unit,
    required String semesterKey,
    required UnitGrade? unitGrade,
  }) {
    final rows = <TableRow>[];

    // Module rows
    for (var i = 0; i < (unit.modules?.length ?? 0); i++) {
      final module = unit.modules![i];
      final moduleGrade = unitGrade?.modules.firstWhere(
        (m) => m.code == module.code,
        orElse: () => ModuleGrade(
          code: '',
          average: 0,
          coefficient: 0,
          originalCredit: 0,
        ),
      );

      rows.add(
        _buildModuleRow(
          context,
          module: module,
          semesterKey: semesterKey,
          moduleGrade: moduleGrade,
        ),
      );
    }

    // Unit summary row
    rows.add(_buildUnitSummaryRow(unit, unitGrade));

    return rows;
  }

  TableRow _buildModuleRow(
    BuildContext context, {
    required CourseModule module,
    required String semesterKey,
    required ModuleGrade? moduleGrade,
  }) {
    return TableRow(
      decoration: const BoxDecoration(color: Colors.white10),
      children: [
        _buildModuleNameCell(module.title ?? ''),
        _buildTextCell(module.coefficient?.toString() ?? '0'),
        _buildTextCell(module.credit?.toString() ?? '0'),
        _buildGradeInputCell(
          context,
          module: module,
          semesterKey: semesterKey,
        ),
        _buildTextCell(
          moduleGrade?.average.toStringAsFixed(2) ?? '0.00',
          bold: true,
        ),
        _buildTextCell(
          moduleGrade?.obtainedCredits.toString() ?? '0',
          bold: true,
        ),
      ],
    );
  }

  Widget _buildModuleNameCell(String text) {
    return Container(
      alignment: .centerLeft,
      constraints: const BoxConstraints(minHeight: 60),
      padding: const .symmetric(vertical: 4, horizontal: 8),
      child: Text(text.trim(), style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _buildTextCell(String text, {bool bold = false}) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildGradeInputCell(
    BuildContext context, {
    required CourseModule module,
    required String semesterKey,
  }) {
    final cubit = context.read<GradeManagementCubit>();
    final grades = semesterKey == 'semester1' ? cubit.state.semester1Grades : cubit.state.semester2Grades;
    final moduleGrades = grades[module.code] ?? {};

    logger.d(module.toJson());
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if ((module.weightTp ?? 0) > 0)
            _buildGradeInput(
              context,
              label: 'TP',
              fieldName: '${semesterKey}_${module.code}_tp',
              initialValue: moduleGrades['tp'],
              onChanged: (value) => cubit.updateGrade(
                semesterKey: semesterKey,
                moduleCode: module.code!,
                gradeType: 'tp',
                value: value,
              ),
            ),
          if ((module.weightTd ?? 0) > 0)
            _buildGradeInput(
              context,
              label: 'TD',
              fieldName: '${semesterKey}_${module.code}_td',
              initialValue: moduleGrades['td'],
              onChanged: (value) => cubit.updateGrade(
                semesterKey: semesterKey,
                moduleCode: module.code!,
                gradeType: 'td',
                value: value,
              ),
            ),
          _buildGradeInput(
            context,
            label: 'Exam',
            fieldName: '${semesterKey}_${module.code}_exam',
            initialValue: moduleGrades['exam'],
            onChanged: (value) => cubit.updateGrade(
              semesterKey: semesterKey,
              moduleCode: module.code!,
              gradeType: 'exam',
              value: value,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradeInput(
    BuildContext context, {
    required String label,
    required String fieldName,
    required double? initialValue,
    required Function(double?) onChanged,
  }) {
    return Padding(
      padding: const .symmetric(vertical: 3),
      child: FormBuilderTextField(
        name: fieldName,
        textAlign: .center,
        initialValue: initialValue?.toString() ?? '',
        keyboardType: const .numberWithOptions(),
        style: const TextStyle(fontSize: 11),
        autovalidateMode: .onUserInteraction,
        decoration: InputDecoration(
          isDense: true,
          label: Text(label, style: context.tt.labelSmall),
          contentPadding: const .symmetric(horizontal: 4, vertical: 10),
          border: OutlineInputBorder(borderRadius: .circular(4)),
          hintText: '0-20',
          hintStyle: TextStyle(fontSize: 9, color: Colors.grey[600]),
          errorStyle: TextStyle(fontSize: 0),
        ),
        onChanged: (value) {
          if (value == null || value.isEmpty) {
            onChanged(null);
          } else {
            final parsed = double.tryParse(value);
            if (parsed != null && parsed >= 0 && parsed <= 20) {
              onChanged(parsed);
            }
          }
        },
        validator: (value) {
          if (value != null && value.isNotEmpty) {
            final parsed = double.tryParse(value);
            if (parsed == null || parsed < 0 || parsed > 20) {
              return "";
            }
          }
          return null;
        },
      ),
    );
  }

  TableRow _buildUnitSummaryRow(
    TeachingUnit unit,
    UnitGrade? unitGrade,
  ) {
    return TableRow(
      decoration: BoxDecoration(color: Colors.grey[300]),
      children: [
        Container(
          height: 35,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'Unit ${unit.title ?? ''}',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
        _buildTextCell(
          unit.coefficient?.toString() ?? '0',
          bold: true,
        ),
        _buildTextCell(
          unit.originalCredits?.toString() ?? '0',
          bold: true,
        ),
        Container(),
        _buildTextCell(
          unitGrade?.average.toStringAsFixed(2) ?? '0.00',
          bold: true,
        ),
        _buildTextCell(
          unitGrade?.obtainedCredits.toString() ?? '0',
          bold: true,
        ),
      ],
    );
  }

  TableRow _buildSemesterSummaryRow(
    Semester semester,
    SemesterResult? semesterResult,
  ) {
    return TableRow(
      decoration: const BoxDecoration(color: Colors.white12),
      children: [
        Container(
          height: 40,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            semester.name ?? 'Semester',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        _buildTextCell(
          semester.coefficient?.toString() ?? '0',
          bold: true,
        ),
        _buildTextCell(
          semester.originalCredits?.toString() ?? '0',
          bold: true,
        ),
        Container(),
        _buildTextCell(
          semesterResult?.average.toStringAsFixed(2) ?? '0.00',
          bold: true,
        ),
        _buildTextCell(
          semesterResult?.credits.toString() ?? '0',
          bold: true,
        ),
      ],
    );
  }

  Widget _buildYearSummary(BuildContext context, YearResult? yearResult) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[700]!),
        // borderRadius: BorderRadius.circular(8),
      ),
      child: Table(
        border: TableBorder.symmetric(
          inside: BorderSide(color: Colors.grey[700]!),
        ),
        columnWidths: const {
          0: FlexColumnWidth(0.5),
          1: FlexColumnWidth(0.25),
          2: FlexColumnWidth(0.25),
        },
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: [
          TableRow(
            decoration: BoxDecoration(
              color: Colors.grey[700],
              // borderRadius: const BorderRadius.only(
              //   topLeft: Radius.circular(8),
              //   topRight: Radius.circular(8),
              // ),
            ),

            children: [
              _buildHeaderCell('Semester/Year'),
              _buildHeaderCell('Average'),
              _buildHeaderCell('Credits'),
            ],
          ),
          _buildYearSummaryRow(
            'Semester 1',
            yearResult?.semester1.average ?? 0,
            yearResult?.semester1.credits ?? 0,
          ),
          _buildYearSummaryRow(
            'Semester 2',
            yearResult?.semester2.average ?? 0,
            yearResult?.semester2.credits ?? 0,
          ),
          _buildYearSummaryRow(
            'Year',
            yearResult?.yearAverage ?? 0,
            yearResult?.yearCredits ?? 0,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  TableRow _buildYearSummaryRow(
    String label,
    double average,
    int credits, {
    bool isTotal = false,
  }) {
    return TableRow(
      decoration: BoxDecoration(
        color: isTotal ? Colors.grey[800] : Colors.white12,
      ),
      children: [
        Container(
          height: 40,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.white : null,
            ),
          ),
        ),
        Container(
          alignment: Alignment.center,
          child: Text(
            average.toStringAsFixed(2),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isTotal ? Colors.white : null,
            ),
          ),
        ),
        Container(
          alignment: Alignment.center,
          child: Text(
            credits.toString(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isTotal ? Colors.white : null,
            ),
          ),
        ),
      ],
    );
  }
}
