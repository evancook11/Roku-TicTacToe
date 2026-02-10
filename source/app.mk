BUILD_DIR = dist

ZIP_FILE = $(BUILD_DIR)/$(APPNAME).zip

.PHONY: install zip clean

zip: 
	@echo "Creating zip archive"
	@if [ -f "$(ZIP_FILE)" ]; then rm "$(ZIP_FILE)"; fi
	@zip -9 -r "$(ZIP_FILE)" . "$(ZIP_EXCLUDE)"
	@echo "Zip file created at $(ZIP_FILE)"


install: zip
	@echo "Deploying"
	@curl --user rokudev:$(DEVPASSWORD) \
		--digest --show-error --fail \
		-F "mysubmit=Install" \
		-F "archive=@$(ZIP_FILE)" \
		-F "passwd=" \
		http://$(ROKU_DEV_TARGET)/plugin_install
	@echo "Deployment Complete"



