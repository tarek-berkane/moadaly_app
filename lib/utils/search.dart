import 'package:moadaly/models/academic_program_model.dart';

class SearchIndexItem {
  final AcademicProgramModel original;

  // Separate normalized fields for individual scoring
  final String abbreviationToken;
  final String fullNameToken;
  final String specializationToken;
  final String academicCycleToken;

  // Word lists for more granular matching
  final List<String> fullNameWords;
  final List<String> specializationWords;
  final List<String> academicCycleWords;

  SearchIndexItem({
    required this.original,
    required this.abbreviationToken,
    required this.fullNameToken,
    required this.specializationToken,
    required this.academicCycleToken,
    required this.fullNameWords,
    required this.specializationWords,
    required this.academicCycleWords,
  });
}

class AcademicSearchEngine {
  List<SearchIndexItem> _index = [];

  /// Run this once when your app starts or when data is loaded
  void buildIndex(List<AcademicProgramModel> programList) {
    _index = programList.map((item) {
      final fullNameNormalized = _normalize(item.fullName);
      final specializationNormalized = _normalize(item.specializationBranch);
      final academicCycleNormalized = _normalize(item.academicCycle.name);

      return SearchIndexItem(
        original: item,
        abbreviationToken: _normalize(item.abbreviation),
        fullNameToken: fullNameNormalized,
        specializationToken: specializationNormalized,
        academicCycleToken: academicCycleNormalized,
        fullNameWords: _splitIntoWords(fullNameNormalized),
        specializationWords: _splitIntoWords(specializationNormalized),
        academicCycleWords: _splitIntoWords(academicCycleNormalized),
      );
    }).toList();
  }

  /// The search logic with word-based scoring
  List<AcademicProgramModel> search(String query) {
    final cleanQuery = _normalize(query);
    if (cleanQuery.isEmpty) return [];

    // Split query into words
    final queryWords = _splitIntoWords(cleanQuery);

    // Calculate scores based on the pre-built index
    var matches = _index
        .map((indexedItem) {
          double score = 0;

          // For each word in the query, check all fields
          for (final queryWord in queryWords) {
            // Priority 1: Abbreviation (highest weight)
            if (indexedItem.abbreviationToken == queryWord) {
              score += 100; // Exact match
            } else if (indexedItem.abbreviationToken.contains(queryWord)) {
              score += 50; // Partial match
            }

            // Priority 2: Full Name
            if (indexedItem.fullNameToken == queryWord) {
              score += 80; // Exact match on whole field
            } else if (indexedItem.fullNameWords.contains(queryWord)) {
              score += 60; // Exact word match
            } else if (indexedItem.fullNameToken.contains(queryWord)) {
              score += 30; // Partial match
            }

            // Priority 3: Specialization Branch
            if (indexedItem.specializationToken == queryWord) {
              score += 70; // Exact match on whole field
            } else if (indexedItem.specializationWords.contains(queryWord)) {
              score += 50; // Exact word match
            } else if (indexedItem.specializationToken.contains(queryWord)) {
              score += 25; // Partial match
            }

            // Priority 4: Academic Cycle
            if (indexedItem.academicCycleToken == queryWord) {
              score += 60; // Exact match on whole field
            } else if (indexedItem.academicCycleWords.contains(queryWord)) {
              score += 40; // Exact word match
            } else if (indexedItem.academicCycleToken.contains(queryWord)) {
              score += 20; // Partial match
            }
          }

          return {'data': indexedItem.original, 'score': score};
        })
        .where((result) => (result['score'] as double) > 0)
        .toList();

    // Sort by highest score first
    matches.sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));

    return matches.map((m) => m['data'] as AcademicProgramModel).toList();
  }

  /// Split text into individual words
  List<String> _splitIntoWords(String text) {
    return text
        .split(RegExp(r'\s+')) // Split on whitespace
        .where((word) => word.isNotEmpty)
        .toList();
  }

  /// Normalize text: lowercase + remove accents
  String _normalize(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[éèêë]'), 'e')
        .replaceAll(RegExp(r'[àâä]'), 'a')
        .replaceAll(RegExp(r'[îï]'), 'i')
        .replaceAll(RegExp(r'[ôö]'), 'o')
        .replaceAll(RegExp(r'[ùûü]'), 'u')
        .replaceAll(RegExp(r'[ç]'), 'c')
        .replaceAll(RegExp(r'[’]'), '\'')
        .trim();
  }
}
