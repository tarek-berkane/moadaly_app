import 'package:moadaly/models/academic_program_model.dart';

class SearchIndexItem {
  final AcademicProgramModel original;
  // This is the "secret sauce" - pre-normalized data for fast lookup
  final String searchToken;
  final String nameToken;

  SearchIndexItem({required this.original, required this.searchToken, required this.nameToken});
}

class AcademicSearchEngine {
  List<SearchIndexItem> _index = [];

  /// Run this once when your app starts or when data is loaded
  void buildIndex(List<AcademicProgramModel> programList) {
    _index = programList.map((item) {
      // We pre-normalize and combine fields into one searchable "token"
      String combinedFields = "${item.fullName} ${item.specializationBranch} ${item.academicCycle.name}";

      return SearchIndexItem(
        original: item,
        // nameToken is separate to give it higher priority in results
        nameToken: item.abbreviation,
        searchToken: _normalize(combinedFields),
      );
    }).toList();
  }

  /// The search logic now only has to normalize the user's query
  List<AcademicProgramModel> search(String query) {
    final cleanQuery = _normalize(query);
    if (cleanQuery.isEmpty) return [];

    // Calculate scores based on the pre-built index
    var matches = _index
        .map((indexedItem) {
          double score = 0;

          // Priority 1: Exact Match on Name/Code (e.g., "L1Info")
          if (indexedItem.nameToken == cleanQuery) {
            score += 100;
          } else if (indexedItem.nameToken.contains(cleanQuery)) {
            score += 50;
          }

          // Priority 2: Substring matches in fullname/branch
          if (indexedItem.searchToken.contains(cleanQuery)) {
            score += 30;
          }

          return {'data': indexedItem.original, 'score': score};
        })
        .where((result) => (result['score'] as double) > 0)
        .toList();

    // Sort by highest score first
    matches.sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));

    return matches.map((m) => m['data'] as AcademicProgramModel).toList();
  }

  /// Descriptive helper to remove accents and case sensitivity
  String _normalize(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[éèêë]'), 'e')
        .replaceAll(RegExp(r'[àâä]'), 'a')
        .replaceAll(RegExp(r'[îï]'), 'i')
        .replaceAll(RegExp(r'[ôö]'), 'o')
        .trim();
  }
}
