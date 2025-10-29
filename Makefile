PWD=$(shell pwd)
USERID=$(shell id -u)

.PHONY: docs lint all

all: lint docs

docs:
	@echo "Running terraform docs..."
	@docker run --rm --volume "${PWD}:/terraform-docs" -u ${USERID} quay.io/terraform-docs/terraform-docs:0.20.0 markdown --output-file README.md --output-mode inject /terraform-docs

lint:
	@echo "Running terraform fmt..."
	@terraform fmt --recursive