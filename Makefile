.PHONY: test test-coverage clean installer all-binaries go-fmt fmt-strict vet license
test: ## Run go test against code.
	go test -v -coverprofile=coverage.txt -parallel=16 -p=16 -covermode=atomic -timeout=30m -race -coverpkg=./... \
		`go list ./pkg/... | grep -E -v "pkg/scheduler|pkg/controller/resource-recommend|pkg/util/resource-recommend|pkg/util/machine|pkg/agent/qrm-plugins/sriov/policy"`

test-coverage:
	go test ./... -coverprofile=cover.out; go tool cover -func cover.out

all-binaries:
	@echo "Build binaries placeholder"

fmt-strict:
	@echo "fmt-strict placeholder"

vet:
	@echo "vet placeholder"

license:
	@echo "license placeholder"

clean:
	rm -rf out/*
