IMAGE_REF ?= jayadeyemi/sds-middleware:security-clean

.PHONY: test image test-image

test:
	UV_LINK_MODE=copy uv sync --frozen
	UV_LINK_MODE=copy uv run --frozen pytest -q

image:
	docker build --pull=false --tag "$(IMAGE_REF)" .

test-image:
	bash scripts/test_security_container.sh "$(IMAGE_REF)"
