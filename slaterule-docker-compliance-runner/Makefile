DOMAIN ?= example.com

.PHONY: build audit compare
build:
	docker build -t slaterule-runner .

audit:
	docker run --rm slaterule-runner $(DOMAIN)

compare:
	@echo "Open https://slaterule.com/compare?a=$(DOMAIN)&b=stripe.com"
