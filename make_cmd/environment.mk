.PHONY: dev dev-detached dev-logs dev-shell prod prod-detached stop build clean

dev: ## Start development server and stay attached
	@echo "$(BLUE)Starting development server (attached)...$(NC)"
	make stop
	docker compose --profile dev up

dev-detached: ## Start development server
	@echo "$(BLUE)Starting development server...$(NC)"
	docker compose --profile dev up -d

dev-logs: ## Show development logs
	@echo "$(BLUE)Showing development Docker logs...$(NC)"
	docker compose --profile dev logs -f

dev-shell: ## Open shell in development container
	@echo "$(BLUE)Opening shell in development container...$(NC)"
	docker exec -it lumen-dev bash

prod: ## Start production server
	make stop
	@echo "$(BLUE)Starting production server...$(NC)"
	docker compose --profile prod up

prod-detached: ## Start production server in detached mode
	@echo "$(BLUE)Starting production server (detached)...$(NC)"
	docker compose --profile prod up -d

stop: ## Stop all Docker services
	@echo "$(BLUE)Stopping Docker services...$(NC)"
	docker compose --profile dev down
	docker compose --profile prod down

build: ## Build complete production Docker image
	@echo "$(BLUE)Building application...$(NC)"
	make dev-detached
	docker exec -it lumen-dev bash -c "npm install && npm run build && chown -R 1000:1000 /app/dist"
	@echo "$(BLUE)Copying dist folder with proper permissions...$(NC)"
	docker cp lumen-dev:/app/dist ./dist
	docker compose --profile dev down
	@echo "$(BLUE)Building production Docker image...$(NC)"
	docker build -t lumen:latest -t lumen:$(shell date +%Y%m%d-%H%M%S) .
	@echo "$(GREEN)✓ Production image built successfully!$(NC)"
	@echo "$(BLUE)Available images:$(NC)"
	@docker images | grep lumen

clean: ## Clean up Docker containers and images
	@echo "$(BLUE)Cleaning up Docker resources...$(NC)"
	-docker rmi lumen:latest 2>/dev/null
	@echo "$(GREEN)✓ Cleanup completed!$(NC)"