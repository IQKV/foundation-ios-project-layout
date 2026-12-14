# Swift tooling for AppName. Requires macOS with Xcode 26.
# Node tooling (git hooks, commitlint, releases) is defined in package.json.

APP := AppName
PROJECT := $(APP).xcodeproj
DESTINATION ?= generic/platform=iOS Simulator
TEST_DESTINATION ?= platform=iOS Simulator,name=iPhone 17

.PHONY: generate lint format build test clean

generate: ## Generate $(PROJECT) from project.yml
	xcodegen generate

lint: ## Fail on SwiftLint and SwiftFormat violations (as CI does)
	swiftlint lint --strict $(APP)
	swiftformat --lint $(APP)

format: ## Apply SwiftFormat
	swiftformat $(APP)

build: generate ## Compile for the iOS Simulator
	xcodebuild -project $(PROJECT) -scheme $(APP) \
		-destination '$(DESTINATION)' CODE_SIGNING_ALLOWED=NO build

test: generate ## Run unit and UI tests on the iOS Simulator
	xcodebuild -project $(PROJECT) -scheme $(APP) \
		-destination '$(TEST_DESTINATION)' CODE_SIGNING_ALLOWED=NO test

clean: ## Remove the generated project and build output
	rm -rf $(PROJECT) build
