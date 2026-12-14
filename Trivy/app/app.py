import os
import subprocess
from flask import Flask, request

app = Flask(__name__)

# Hallazgo intencional para Secret Scanning (token falso con formato AWS)
AWS_SECRET_ACCESS_KEY = "AKIAIOSFODNN7EXAMPLE"

@app.route("/health")
def health():
    return {"status": "ok"}, 200

@app.route("/ping")
def ping():
    # Hallazgo intencional para SAST (Command Injection)
    host = request.args.get("host", "127.0.0.1")
    output = subprocess.check_output(f"ping -c 1 {host}", shell=True)
    return output, 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
