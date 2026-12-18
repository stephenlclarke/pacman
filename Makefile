.PHONY: fmt test clippy ci coverage sq sq-ci sonar run package-test workflow-lint docs-lint release-package gpu-test

SONAR_SCANNER ?= sonar-scanner
SONAR_ARGS ?= -Dsonar.qualitygate.wait=true -Dsonar.projectVersion=$(shell git rev-parse HEAD)

fmt:
	cargo fmt --check

test:
	cargo test --all-targets

clippy:
	cargo clippy --all-targets -- -D warnings

ci: fmt test clippy package-test

coverage:
	@cargo llvm-cov --version >/dev/null 2>&1 || { \
		echo "cargo-llvm-cov is required. Install with: cargo install cargo-llvm-cov"; \
		exit 1; \
	}
	@rustup component list --installed | grep -q '^llvm-tools-' || { \
		echo "llvm-tools-preview is required. Install with: rustup component add llvm-tools-preview"; \
		exit 1; \
	}
	rustup run stable cargo llvm-cov clean --workspace
	mkdir -p target/coverage
	rustup run stable cargo llvm-cov --all-targets --workspace --no-report
	rustup run stable cargo llvm-cov --no-report --lib -- gpu_scene::tests --ignored --nocapture
	rustup run stable cargo llvm-cov report --cobertura --output-path target/coverage/coverage.xml

sq-ci: coverage

sq:
	@test -n "$$SONAR_TOKEN" || { \
		echo "SONAR_TOKEN must be set in the environment."; \
		exit 1; \
	}
	@command -v $(SONAR_SCANNER) >/dev/null 2>&1 || { \
		echo "$(SONAR_SCANNER) is required for local SonarQube scans."; \
		exit 1; \
	}
	@$(MAKE) coverage
	$(SONAR_SCANNER) $(SONAR_ARGS)

sonar: sq

run:
	cargo run

# Build and package the same archive used by GitHub Releases.
RELEASE_TARGET ?= aarch64-apple-darwin
RELEASE_LABEL ?= local

package-test:
	python3 -m unittest discover -s scripts -p 'test_*.py'

workflow-lint:
	actionlint

docs-lint:
	markdownlint *.md docs/*.md

release-package:
	cargo build --locked --release --bin pacman --target $(RELEASE_TARGET)
	python3 scripts/package_release.py --target $(RELEASE_TARGET) --label $(RELEASE_LABEL)

# Requires a working native GPU; compares readback with the software reference.
gpu-test:
	cargo test --locked --lib gpu_scene::tests -- --ignored --nocapture
