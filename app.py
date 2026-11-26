#!/usr/bin/env python3
"""YaoCorp CTF site. Run: python3 app.py  (PORT env, default 8080). No dependencies."""
import os, secrets, html
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, urlparse

def _flag():
    p = os.environ.get("FLAG_FILE", os.path.join(os.path.dirname(os.path.abspath(__file__)), "flag.txt"))
    try:
        return open(p).read().strip()
    except OSError:
        return os.environ.get("FLAG", "YAO{z44dy_th3_b1g_b0ss}")
FLAG = _flag()

USERS = {  # username -> (password, name, role, bullets)
    "el-batta":    ("el-batta123", "el-batta", "Operations Assistant",
                    ["Joined YaoCorp in 2024", "Nickname at work: hanklees' little helper",
                     "Sits next to the IT desk, right beside El-7anklees (everyone calls him hanklees)"]),
    "el-7anklees": ("hanklees2024", "El-7anklees", "Head of IT",
                    ["Company: yaocorp", "Lucky number: 77", "Reports directly to Rmdn (Deputy CEO)",
                     "Motto: have you tried turning it off and on again?"]),
    "rmdn":        ("yaocorp@77", "Rmdn", "Deputy CEO",
                    ["Boss: Zaady", "Company founded: 2024", "Company: yaocorp",
                     "Has access to the Executive Portal"]),
}
EXEC_USER, EXEC_PASS = "zaady", "Zaady@yaocorp2024"
SESS = {}

CSS = """
*{box-sizing:border-box}:root{--red:#d0021b;--bg:#000;--fg:#fff;--mut:#9a9a9a;--line:#262626}
body{margin:0;font-family:'Space Grotesk','Helvetica Neue',Arial,sans-serif;color:var(--fg);background:var(--bg);line-height:1.6}
.mono,nav .links a,.tag,.btn,button,label,.sm{font-family:'JetBrains Mono','SFMono-Regular',Consolas,monospace}
a{color:var(--fg);text-decoration:none}
nav{display:flex;justify-content:space-between;align-items:center;padding:0 3%;border-bottom:2px solid #fff;position:sticky;top:0;background:#000;z-index:5;height:64px}
.brand{display:flex;align-items:center;gap:12px;font-weight:700;letter-spacing:3px;font-size:16px}.brand svg{width:34px;height:34px}
nav .links{display:flex;align-items:center;gap:6px}
nav .links a{font-size:12px;letter-spacing:2px;text-transform:uppercase;color:var(--mut);padding:10px 14px}
nav .links a:hover{color:#fff}nav .links a.on{background:var(--red);color:#fff}
nav .links a.btn{border:2px solid #fff;color:#fff;margin-left:10px}nav .links a.btn.red{background:var(--red);border-color:var(--red)}
.hero{padding:90px 3% 80px;border-bottom:1px solid var(--line);position:relative;overflow:hidden;display:flex;justify-content:space-between;align-items:center;gap:40px}
.hero:before{content:'\\4F01';position:absolute;right:18%;top:-60px;font-size:520px;color:#0d0d0d;font-weight:900;line-height:1;z-index:0}
.hero>*{position:relative;z-index:1}.tag{font-size:11px;letter-spacing:3px;color:var(--mut);margin-bottom:22px;text-transform:uppercase}
.hero h1{font-size:68px;line-height:1.02;margin:0 0 24px;font-weight:700;letter-spacing:-1px}.hero h1 em{color:var(--red);font-style:normal}
.hero p{font-size:19px;color:#cfcfcf;max-width:560px}
.cta{display:inline-block;margin:26px 12px 0 0;background:var(--red);color:#fff;padding:14px 22px;font-family:'JetBrains Mono',monospace;font-size:12px;letter-spacing:2px;text-transform:uppercase;border:2px solid var(--red)}
.cta.out{background:transparent;border-color:#fff}
.mark{width:300px;height:300px;background:var(--red);display:flex;align-items:center;justify-content:center;flex:none}.mark svg{width:80%;height:80%}
section{padding:64px 3%;border-bottom:1px solid var(--line)}h2{font-size:34px;margin:0 0 6px}.sub{color:var(--mut);margin:0 0 30px}
.label{font-family:'JetBrains Mono',monospace;font-size:12px;letter-spacing:3px;color:var(--mut);margin-bottom:18px;text-transform:uppercase}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));border:2px solid #fff}
.box{padding:28px;border-right:1px solid var(--line);border-bottom:1px solid var(--line)}.box h3{margin:6px 0 8px;font-size:22px}.box p{color:#bbb;margin:0}
.kanji{display:inline-block;background:var(--red);color:#fff;font-size:22px;font-weight:700;padding:6px 12px;margin-bottom:10px}
.avatar{width:64px;height:64px;background:var(--red);color:#fff;display:flex;align-items:center;justify-content:center;font-size:28px;font-weight:700;margin-bottom:12px}
.stats{display:flex;gap:60px;flex-wrap:wrap}.stats div{font-family:'JetBrains Mono',monospace;font-size:12px;letter-spacing:2px;color:var(--mut);text-transform:uppercase}.stats b{display:block;font-family:'Space Grotesk',sans-serif;font-size:42px;color:var(--red);letter-spacing:0}
.strip{background:var(--red);color:#fff;overflow:hidden;white-space:nowrap;padding:10px 0;font-weight:700;letter-spacing:4px;font-size:14px}.strip span{display:inline-block;padding-right:40px}
footer{padding:30px 3%;color:var(--mut);font-family:'JetBrains Mono',monospace;font-size:11px;letter-spacing:1px;display:flex;justify-content:space-between;flex-wrap:wrap;gap:10px}footer a{color:var(--mut);margin-left:18px}
.login{max-width:440px;margin:70px auto;border:2px solid #fff;padding:34px;background:#000}.login h1{margin:0 0 6px;font-size:28px}
label{display:block;font-size:11px;letter-spacing:2px;color:var(--mut);text-transform:uppercase}
input,textarea{width:100%;padding:12px;margin:6px 0 18px;background:#000;border:1px solid #444;color:#fff;font:inherit;border-radius:0}input:focus,textarea:focus{outline:none;border-color:var(--red)}
button{width:100%;padding:14px;border:0;background:var(--red);color:#fff;font-size:12px;letter-spacing:3px;text-transform:uppercase;cursor:pointer;border-radius:0}
.err{color:var(--red);font-family:'JetBrains Mono',monospace;font-size:13px}
.exec{background:radial-gradient(circle at 50% 0,#2a0006 0,#000 60%);min-height:78vh;padding:1px 0}.exec .login{border-color:var(--red);box-shadow:0 0 60px rgba(208,2,27,.25)}
.flag{font-family:'JetBrains Mono',monospace;font-size:22px;color:var(--red);word-break:break-all;border:1px dashed var(--red);padding:16px}
.job{display:flex;justify-content:space-between;align-items:center;padding:24px 28px;border-bottom:1px solid var(--line)}.job h3{margin:0}.job p{margin:2px 0 0;color:var(--mut)}.job a{color:var(--red);font-family:'JetBrains Mono',monospace;font-size:12px;letter-spacing:2px}
ul{padding-left:18px;color:#ccc}
@media(max-width:800px){.hero{flex-direction:column;align-items:flex-start}.hero h1{font-size:44px}.mark{width:200px;height:200px}nav .links a:not(.btn){display:none}}
"""

LOGO = """<svg viewBox="0 0 100 100"><rect width="100" height="100" fill="#d0021b"/><path d="M18 34 Q30 18 50 26 Q70 18 82 34 Q80 48 70 52 Q60 40 50 46 Q40 40 30 52 Q20 48 18 34Z" fill="#fff"/><path d="M26 64 Q50 56 74 64 Q70 82 50 84 Q30 82 26 64Z" fill="#fff"/><g fill="#d0021b"><rect x="32" y="66" width="6" height="8"/><rect x="42" y="66" width="6" height="10"/><rect x="52" y="66" width="6" height="10"/><rect x="62" y="66" width="6" height="8"/></g></svg>"""

def layout(title, body, active=""):
    items = [("/","Home"),("/about","About"),("/services","Services"),("/team","Team"),("/careers","Careers"),("/contact","Contact")]
    nav = "".join(f"<a href='{h}'{' class=on' if h==active else ''}>{t}</a>" for h, t in items)
    return (f"<!doctype html><html><head><meta charset=utf-8><meta name=viewport content='width=device-width,initial-scale=1'>"
            f"<link rel=preconnect href='https://fonts.googleapis.com'><link href='https://fonts.googleapis.com/css2?family=JetBrains+Mono:wght@400;700&family=Space+Grotesk:wght@400;700&display=swap' rel=stylesheet>"
            f"<title>{title} | YaoCorp</title><style>{CSS}</style></head><body>"
            f"<nav><a class=brand href='/'>{LOGO}YAOCORP</a><div class=links>{nav}<a class='btn red' href='/portal'>Employee Portal</a></div></nav>"
            f"{body}<div class=strip><span>YAOCORP</span><span>\u7269\u6d41</span><span>\u4e91</span><span>\u81ea\u52a8</span><span>YAOCORP</span><span>\u7269\u6d41</span><span>\u4e91</span><span>\u81ea\u52a8</span><span>YAOCORP</span><span>\u7269\u6d41</span><span>\u4e91</span><span>\u81ea\u52a8</span><span>YAOCORP</span><span>\u7269\u6d41</span><span>\u4e91</span><span>\u81ea\u52a8</span></div>"
            f"<footer><span>&copy; 2024 YAOCORP LTD. ALL RIGHTS RESERVED.</span><span><a href='/about'>ABOUT</a><a href='/contact'>CONTACT</a><a href='/portal'>EMPLOYEE PORTAL</a></span></footer></body></html>").encode()

HOME = """<div class=hero><div><div class=tag>[ 00 / LOGISTICS &amp; CLOUD ]</div><h1>Move <em>faster</em><br>with smarter systems.</h1>
<p>YaoCorp helps companies move goods, data and decisions. Founded in 2024, trusted by growing teams across the region.</p>
<a class=cta href='/services'>Explore services &rarr;</a><a class='cta out' href='/team'>Meet the team</a></div>
<div class=mark>""" + LOGO + """</div></div>
<section><div class=label>// What we do</div><div class=grid>
<div class=box><span class=kanji>\u7269\u6d41</span><div class=label>01 / Freight</div><h3>Freight &amp; Logistics</h3><p>Door-to-door shipping with live tracking and predictable delivery times.</p></div>
<div class=box><span class=kanji>\u4e91</span><div class=label>02 / Cloud</div><h3>Cloud Solutions</h3><p>Migration, hosting and managed infrastructure for teams that want to focus on their product.</p></div>
<div class=box><span class=kanji>\u81ea\u52a8</span><div class=label>03 / Automation</div><h3>Business Automation</h3><p>Custom internal tools that replace spreadsheets and manual follow-ups.</p></div></div></section>
<section><div class=stats><div><b>2024</b>Founded</div><div><b>4</b>Core team</div><div><b>120+</b>Clients served</div><div><b>99.9%</b>Uptime</div></div></section>
<section><div class=label>// Careers</div><h2>Join the team</h2><p class=sub>We are always looking for curious people.</p><a class=cta href='/careers' style='margin:0'>See open roles &rarr;</a></section>"""

ABOUT = """<section><h2>About YaoCorp</h2><p class=sub>Who we are</p>
<p>YaoCorp was founded in 2024 with a simple idea: small and mid-size companies deserve the same logistics and cloud tools as big enterprises. We started with four people and a shared desk, and we still work like a small team.</p>
<p>Our mission is to make moving things, physical or digital, boring and reliable. Our values: be curious, keep promises, reboot it before you panic.</p></section>"""

SERVICES = """<section><h2>Our services</h2><p class=sub>Built for growing businesses.</p><div class=grid>
<div class=box><h3>Freight &amp; Logistics</h3><p>Local and regional delivery, warehousing and tracking.</p></div>
<div class=box><h3>Cloud Hosting</h3><p>Managed servers, backups and monitoring.</p></div>
<div class=box><h3>IT Support</h3><p>On-call help desk for your whole team.</p></div>
<div class=box><h3>Automation</h3><p>Dashboards, forms and workflows tailored to your company.</p></div></div></section>"""

TEAM = """<section><h2>Our leadership</h2><p class=sub>The people behind YaoCorp.</p><div class=grid>
<div class=box><div class=avatar>Z</div><h3>Zaady</h3><p><b>Chief Executive Officer</b><br>Founder of YaoCorp. Big-picture person.</p></div>
<div class=box><div class=avatar>R</div><h3>Rmdn</h3><p><b>Deputy CEO</b><br>Runs day-to-day operations and keeps everything on schedule.</p></div>
<div class=box><div class=avatar>H</div><h3>El-7anklees</h3><p><b>Head of IT</b><br>Keeps our systems running. Known for fast fixes and long coffee breaks.</p></div>
<div class=box><div class=avatar>B</div><h3>el-batta</h3><p><b>Operations Assistant</b><br>Handles orders, schedules and everything in between.</p></div></div></section>"""

CAREERS = """<section><h2>Careers</h2><p class=sub>Open positions</p>
<div class=box><div class=job><div><h3>Logistics Coordinator</h3><p>Cairo / Hybrid</p></div><a href='/contact'>Apply</a></div></div><br>
<div class=box><div class=job><div><h3>Junior Cloud Engineer</h3><p>Remote</p></div><a href='/contact'>Apply</a></div></div><br>
<div class=box><div class=job><div><h3>Customer Success Associate</h3><p>Cairo</p></div><a href='/contact'>Apply</a></div></div></section>"""

CONTACT = """<section><h2>Contact us</h2><p class=sub>We usually reply within one business day.</p>
<div class=login style='margin:0'><form method=post action='/contact'><label>Name</label><input name=n><label>Email</label><input name=e><label>Message</label><textarea name=m rows=4></textarea><button>Send message</button></form>%s</div>
<p style='margin-top:24px'>Email: hello@yaocorp.example<br>Phone: +20 100 000 0000<br>Address: 14 Nile Street, Cairo, Egypt</p></section>"""

def login_box(title, action, err="", sub=""):
    e = f"<p class=err>{err}</p>" if err else ""
    return (f"<div class=login><h1>{title}</h1><p class=sm style='color:#9a9a9a;font-size:12px'>{sub}</p>{e}<form method=post action='{action}'>"
            f"<label>Username</label><input name=u autofocus><label>Password</label><input name=p type=password><button>Sign in</button></form></div>")

class H(BaseHTTPRequestHandler):
    def log_message(self, *a): pass
    def send(self, body, code=200, extra=None):
        self.send_response(code); self.send_header("Content-Type", "text/html; charset=utf-8")
        for k, v in (extra or {}).items(): self.send_header(k, v)
        self.end_headers(); self.wfile.write(body)
    def user(self):
        for part in self.headers.get("Cookie", "").split(";"):
            k, _, v = part.strip().partition("=")
            if k == "sid": return SESS.get(v)
    def redirect(self, to, extra=None):
        self.send(b"", 302, dict({"Location": to}, **(extra or {})))
    def do_GET(self):
        p = urlparse(self.path).path
        pages = {"/": ("Home", HOME), "/about": ("About", ABOUT), "/services": ("Services", SERVICES),
                 "/team": ("Team", TEAM), "/careers": ("Careers", CAREERS), "/contact": ("Contact", CONTACT % "")}
        if p in pages: self.send(layout(*pages[p], active=p))
        elif p == "/portal":
            self.send(layout("Employee Portal", login_box("Employee Portal", "/portal", sub="Sign in with your YaoCorp account.")))
        elif p == "/profile":
            u = self.user()
            if u not in USERS: return self.redirect("/portal")
            _, name, role, bullets = USERS[u]
            li = "".join(f"<li>{html.escape(b)}</li>" for b in bullets)
            link = "<p><a href='/exec'><b>Open Executive Portal</b></a></p>" if u == "rmdn" else ""
            self.send(layout("Profile", f"<section><h2>Welcome, {html.escape(name)}</h2><p class=sub>{role}</p><div class=box><h3>My profile</h3><ul>{li}</ul></div>{link}<p><a href='/logout'>Logout</a></p></section>"))
        elif p == "/exec":
            self.send(layout("Executive Portal", "<div class=exec>" + login_box("Executive Portal", "/exec", sub="Restricted. Executive access only.") + "</div>"))
        elif p == "/exec/flag":
            if self.user() != EXEC_USER: return self.redirect("/exec")
            self.send(layout("Executive", f"<div class=exec><div class=login><h1>Welcome back, Zaady</h1><p>Here is your flag:</p><p class=flag>{FLAG}</p></div></div>"))
        elif p == "/logout": self.redirect("/", {"Set-Cookie": "sid=; Max-Age=0; Path=/"})
        else: self.send(layout("Not found", "<section><h2>404</h2><p>Page not found.</p></section>"), 404)
    def do_POST(self):
        n = int(self.headers.get("Content-Length", 0)); d = parse_qs(self.rfile.read(n).decode())
        g = lambda k: d.get(k, [""])[0].strip()
        p = urlparse(self.path).path
        if p == "/contact":
            self.send(layout("Contact", CONTACT % "<p>Thanks! We received your message.</p>"))
        elif p == "/portal":
            u, pw = g("u").lower(), g("p")
            if u in USERS and USERS[u][0] == pw:
                t = secrets.token_hex(16); SESS[t] = u
                self.redirect("/profile", {"Set-Cookie": f"sid={t}; Path=/; HttpOnly"})
            else:
                self.send(layout("Employee Portal", login_box("Employee Portal", "/portal", "Invalid username or password")), 401)
        elif p == "/exec":
            if g("u").lower() == EXEC_USER and g("p") == EXEC_PASS:
                t = secrets.token_hex(16); SESS[t] = EXEC_USER
                self.redirect("/exec/flag", {"Set-Cookie": f"sid={t}; Path=/; HttpOnly"})
            else:
                self.send(layout("Executive Portal", "<div class=exec>" + login_box("Executive Portal", "/exec", "Access denied", "Restricted. Executive access only.") + "</div>"), 401)
        else: self.send(layout("Not found", "<section><h2>404</h2></section>"), 404)

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 8080))
    print(f"YaoCorp on http://0.0.0.0:{port}")
    ThreadingHTTPServer(("0.0.0.0", port), H).serve_forever()
