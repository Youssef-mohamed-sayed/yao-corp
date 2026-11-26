# yao-corp (Yaoguai CTF machine)

Difficulty: Easy. Category: Web / password guessing. One flag.

## Structure
    api/index.py        Flask app (Vercel serverless entry)
    templates/          Jinja templates + style.css + logo.svg
    vercel.json         routes everything to api/index.py
    requirements.txt    Flask
    wordlist.txt        optional wordlist for players
    WRITEUP.md          solution (admin only, remove before sharing)

## Run locally
    pip install -r requirements.txt
    python api/index.py          # http://localhost:8080

## Deploy on Vercel
1. Push this repo to GitHub, import it in Vercel (Framework: Other).
2. Add environment variables: FLAG and SECRET_KEY (see .env.example).
3. Deploy.
