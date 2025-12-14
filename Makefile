GH_RUNNER_VERSION ?= 2.330.0
TARGETPLATFORM ?= linux/amd64
ORG ?= $(shell git config --get remote.origin.url | sed -e 's,https://github.com/,,' -e 's,git@github.com:,,' | cut -d/ -f1 | tr '[:upper:]' '[:lower:]')

.PHONY: build-debian-bookworm
build-debian-bookworm:
	@echo "Building debian-bookworm image"
	@mkdir -p build
	@sed "s|FROM.*|FROM ${ORG}/github-runner-base:debian-bookworm|" Dockerfile.template > build/Dockerfile.debian-bookworm
	docker buildx build \
		--build-arg GH_RUNNER_VERSION=${GH_RUNNER_VERSION} \
		--file build/Dockerfile.debian-bookworm \
		--platform ${TARGETPLATFORM} \
		--tag ${ORG}/github-runner:debian-bookworm \
		.

.PHONY: build-debian-trixie
build-debian-trixie:
	@echo "Building debian-trixie image"
	@mkdir -p build
	@sed "s|FROM.*|FROM ${ORG}/github-runner-base:debian-trixie|" Dockerfile.template > build/Dockerfile.debian-trixie
	docker buildx build \
		--build-arg GH_RUNNER_VERSION=${GH_RUNNER_VERSION} \
		--file build/Dockerfile.debian-trixie \
		--platform ${TARGETPLATFORM} \
		--tag ${ORG}/github-runner:debian-trixie \
		.
