# YaoCorp: "Know Your Handle" (educational CTF)

Fictional OSINT, social-engineering and lateral-movement training box. Every company, person,
credential and record is made up. Styled to the Yaoguai / YaoCorp brand (black, red, white, mono labels).
Flask app, Vercel-ready. Difficulty: easy to medium. One flag.

## Layout
    api/index.py               Flask app (all routes, rule-based rmdn NPC)
    templates/                 Jinja pages + style.css + logo.svg
    public/robots.txt          disallow entry that reveals /internal/
    internal/admin-secure/     chatlogs/guai-oni-2024-03.log, data/employee_directory.csv, data/db_credentials.txt
    npc_configs/               rmdn.md, sasa.md, guai.md, oni.md
    report_template.md         player report (redaction rules included)
    SOLUTION.md                INSTRUCTOR ONLY answer key (delete before deploying)

## Public surface (what players see)
    /  /about /services /team /careers /contact      company site (/team = employee directory)
    /public  /public/login                           regular customer platform (decoy login)
    /knownet  /knownet/<handle>                      fictional social network
    /robots.txt  /public/robots.txt

## Run locally
    pip install -r requirements.txt
    python api/index.py            # http://localhost:8080

## Deploy (Vercel)
Import the repo (Framework: Other), set `FLAG` and `SECRET_KEY` (see `.env.example`), deploy.
Remove `SOLUTION.md` and `.env` from the deployed repo.

## Notes for instructors
- The NPC (rmdn) is a deterministic rule engine, so no AI key or network is needed and behaviour is identical for every player. `npc_configs/*.md` document the same behaviour and can be used as a system prompt if you prefer an LLM.
- Accounts created via the persistence feature live in memory (mirrored to a temp file). On serverless hosts they may reset on cold starts; that is fine for a training box. Run on a VM/container for a stable state.
- Chat state is stored in the player's signed session cookie, so each player has an independent conversation.
- There is no rate limiting on logins; add one if you host this publicly.
