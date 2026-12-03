# Copyright 2021 The randomness Authors. All rights reserved.
# Use of this source code is governed by a MIT
# license that can be found in the LICENSE file.

HAS_GODOC := $(shell command -v godoc;)
CI_TARGETS := lint test coverage
GO := $(if $(GOROOT),$(GOROOT)/bin/go,go)

ifdef GOROOT
export PATH := $(GOROOT)/bin:$(PATH)
endif

lint:
	@"$(GO)" run github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.12.2 run --timeout 10m -v -c .golangci.yml && echo "Lint OK"

test:
	@"$(GO)" test -timeout 30s -short -v -race -cover -coverprofile=coverage.out ./...

coverage:
	@"$(GO)" tool cover -func=coverage.out

doc:
ifndef HAS_GODOC
	$(error You must install godoc, run "go get golang.org/x/tools/cmd/godoc")
endif
	@echo "Open localhost:6060/pkg/github.com/thalesfsp/sypl/ in your browser\n"
	@godoc -http :6060

ci: $(CI_TARGETS)

.PHONY: lint test coverage ci
