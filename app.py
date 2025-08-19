from flask import Flask

app = Flask(__name__)

@app.route("/")
def hello():
    return "Hola Mundo desde Flask + Docker + GitHub Actions + Render!"

@app.route("/ping")
def ping():
    return "pong"

if __name__ == "__main__":
    # Local dev server
    app.run(host="0.0.0.0", port=8080, debug=True)
