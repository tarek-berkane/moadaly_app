import 'dart:io';
import 'dart:convert';
import 'package:args/args.dart';

void main(List<String> arguments) {
  final parser = _prepareArgParser();

  try {
    final result = parser.parse(arguments);

    // 1. Immediate check for the help flag
    if (result['help'] as bool) {
      _displayUsage(parser);
      return;
    }

    final inputDir = result['input-directory'] as String;
    final outputDir = result['output-directory'] as String;

    _processData(inputDir, outputDir);
  } on FormatException catch (e) {
    stderr.writeln('Error: ${e.message}');
    exit(64); // Standard exit code for command line usage error
  } catch (e) {
    stderr.writeln('Error: $e');
    exit(1);
  }
}

ArgParser _prepareArgParser() {
  final parser = ArgParser();

  parser.addFlag(
    'help',
    abbr: 'h',
    negatable: false,
    help: 'Show usage information.',
  );

  parser.addOption(
    'input-directory',
    abbr: 'i',
    mandatory: true,
    help: 'The source directory where JSON data files are located.',
  );

  parser.addOption(
    'output-directory',
    abbr: 'o',
    mandatory: true,
    help: 'The destination directory where metadata.json will be saved.',
  );

  return parser;
}

void _displayUsage(ArgParser parser) {
  print('\n--- Moadaly Preprocess CLI ---');
  print('Generate metadata.json from JSON curriculum files.\n');
  print(parser.usage);
  print('\nExample:');
  print('  dart bin/main.dart -i assets/json/items -o assets/json/metadata');
}

void _processData(String inputPath, String outputPath) async {
  print('=== Moadaly Preprocess ===');
  print('Reading from: $inputPath');
  print('Writing to:   $outputPath');
  print('');

  // Validate input directory
  final inputDir = Directory(inputPath);
  if (!await inputDir.exists()) {
    stderr.writeln('Error: Input directory does not exist: $inputPath');
    exit(1);
  }

  // Create output directory if it doesn't exist
  final outputDir = Directory(outputPath);
  if (!await outputDir.exists()) {
    print('Creating output directory: $outputPath');
    await outputDir.create(recursive: true);
  }

  // Read all JSON files
  print('Scanning for JSON files...');
  final jsonFiles = await _getJsonFiles(inputDir);

  if (jsonFiles.isEmpty) {
    stderr.writeln('Warning: No JSON files found in $inputPath');
    exit(0);
  }

  print('Found ${jsonFiles.length} JSON files');

  // Parse and extract metadata
  print('Processing files...');
  final metadata = <Map<String, dynamic>>[];

  for (final file in jsonFiles) {
    try {
      final content = await file.readAsString();
      final jsonData = json.decode(content) as Map<String, dynamic>;

      // Extract required fields
      final item = {
        'name': jsonData['name'] ?? '',
        'fullname': jsonData['fullname'] ?? '',
        'domain': jsonData['domain'] ?? '',
        'startdate': jsonData['startdate'] ?? '',
        'expired': jsonData['expired'] ?? '',
        'cycle': jsonData['cycle'] ?? '',
        'level': jsonData['level'] ?? '',
        'branch': jsonData['branch'] ?? '',
        'universities': jsonData['universities'] ?? [],
        'path': file.path.replaceAll(r'\', '/'), // force linux path schema
      };

      metadata.add(item);
      print('Processed: ${file.path.split(Platform.pathSeparator).last}');
    } catch (e) {
      stderr.writeln('Error processing ${file.path}: $e');
    }
  }

  // Sort metadata
  print('');
  print('Sorting metadata...');
  _sortMetadata(metadata);

  // Write metadata.json
  final outputFile = File('$outputPath${Platform.pathSeparator}metadata.json');
  final jsonOutput = JsonEncoder.withIndent('   ').convert(metadata);
  await outputFile.writeAsString(jsonOutput);

  print('');
  print('Success: Generated metadata.json with ${metadata.length} items');
  print('Output: ${outputFile.path}');
}

Future<List<File>> _getJsonFiles(Directory dir) async {
  final jsonFiles = <File>[];

  await for (final entity in dir.list()) {
    if (entity is File && entity.path.toLowerCase().endsWith('.json')) {
      jsonFiles.add(entity);
    }
  }

  return jsonFiles;
}

void _sortMetadata(List<Map<String, dynamic>> metadata) {
  metadata.sort((a, b) {
    // 1. Sort by domain
    final domainCompare = (a['domain'] as String).compareTo(b['domain'] as String);
    if (domainCompare != 0) return domainCompare;

    // 2. Sort by branch
    final branchCompare = (a['branch'] as String).compareTo(b['branch'] as String);
    if (branchCompare != 0) return branchCompare;

    // 3. Sort by cycle (licence, master, etc.)
    final cycleCompare = _compareCycle(a['cycle'] as String, b['cycle'] as String);
    if (cycleCompare != 0) return cycleCompare;

    // 4. Sort by level (numeric comparison)
    final levelCompare = _compareLevel(a['level'], b['level']);
    if (levelCompare != 0) return levelCompare;

    // 5. Sort by startdate (descending - most recent first)
    final startdateCompare = (b['startdate'] as String).compareTo(a['startdate'] as String);
    return startdateCompare;
  });
}

int _compareCycle(String cycle1, String cycle2) {
  const cycleOrder = {
    'licence': 1,
    'master': 2,
    'doctorat': 3,
  };

  final order1 = cycleOrder[cycle1.toLowerCase()] ?? 99;
  final order2 = cycleOrder[cycle2.toLowerCase()] ?? 99;

  return order1.compareTo(order2);
}

int _compareLevel(dynamic level1, dynamic level2) {
  // Convert to int for comparison
  int? l1 = level1 is int ? level1 : int.tryParse(level1.toString());
  int? l2 = level2 is int ? level2 : int.tryParse(level2.toString());

  if (l1 == null && l2 == null) return 0;
  if (l1 == null) return 1;
  if (l2 == null) return -1;

  return l1.compareTo(l2);
}
