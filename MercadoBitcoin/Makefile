.PHONY: setup clean

setup: 
	@echo "Removing old project files..."
	@rm -rf ~/Library/Developer/Xcode/DerivedData
	@rm -rf MercadoBitcoin.xcodeproj  # Remove o projeto Xcode existente
	@echo "Generating Xcode project with XcodeGen..."
	@xcodegen generate  # Gera o projeto Xcode com XcodeGen
	@echo "Setup complete."
	
clean:
	@echo "Cleaning up..."
	@rm -rf ~/Library/Developer/Xcode/DerivedData
	@rm -rf MercadoBitcoin.xcodeproj