.PHONY: install discover load-sf load-hs

install:
	python -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt || true

discover:
	python -m leadgen.cli discover --query-file data/sample_queries.yaml --out leads.csv --sources google,fmcsa --min-fleet 11 --max-fleet 30 --country US --score

load-sf:
	python -m leadgen.cli load-salesforce --csv leads.csv

load-hs:
	python -m leadgen.cli load-hubspot --csv leads.csv
