.PHONY: help generate xcode start api install create-module tests clean

help:
	@echo "\033[1;37m💡 Available commands:\033[0m"
	@echo ""
	@echo "\033[1;36m📋 Project Commands:\033[0m"
	@echo "  \033[1;32mmake start\033[0m         🚀 Generate iOS project and open Xcode"
	@echo "  \033[1;32mmake generate\033[0m      🛠️  Generate Xcode project using Tuist"
	@echo "  \033[1;32mmake xcode\033[0m        🧑‍💻 Open project in Xcode"
	@echo "  \033[1;32mmake clean\033[0m        🧹 Clean derived data and temporary files"
	@echo ""
	@echo "\033[1;36m🔧 Development Commands:\033[0m"
	@echo "  \033[1;32mmake create-module\033[0m 📦 Create a new module with basic structure"
	@echo "  \033[1;32mmake api\033[0m          ⚡️ Start the FurnitureStoreAPI server"
	@echo "  \033[1;32mmake tests\033[0m         🧪 Run all tests for iOS project"
	@echo ""

generate:
	@echo "\033[0;36m🚀 Closing Xcode...\033[0m"
	@killall Xcode | true
	@echo "\033[0;36m🚀 Generating iOS project with Tuist...\033[0m"
	@cd FurnitureStore && tuist generate
	@echo "\033[0;36m✅ Project generated!\033[0m"

xcode:
	@echo "\033[0;36m🧑‍💻 Opening project in Xcode...\033[0m"
	@open FurnitureStore/FurnitureStore.xcworkspace
	@echo "\033[0;36m🎉 Xcode is open! Have fun! 🤩\033[0m"

start: generate xcode

api:
	@echo "\033[0;36m⚡️ Starting FurnitureStoreAPI...\033[0m"
	@cd FurnitureStoreAPI && swift run

create-module:
	@read -p "Enter module name: " name; \
	echo "\033[0;36m🚀 Creating new module u$$name...\033[0m"; \
	mkdir -p "FurnitureStore/Modules/u$$name/Implementation/Sources" "FurnitureStore/Modules/u$$name/Implementation/Tests" "FurnitureStore/Modules/u$$name/Interface/Sources"; \
	touch "FurnitureStore/Modules/u$$name/Implementation/Sources/.keep" "FurnitureStore/Modules/u$$name/Implementation/Tests/.keep" "FurnitureStore/Modules/u$$name/Interface/Sources/.keep"; \
	sed "s/_Name_/$$name/g" scripts/package_template.swift > "FurnitureStore/Modules/u$$name/Project.swift"; \
	echo "case $$name" >> FurnitureStore/Tuist/ProjectDescriptionHelpers/FeatureList.swift; \
	echo "\033[0;36m✅ Module u$$name created successfully!\033[0m"

install:
	@echo "\033[0;36m📦 Installing dependencies...\033[0m"
	@brew install vapor
	@brew tap tuist/tuist
	@brew install --formula tuist
	@echo "\033[0;36m✅ Dependencies installed!\033[0m"

tests:
	@echo "🧪 Running tests..."
	@cd FurnitureStore && tuist test --device "iPhone 16 Pro" --os 18.1

clean:
	@echo "\033[0;36m🧹 Cleaning up...\033[0m"
	@cd FurnitureStore && tuist clean
	@echo "\033[0;36m✅ Clean up complete!\033[0m"