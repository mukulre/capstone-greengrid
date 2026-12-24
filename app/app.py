import json, logging, os, sys, time, uuid
from pathlib import Path
from flask import Flask, g, jsonify, render_template, request

FACILITIES = json.loads((Path(__file__).parent / "data/facilities.json").read_text())
logging.basicConfig(stream=sys.stdout, level=logging.INFO, format="%(message)s")
log = logging.getLogger("greengrid")

def summary(items):
    return {"total_facilities": len(items),
            "total_generation_kw": sum(f["generation_kw"] for f in items),
            "offline": sum(f["status"] == "Offline" for f in items)}

def create_app(fail_mode=None):
    app = Flask(__name__)
    if fail_mode is None:
        fail_mode = os.getenv("FAIL_MODE", "false").lower() == "true"
    version = os.getenv("APP_VERSION", "dev")

    stats = {"requests": 0, "errors": 0, "seconds": 0.0}

    @app.get("/metrics")
    def metrics():
        body = "".join(f"greengrid_{k}_total {v}\n" for k, v in stats.items())
        return body + f"greengrid_healthy {0 if fail_mode else 1}\n", 200, {"Content-Type": "text/plain; version=0.0.4"}

    @app.before_request
    def start():
        g.start = time.time()
        g.rid = request.headers.get("X-Request-ID", uuid.uuid4().hex)

    @app.after_request
    def access_log(resp):
        resp.headers["X-Request-ID"] = g.rid
        log.log(logging.ERROR if resp.status_code >= 500 else logging.INFO, json.dumps({
            "event": "request", "level": "ERROR" if resp.status_code >= 500 else "INFO",
            "request_id": g.rid, "path": request.path, "status": resp.status_code,
            "ms": round((time.time() - g.start) * 1000, 2), "version": version}))
        if request.path not in ("/health", "/metrics"):
            stats["requests"] += 1
            stats["errors"] += resp.status_code >= 500
            stats["seconds"] += time.time() - g.start
        return resp

    def broken():
        log.error(json.dumps({"event": "error", "request_id": g.rid,
                              "message": "Controlled failure: FAIL_MODE enabled"}))
        return jsonify(status="unhealthy", version=version), 503

    @app.get("/health")
    def health():
        return broken() if fail_mode else jsonify(status="healthy", version=version)

    @app.get("/version")
    def ver():
        return jsonify(version=version)

    @app.get("/api/facilities")
    def facilities():
        if fail_mode:
            return broken()
        return jsonify(facilities=FACILITIES, summary=summary(FACILITIES))

    @app.get("/")
    def index():
        if fail_mode:
            return broken()
        return render_template("index.html", items=FACILITIES, s=summary(FACILITIES), version=version)

    return app
