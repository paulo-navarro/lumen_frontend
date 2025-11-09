
PHONY: help menu

help: ## Show this help message
	@echo "$(BLUE)Lumen Project - Available Commands$(NC)"
	@echo ""
	@awk 'BEGIN { \
		FS = ":.*##"; \
		printf "Usage: make $(BLUE)<target>$(NC)\n\nTargets:\n" \
	} \
	/^[a-zA-Z_-]+:.*?##/ { \
		printf "  $(GREEN)%-15s$(NC) %s\n", $$1, $$2 \
	}' \
	$(MAKEFILE_LIST)

menu: ## Interactive menu to select and run make targets
	@echo "$(BLUE)Lumen Project - Interactive Menu$(NC)"
	@echo ""
	@targets=$$(awk 'BEGIN { FS = ":.*##" } /^[a-zA-Z_-]+:.*?##/ { print $$1 }' $(MAKEFILE_LIST) | grep -v "menu"); \
	descriptions=$$(awk 'BEGIN { FS = ":.*##" } /^[a-zA-Z_-]+:.*?##/ { print $$2 }' $(MAKEFILE_LIST) | grep -v "Interactive menu"); \
	i=1; \
	echo "Available targets:"; \
	echo ""; \
	for target in $$targets; do \
		desc=$$(echo "$$descriptions" | sed -n "$${i}p"); \
		printf "  $(GREEN)%2d)$(NC) %-15s %s\n" $$i "$$target" "$$desc"; \
		i=$$((i + 1)); \
	done; \
	echo ""; \
	printf "  $(GREEN) ?)$(NC) Exit\n"; \
	echo ""; \
	printf "Select a target (0-$$((i-1))): "; \
	read choice; \
	echo ""; \
	if echo "$$choice" | grep -q '^[0-9]\+$$' && [ "$$choice" -ge 1 ] && [ "$$choice" -lt "$$i" ]; then \
		selected_target=$$(echo "$$targets" | sed -n "$${choice}p"); \
		echo "$(BLUE)Running: make $$selected_target$(NC)"; \
		echo ""; \
		$(MAKE) $$selected_target; \
	else \
		echo "Goodbye!"; \
		exit 0; \
	fi
