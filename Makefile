CHART_NAME := basic-service
RELEASE_NAME := my-basic-service
NAMESPACE := default

.PHONY: install test lint clean help

install:
	@echo "Installing $(CHART_NAME) chart..."
	helm upgrade --install $(RELEASE_NAME) ./$(CHART_NAME) --namespace $(NAMESPACE) --create-namespace

test: install
	@echo "Running tests for $(RELEASE_NAME)..."
	helm test $(RELEASE_NAME) --namespace $(NAMESPACE)

template:
	@echo "Rendering templates for $(CHART_NAME) with test values..."
	helm template $(RELEASE_NAME) ./$(CHART_NAME) -f ./$(CHART_NAME)/test/test-values.yaml --debug

lint:
	@echo "Linting $(CHART_NAME) chart..."
	helm lint ./$(CHART_NAME)

clean:
	@echo "Uninstalling $(RELEASE_NAME) release..."
	helm uninstall $(RELEASE_NAME) --namespace $(NAMESPACE)

help:
	@echo "Usage:"
	@echo "  make install  - Installs the basic-service chart in the default namespace."
	@echo "  make test     - Runs tests against the installed basic-service chart."
	@echo "  make lint     - Lints the basic-service chart."
	@echo "  make clean    - Uninstalls the basic-service chart release."
	@echo "  make help     - Displays this help message."
