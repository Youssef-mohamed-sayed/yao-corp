import os
from flask import Flask, render_template, request, session, redirect, url_for

app = Flask(__name__, template_folder="../templates")
app.secret_key = os.environ.get("SECRET_KEY", "yaocorp-dev-secret-change-me")
app.config.update(SESSION_COOKIE_HTTPONLY=True, SESSION_COOKIE_SAMESITE="Lax")

FLAG = os.environ.get("FLAG", "YAO{z44dy_th3_b1g_b0ss}")

# username -> (password, display name, role, profile bullets)
USERS = {
    "el-batta": ("el-batta123", "el-batta", "Operations Assistant", [
        "Joined YaoCorp in 2024",
        "Nickname at work: hanklees' little helper",
        "Sits next to the IT desk, right beside El-7anklees (everyone calls him hanklees)",
    ]),
    "el-7anklees": ("hanklees2024", "El-7anklees", "Head of IT", [
        "Company: yaocorp",
        "Lucky number: 77",
        "Reports directly to Rmdn (Deputy CEO)",
        "Motto: have you tried turning it off and on again?",
    ]),
    "rmdn": ("yaocorp@77", "Rmdn", "Deputy CEO", [
        "Boss: Zaady",
        "Company founded: 2024",
        "Company: yaocorp",
        "Has access to the Executive Portal",
    ]),
}
EXEC_USER, EXEC_PASS = "zaady", "Zaady@yaocorp2024"

TEAM = [
    ("Z", "Zaady", "Chief Executive Officer", "Founder of YaoCorp. Big-picture person."),
    ("R", "Rmdn", "Deputy CEO", "Runs day-to-day operations and keeps everything on schedule."),
    ("H", "El-7anklees", "Head of IT", "Keeps our systems running. Known for fast fixes and long coffee breaks."),
    ("B", "el-batta", "Operations Assistant", "Handles orders, schedules and everything in between."),
]
JOBS = [
    ("Logistics Coordinator", "Cairo / Hybrid"),
    ("Junior Cloud Engineer", "Remote"),
    ("Customer Success Associate", "Cairo"),
]


@app.get("/")
def home():
    return render_template("home.html", active="/")

@app.get("/about")
def about():
    return render_template("about.html", active="/about")

@app.get("/services")
def services():
    return render_template("services.html", active="/services")

@app.get("/team")
def team():
    return render_template("team.html", active="/team", team=TEAM)

@app.get("/careers")
def careers():
    return render_template("careers.html", active="/careers", jobs=JOBS)

@app.route("/contact", methods=["GET", "POST"])
def contact():
    return render_template("contact.html", active="/contact", sent=request.method == "POST")


@app.route("/portal", methods=["GET", "POST"])
def portal():
    err = None
    if request.method == "POST":
        u = request.form.get("u", "").strip().lower()
        p = request.form.get("p", "")
        if u in USERS and USERS[u][0] == p:
            session.clear()
            session["u"] = u
            return redirect(url_for("profile"))
        err = "Invalid username or password"
    return render_template("portal.html", err=err), (401 if err else 200)

@app.get("/profile")
def profile():
    u = session.get("u")
    if u not in USERS:
        return redirect(url_for("portal"))
    _, name, role, bullets = USERS[u]
    return render_template("profile.html", name=name, role=role, bullets=bullets, is_rmdn=(u == "rmdn"))


@app.route("/exec", methods=["GET", "POST"])
def executive():
    err = None
    if request.method == "POST":
        u = request.form.get("u", "").strip().lower()
        p = request.form.get("p", "")
        if u == EXEC_USER and p == EXEC_PASS:
            session.clear()
            session["u"] = EXEC_USER
            return redirect(url_for("exec_flag"))
        err = "Access denied"
    return render_template("exec.html", err=err), (401 if err else 200)

@app.get("/exec/flag")
def exec_flag():
    if session.get("u") != EXEC_USER:
        return redirect(url_for("executive"))
    return render_template("flag.html", flag=FLAG)


@app.get("/logout")
def logout():
    session.clear()
    return redirect(url_for("home"))

@app.errorhandler(404)
def not_found(_):
    return render_template("404.html"), 404


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 8080)))
