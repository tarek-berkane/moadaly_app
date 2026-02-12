# Variables for easy adjustments
INPUT_DIR=assets/json/items
OUTPUT_DIR=assets/json/metadata

.PHONY: clean pub_get run preprocess release_apk

clean:
	@echo "Cleaning project binaries..."
	flutter clean

pub_get:
	@echo "Fetching dependencies..."
	flutter pub get

# Logic for generating *.g.dart files
br:
	@echo "Running build_runner to generate code..."
	dart run build_runner build --delete-conflicting-outputs

	
run:
	flutter run

run_release:
	flutter run --release

preprocess:
	@echo "Generating metadata from $(INPUT_DIR)..."
	dart bin/main.dart -i $(INPUT_DIR) -o $(OUTPUT_DIR)

# Combined command for a fresh production build
release_apk: clean pub_get preprocess
	@echo "Building optimized Release APK..."
	flutter build apk --release