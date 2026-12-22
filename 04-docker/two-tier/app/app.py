import os
import time

import pymysql
from flask import Flask, jsonify, request

app = Flask(__name__)


def db():
    return pymysql.connect(host=os.environ["DB_HOST"], user=os.environ["DB_USER"],
                           password=os.environ["DB_PASSWORD"], database=os.environ["DB_NAME"],
                           autocommit=True)


def init_db(retries=30):
    for _ in range(retries):
        try:
            with db() as conn, conn.cursor() as cur:
                cur.execute("CREATE TABLE IF NOT EXISTS feedback "
                            "(id INT AUTO_INCREMENT PRIMARY KEY, message VARCHAR(255) NOT NULL)")
            return
        except pymysql.MySQLError:
            time.sleep(2)
    raise RuntimeError("database not reachable")


@app.get("/health")
def health():
    return jsonify(status="ok")


@app.post("/feedback")
def add_feedback():
    message = (request.get_json(silent=True) or {}).get("message", "").strip()
    if not message:
        return jsonify(error="message is required"), 400
    with db() as conn, conn.cursor() as cur:
        cur.execute("INSERT INTO feedback (message) VALUES (%s)", (message,))
    return jsonify(saved=message), 201


@app.get("/feedback")
def list_feedback():
    with db() as conn, conn.cursor() as cur:
        cur.execute("SELECT id, message FROM feedback ORDER BY id")
        rows = [{"id": r[0], "message": r[1]} for r in cur.fetchall()]
    return jsonify(rows)


init_db()
