.PHONY: setup test lint run-plan run-all metrics clean

setup:
	python -m venv .venv
	. .venv/bin/activate && pip install -e ".[dev]"

test:
	pytest -q

lint:
	ruff check src tests

run-plan:
	labacha plan --date 2026-05-16 --objective "aumentar ventas de helado artesanal" --out outputs/plan.json

run-all:
	labacha run --date 2026-05-16 --objective "aumentar ventas de helado artesanal" --dry-run

metrics:
	labacha metrics --fixture src/labacha_agent/data/sample_metrics.json

clean:
	rm -rf outputs/*.json outputs/*.mp4 outputs/*.sqlite outputs/*.db
