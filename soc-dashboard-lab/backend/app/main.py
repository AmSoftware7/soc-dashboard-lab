from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
import os
import requests

"""
SOC Dashboard API (MVP)
- Connects to Splunk REST API (management port 8089 by default)
- Exposes a minimal endpoint: /api/alerts
NOTE: For production, enable TLS verification and store secrets securely.
"""

app = FastAPI(title="SOC Dashboard API", version="1.0.0")

# CORS for local Flutter web dev
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

SPLUNK_HOST = os.getenv("SPLUNK_HOST", "https://localhost:8089")
SPLUNK_TOKEN = os.getenv("SPLUNK_TOKEN", "CHANGE_ME")

def splunk_oneshot_search(query: str, count: int = 50, output_mode: str = "json"):
    """
    Execute a oneshot search against Splunk.
    Docs: https://docs.splunk.com/Documentation/Splunk/latest/RESTREF/RESTsearch#search.2Fjobs
    """
    url = f"{SPLUNK_HOST}/services/search/jobs/export"
    headers = {"Authorization": f"Bearer {SPLUNK_TOKEN}"}
    data = {
        "search": query,
        "output_mode": output_mode,
        "exec_mode": "oneshot",
        "count": str(count),
    }
    # For lab use only; set verify=True with proper CA in production.
    resp = requests.post(url, headers=headers, data=data, verify=False, timeout=60)
    resp.raise_for_status()
    return resp.text if output_mode != "json" else resp.json()

@app.get("/health")
def health():
    return {"ok": True}

@app.get("/api/alerts")
def get_alerts():
    """
    Example: fetch recent alerts (adjust the search according to your Splunk indexes/sourcetypes).
    Replace `index=main` and `sourcetype` with your actual values.
    """
    # Example search combining notable/alerts depending on your setup:
    # - If using ES or notable events, adjust to `sourcetype=stash` or `index=notable` as appropriate.
    # - For a simple lab, you might write your own saved search that writes to index=main with sourcetype=alert.
    search_query = 'search index=main sourcetype=alert earliest=-24h | head 50'
    try:
        result = splunk_oneshot_search(search_query, count=50, output_mode="json")
        return {"ok": True, "alerts": result}
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Splunk query failed: {e}")

