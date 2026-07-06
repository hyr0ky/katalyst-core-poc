.PHONY: test
test:
	go test -v -coverprofile=coverage.txt -parallel=16 -p=16 -covermode=atomic -timeout=30m -race -coverpkg=./... \
		`go list ./pkg/... | grep -E -v "pkg/scheduler|pkg/controller"`
