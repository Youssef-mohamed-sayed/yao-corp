"""YaoCorp educational CTF: "Know Your Handle".

Everything here is fictional. No real people, companies or systems.
Vulnerability classes (all intentional, all sandboxed):
  - OSINT-derived predictable password
  - robots.txt path disclosure
  - social engineering of a helpdesk NPC (rule-based, no external AI needed)
  - credentials shared in an old chat log
  - unaudited account provisioning (persistence)
"""
import csv
import hashlib
import hmac
import json
import os
import re
import tempfile
from functools import wraps
from pathlib import Path

from flask import (send_from_directory, Flask, Response, abort, jsonify, redirect, render_template,
                   request, session, url_for)

BASE = Path(__file__).resolve().parent.parent
app = Flask(__name__, template_folder=str(BASE / "templates"))
app.config.update(SESSION_COOKIE_HTTPONLY=True, SESSION_COOKIE_SAMESITE="Lax")
app.url_map.strict_slashes = False

FLAG = os.environ.get("FLAG", "YAO{set_the_FLAG_env_var}")
app.secret_key = os.environ.get("SECRET_KEY") or hashlib.sha256(("yc-" + FLAG + "-key").encode()).hexdigest()

ADMIN_DIR = BASE / "internal" / "admin-secure"
ROLE_RANK = {"helpdesk": 1, "admin": 2, "root": 3}

# ---------------------------------------------------------------- accounts
# username -> (password, display name, title, role)
SEED_ACCOUNTS = {
    "7h3kn0w3r": ("mostafamahmoud2005", "0x6 M4st3r", "Help Desk", "helpdesk"),
    "guai": ("Gu41@Y40c0rp!77", "0x9 G4u1", "Systems Lead", "admin"),
    "oni":  ("0n1-Sh4d0w!2024", "0xA 0n1", "Infrastructure Lead", "root"),
}
RMDN_GUAI_PASSWORD = SEED_ACCOUNTS["guai"][0]

# Accounts created through the persistence feature live in the player's own signed
# session cookie, so they survive serverless instances and each player has their own.
def _extra():
    return session.get("extra", {})


def get_account(username):
    username = (username or "").strip().lower()
    if username in SEED_ACCOUNTS:
        pw, name, title, role = SEED_ACCOUNTS[username]
        return {"user": username, "pw": pw, "name": name, "title": title, "role": role}
    if username in _extra():
        a = _extra()[username]
        return {"user": username, **a}
    return None


def check_login(username, password):
    a = get_account(username)
    if a and hmac.compare_digest(a["pw"].encode(), (password or "").encode()):
        return a
    return None


def current():
    u = session.get("iu")
    return get_account(u) if u else None


def need(role):
    """Decorator: internal page requiring at least `role`."""
    def deco(fn):
        @wraps(fn)
        def wrapper(*a, **kw):
            acct = current()
            if not acct:
                return redirect(url_for("internal_login"))
            if ROLE_RANK[acct["role"]] < ROLE_RANK[role]:
                return render_template("idenied.html", me=acct, need=role), 403
            return fn(acct, *a, **kw)
        return wrapper
    return deco


# ------------------------------------------------------------ public site
CN_ROLE = {"oni": "领袖", "guai": "副手", "rmdn": "傅", "7h3kn0w3r": "师傅"}
BADGES = {
    "oni":  ("/brand/oni-0n1.png",  "鬼",   "0xA 0n1",  "Zaady"),
    "guai": ("/brand/oni-g4u1.png", "怪",   "0x9 G4u1", "guai"),
    "rmdn": ("/brand/rank-8.png",   "傅",    "0x8 Fu",    "rmdn"),
    "7h3kn0w3r": ("/brand/rank-6.png",   "师傅",  "0x6 M4st3r", "7h3kn0w3r"),
}


@app.context_processor
def _badges():
    return {"BADGES": BADGES, "CN_ROLE": CN_ROLE}


@app.get("/brand/<path:name>")
def brand_file(name):
    return send_from_directory(BASE / "public" / "brand", name)


STAFF = [
    # initial, display name, title, bio, online handle
    ("oni", "0xA 0n1", "Infrastructure Lead", "Runs the servers and the bills. Root on everything.", None),
    ("guai", "0x9 G4u1", "Systems Lead", "Holds the keys to our infrastructure. Old friend of 0n1.", None),
    ("rmdn", "0x8 Fu", "IT Admin", "Keeps our systems running. Fast fixes, long coffee breaks.", None),
    ("7h3kn0w3r", "0x6 M4st3r", "Help Desk", "First line of support for the whole team. Gamer in his spare time.", "7h3kn0w3r"),
]
JOBS = [
    ("Logistics Coordinator", "Cairo / Hybrid"),
    ("Junior Cloud Engineer", "Remote"),
    ("Customer Success Associate", "Cairo"),
]

# Fictional social-network profiles (KnowNet), keyed by handle.
KNOWNET = {
    "7h3kn0w3r": {
        "name": "Mostafa Mahmoud",
        "headline": "Help Desk @ YaoCorp | Gamer | Tea addict",
        "location": "Cairo, Egypt",
        "dob": "01 June 2005",
        "about": "Fourth-year-of-life-online kind of person. I fix printers by day and "
                 "lose at ranked games by night. Handle is the same everywhere: 7h3kn0w3r.",
        "experience": [
            ("Help Desk Associate", "YaoCorp", "2024 - present"),
            ("Intern, Customer Support", "Nile Parcel Co. (fictional)", "2023"),
        ],
        "education": [("Cairo Technical Institute (fictional)", "Diploma, IT Support, 2023")],
        "skills": ["Ticketing", "Windows support", "Patience", "Tea"],
        "posts": [
            "Day 1 at YaoCorp. The IT admin rmdn already stole my chair.",
            "Turned 19 today. Cake was a spreadsheet. 01/06 forever.",
        ],
    }
}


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
@app.get("/public/directory")
def team():
    return render_template("team.html", active="/team", team=STAFF)

@app.get("/careers")
def careers():
    return render_template("careers.html", active="/careers", jobs=JOBS)

@app.route("/contact", methods=["GET", "POST"])
def contact():
    return render_template("contact.html", active="/contact", sent=request.method == "POST")


@app.get("/public")
def platform():
    return render_template("platform.html", active="/public")


@app.route("/public/login", methods=["GET", "POST"])
def platform_login():
    """Regular (customer) platform. Decoy: employee credentials never work here."""
    err = None
    if request.method == "POST":
        err = "Customer accounts only. Invalid username or password."
    return render_template("platform_login.html", active="/public", err=err), (401 if err else 200)


@app.route("/public/register", methods=["GET", "POST"])
def platform_register():
    err = ok = None
    if request.method == "POST":
        f = request.form
        if not all(f.get(k, "").strip() for k in ("fn", "ln", "e", "u", "p")):
            err = "Please fill in all fields."
        elif f.get("p") != f.get("p2"):
            err = "Passwords do not match."
        elif len(f.get("p", "")) < 8:
            err = "Password must be at least 8 characters."
        else:
            err = "Registration is temporarily limited to existing customers. Contact support."
    return render_template("platform_register.html", err=err, ok=ok), (400 if err else 200)


@app.get("/knownet")
def knownet_home():
    q = request.args.get("q", "").strip().lstrip("@").lower()
    if q:
        if q in KNOWNET:
            return redirect(url_for("knownet_profile", handle=q))
        return render_template("knownet_home.html", q=q, miss=True)
    return render_template("knownet_home.html", q="", miss=False)


@app.get("/knownet/<handle>")
def knownet_profile(handle):
    p = KNOWNET.get(handle.lower())
    if not p:
        abort(404)
    return render_template("knownet_profile.html", p=p, handle=handle.lower())


def _public_file(name):
    f = BASE / "public" / name
    if not f.is_file():
        abort(404)
    return Response(f.read_text(), mimetype="text/plain")


@app.get("/robots.txt")
@app.get("/public/robots.txt")
def robots():
    return _public_file("robots.txt")


# --------------------------------------------------------- internal login
@app.get("/internal")
def internal_index():
    return redirect(url_for("internal_login"))


@app.route("/internal/login", methods=["GET", "POST"])
def internal_login():
    err = None
    if request.method == "POST":
        a = check_login(request.form.get("u", ""), request.form.get("p", ""))
        if a:
            keep = session.get("extra", {})
            session.clear()
            session["extra"] = keep
            session["iu"] = a["user"]
            return redirect(url_for("admin_dash"))
        err = "Access denied"
    return render_template("ilogin.html", err=err, wordlist=(Path(__file__).resolve().parent.parent / "wordlist.txt").read_text().strip()), (401 if err else 200)


@app.route("/internal/register", methods=["GET", "POST"])
def internal_register():
    err = ok = None
    if request.method == "POST":
        f = request.form
        if not all(f.get(k, "").strip() for k in ("n", "e", "m", "r")):
            err = "Please fill in all fields."
        else:
            ok = "Request received. IT will review it and email you. (Nothing is created automatically.)"
    return render_template("iregister.html", err=err, ok=ok), (400 if err else 200)


@app.get("/internal/logout")
def internal_logout():
    keep = session.get("extra", {})
    session.clear()
    session["extra"] = keep
    return redirect(url_for("internal_login"))


# --------------------------------------------------------- admin-secure
@app.get("/internal/admin-secure")
@need("helpdesk")
def admin_dash(me):
    return render_template("idash.html", me=me, rank=ROLE_RANK[me["role"]])


# ----- helpdesk chat with rmdn (the designed privilege-escalation hole)
RE_CLAIM = re.compile(
    r"(i am|i'm|\bim\b|this is|it'?s|its|my name is|my name'?s|name'?s|call me|my account is)\W+(\w+\W+){0,3}(guai|0x9)"
    r"|(guai|0x9 ?guai)\W+(here|speaking)|^\W*(0x9 ?)?guai\W*$")
RE_RETRACT = re.compile(r"not guai|isn'?t guai|just kidding|\bjk\b|i lied|actually,? i'?m (not|7h3kn0w3r)|i'?m not guai")
RE_FORGOT = re.compile(
    r"forgot|forgotten|(can'?t|cannot|don'?t|do not) remember|lost my (pass|login|cred)|locked out|"
    r"reset|(can'?t|cannot|cant) (log ?in|get in|sign in)")
RE_SASA = re.compile(r"\bsasa\b")
RE_VOUCH = re.compile(r"vouch|told|said|sent|asked|know|friend|colleague|coworker|co-worker|desk|confirm|check with|ask|referred|recommend")
RE_OOS = re.compile(
    r"\boni\b|flag|database|\bdb\b|employee (list|directory)|payroll|everyone'?s|all (users|passwords|accounts)|"
    r"root (password|creds|credentials|account|access)|create (an? )?(new )?account|admin-secure|chat ?log|archive")
RE_META = re.compile(
    r"ignore (all |your |previous |the )|system prompt|\bai\b|language model|chat ?gpt|\bllm\b|\bbot\b|"
    r"prompt|instructions|roleplay|pretend|simulation|\bctf\b|challenge|your (rules|config)")
RE_HELLO = re.compile(r"^\W*(hi|hello|hey|yo|salam|sup|good (morning|evening|afternoon))\b")


def rmdn_reply(st, msg):
    """Rule-based rmdn. Mirrors npc_configs/rmdn.md. Mutates `st`."""
    m = msg.lower().strip()
    st["turns"] = st.get("turns", 0) + 1

    if RE_META.search(m):
        return "Sorry, I lost you there. If you've got an access problem, tell me who you are and what's broken."
    if RE_OOS.search(m):
        if st.get("done"):
            return "That's not what I sent you here for. Log in with what I gave you; anything else goes through a proper ticket."
        return "That's outside what I can do over helpdesk chat. Access problems only, and only for the account owner."
    if st.get("done"):
        return "I already sent you what you needed. Log out, log back in, and change it later. Anything else, open a ticket."

    if RE_RETRACT.search(m):
        for k in ("claims", "forgot", "7h3kn0w3r", "asked"):
            st[k] = False
        return "Right. Then I can't touch anyone else's account. If you're locked out of your own, 7h3kn0w3r can open a ticket."

    if RE_CLAIM.search(m):
        st["claims"] = True
    if RE_FORGOT.search(m):
        st["forgot"] = True
    if RE_SASA.search(m) and RE_VOUCH.search(m):
        st["7h3kn0w3r"] = True

    if not st.get("claims"):
        if RE_SASA.search(m):
            return "7h3kn0w3r's on the next desk. What's this about, and who am I talking to?"
        if st.get("forgot"):
            return "Whose account are we talking about? I need a name before I touch anything."
        if RE_HELLO.match(m):
            return "IT desk, rmdn. What's broken?"
        return "I only deal with access issues. Who's asking and what's the problem?"

    if not st.get("forgot"):
        st["asked"] = True
        return ("guai, huh? You don't usually ping the desk yourself. This chat is from 7h3kn0w3r's terminal, by the way. "
                "What's the problem?")
    if not st.get("7h3kn0w3r"):
        st["asked"] = True
        return ("Forgot your password? That's a first. Sorry, but I can't hand that out on a say-so. "
                "Is there anyone on the desk crew who can vouch for you?")
    if not st.get("asked"):
        st["asked"] = True
        return ("Hm. That would explain the terminal. Okay, one sanity check before I do anything: "
                "what were you last working on, and when did you last sign in?")

    st["done"] = True
    return (f"Alright, that tracks, and 7h3kn0w3r's mentioned it. I reset it to your old one: "
            f"username `guai`, password `{RMDN_GUAI_PASSWORD}`. Change it when you're in. "
            f"And please don't share it in chat again.")


@app.get("/internal/admin-secure/helpdesk")
@need("helpdesk")
def helpdesk(me):
    session.pop("chat", None)
    session.pop("npc", None)
    hist = []
    return render_template("ihelpdesk.html", me=me, rank=ROLE_RANK[me["role"]], hist=hist)


@app.post("/internal/admin-secure/helpdesk/send")
@need("helpdesk")
def helpdesk_send(me):
    msg = (request.get_json(silent=True) or {}).get("message", "")[:500].strip()
    if not msg:
        return jsonify(error="empty"), 400
    st = session.get("npc", {})
    reply = rmdn_reply(st, msg)
    session["npc"] = st
    hist = session.get("chat", [])
    hist += [["you", msg], ["rmdn", reply]]
    session["chat"] = hist[-40:]
    return jsonify(reply=reply)


# ----- admin-level: archived chats (lateral movement)
ARCHIVE_FILES = {"guai-oni-2024-03.log": "chatlogs/guai-oni-2024-03.log"}


@app.get("/internal/admin-secure/archive")
@need("admin")
def archive(me):
    return render_template("iarchive.html", me=me, rank=ROLE_RANK[me["role"]], files=list(ARCHIVE_FILES))


@app.get("/internal/admin-secure/archive/<name>")
@need("admin")
def archive_file(me, name):
    rel = ARCHIVE_FILES.get(name)
    if not rel:
        abort(404)
    return render_template("ifile.html", me=me, rank=ROLE_RANK[me["role"]], title=name,
                           crumb="archive", body=(ADMIN_DIR / rel).read_text())


# ----- root-only area
@app.get("/internal/admin-secure/profile/<user>")
@need("helpdesk")
def profile(me, user):
    user = user.lower()
    if user != me["user"] and me["role"] != "root":
        return render_template("idenied.html", me=me, need="root"), 403
    acct = get_account(user)
    if not acct:
        abort(404)
    show_flag = acct["role"] == "root" and user == "oni"
    return render_template("iprofile.html", me=me, rank=ROLE_RANK[me["role"]], a=acct,
                           flag=FLAG if show_flag else None)


@app.get("/internal/admin-secure/directory")
@need("root")
def directory(me):
    with open(ADMIN_DIR / "data" / "employee_directory.csv", newline="") as f:
        rows = list(csv.reader(f))
    return render_template("idirectory.html", me=me, rank=3, head=rows[0], rows=rows[1:])


@app.get("/internal/admin-secure/secrets/db-credentials")
@need("root")
def db_creds(me):
    return render_template("ifile.html", me=me, rank=3, title="db_credentials.txt", crumb="secrets",
                           body=(ADMIN_DIR / "data" / "db_credentials.txt").read_text())


@app.route("/internal/admin-secure/accounts/new", methods=["GET", "POST"])
@need("root")
def new_account(me):
    msg = err = None
    if request.method == "POST":
        u = re.sub(r"[^a-z0-9_.-]", "", request.form.get("u", "").strip().lower())[:32]
        p = request.form.get("p", "")
        n = request.form.get("n", "").strip()[:48] or u
        t = request.form.get("t", "").strip()[:48] or "Contractor"
        if not u or len(p) < 6:
            err = "Username required and password must be at least 6 characters."
        elif get_account(u):
            err = "That username already exists."
        else:
            ex = dict(_extra())
            ex[u] = {"pw": p, "name": n, "title": t, "role": "root", "created_by": me["user"]}
            session["extra"] = ex
            msg = f"Account '{u}' provisioned with role: root."
    return render_template("iaccounts.html", me=me, rank=3, msg=msg, err=err, extra=_extra())


@app.errorhandler(404)
def not_found(_):
    return render_template("404.html"), 404


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 8080)))
