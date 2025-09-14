# 🚀 Samsara IoT LeadGen Pipeline

A production-ready Python toolkit that **finds, enriches, scores, and loads B2B leads** (targeting **11–30 vehicle fleets**) into **Salesforce** and **HubSpot**. Designed for high-velocity AEs: scrape from **Google Places** and **FMCSA**, auto-normalize, score, export to CSV, and push to CRM.

## Features
- ✅ **Sources:** Google Places API, FMCSA (motor carriers)
- ✅ **Filters:** Fleet size 11–30, industry & geo targeting
- ✅ **Normalization & scoring** for outbound prioritization
- ✅ **Exports:** CSV
- ✅ **Loaders:** Salesforce (Lead), HubSpot (Company + Contact)
- ✅ **Config via `.env` + YAML**

---

## Quick Start

### 1) Clone & install
```bash
git clone https://github.com/you/samsara-iot-leadgen-pipeline.git
cd samsara-iot-leadgen-pipeline
python -m venv .venv && source .venv/bin/activate  # (Windows: .venv\Scripts\activate)
pip install -r requirements.txt
cp .env.example .env  # add your keys
```

### 2) Configure
Edit `.env` with your keys:
```
GOOGLE_MAPS_API_KEY=...
FMCSA_API_KEY=...          # optional (script can scrape public details, but API is cleaner)
# Salesforce
SF_USERNAME=...
SF_PASSWORD=...
SF_SECURITY_TOKEN=...
SF_DOMAIN=login            # or test for sandbox
# HubSpot
HUBSPOT_PRIVATE_APP_TOKEN=...
```

Edit `data/sample_queries.yaml` to set **industries + geos**.

### 3) Run discovery to CSV
```bash
python -m leadgen.cli discover --query-file data/sample_queries.yaml --out leads.csv --sources google,fmcsa --min-fleet 11 --max-fleet 30 --country US --score
```

### 4) Load into Salesforce
```bash
python -m leadgen.cli load-salesforce --csv leads.csv
```

### 5) Load into HubSpot
```bash
python -m leadgen.cli load-hubspot --csv leads.csv
```

---

## Data Model (normalized)
| field | description |
|---|---|
| name | Company name |
| website | URL if known |
| phone | Main phone |
| email | (optional enrichment) |
| address | Full address string |
| city | City |
| state | State/region |
| postal_code | Zip/postal |
| country | Country code |
| industry | Simple tag (logistics, food distribution, waste, HVAC, field svc) |
| fleet_size | Estimated int |
| source | google / fmcsa |
| score | 0–100 prioritization score |

---

## Safety, ToS & Compliance
- Use only **official APIs** (Google Places, FMCSA) and follow their ToS/rate-limits.
- Don’t store personal data you don’t need. Respect opt-outs and local laws (CAN‑SPAM, TCPA, GDPR where relevant).
- Salesforce/HubSpot usage requires valid credentials and compliance with CRM data policies.

---

## Makefile (nice to have)
```bash
make install        # install deps
make discover       # run discovery to CSV
make load-sf        # load CSV into Salesforce
make load-hs        # load CSV into HubSpot
```

## Troubleshooting
- If Google Places returns ZERO_RESULTS, reduce filters or change query terms.
- For Salesforce, ensure your **IP is allowed** or use security token.
- For HubSpot, ensure **Scopes** include CRM objects.

MIT © 2025
