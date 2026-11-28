# Load environment variables from .env if present
ifneq (,$(wildcard .env))
	include .env
	export
endif

# Default fallback DB_CONNECTION_STRING for local development (if .env is missing or unset)
DB_CONNECTION_STRING ?= postgres://root:secretpassword@localhost:5432/ticketing_db?sslmode=disable

.PHONY: migrate-up migrate-down

# Database schema migration targets
migrate-up:
	@echo "Executing database schema migrations..."
	migrate -path db/migrations -database "$(DB_CONNECTION_STRING)" up
	
migrate-down:
	@echo "Rolling back last database schema migration..."
	migrate -path db/migrations -database "$(DB_CONNECTION_STRING)" down 1