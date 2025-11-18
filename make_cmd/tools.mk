PHONY: lint

lint: ## Run ESLint
	@echo "$(BLUE)Running ESLint...$(NC)"
	docker exec -it lumen-dev npm run lint