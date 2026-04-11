BUILD_DIR=Build
DERIVED_DATA=$(BUILD_DIR)/DerivedData

framework:
	rm -rf $(BUILD_DIR)
	xcodebuild \
		-scheme UnityVideoCreator \
		-configuration Release \
		-destination "generic/platform=iOS" \
		-derivedDataPath $(DERIVED_DATA) \
		BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
		SKIP_INSTALL=NO \
		build

lint:
	xcrun --sdk macosx \
		swift run --package-path ./tools swiftlint \
		--config tools/.swiftlint.yml \
		autocorrect --format
	xcrun --sdk macosx \
		swift run --package-path ./tools swiftlint \
		--config tools/.swiftlint.ymlß