import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:moadaly/data/data_source/local_api.dart';
import 'package:moadaly/models/academic_program_data_model.dart';
import 'package:moadaly/models/academic_program_model.dart';
import 'package:moadaly/utils/conf.dart';

class ProgramRepo {
  ProgramRepo({required this.localApi});

  final LocalApi localApi;

  Future<List<AcademicProgramModel>> getAcademicMetadataList() async {
    var rawData = await rootBundle.loadString(METADATA_FILE_PATH);
    var data = List<Map<String, dynamic>>.from(jsonDecode(rawData));
    return AcademicProgramModel.fromJsonList(data);
  }

  Future<AcademicProgramDataModel> getAcademicProgramData(String path) async {
    var rawData = await rootBundle.loadString(path);
    var data = Map<String, dynamic>.from(jsonDecode(rawData));
    return AcademicProgramDataModel.fromJson(data);
  }

  Future<void> saveGrade(String programCode, Map<String, dynamic> data) async {
    localApi.saveGrade(programCode, data);
  }

  Future<Map<String, dynamic>?> loadGrade(String programCode) async {
    return await localApi.loadGrade(programCode);
  }

  Future<void> clearGrade(String programCode) async {
    await localApi.clearGrade(programCode);
  }
}
