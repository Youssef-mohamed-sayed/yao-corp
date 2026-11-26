# yao-corp (Yaoguai CTF machine)

Difficulty: Easy. Category: Web / password guessing. One flag.

## Run
    docker compose up -d --build        # http://localhost:8080
    # or without Docker:
    python3 app.py                      # PORT env to change the port

## Files
- app.py: the whole web app (stdlib only)
- flag.txt: the flag (replace before publishing)
- wordlist.txt: optional wordlist you can give players
- WRITEUP.md: solution (admin only, do not publish)

## Reset
Sessions live in memory. Restart the container to clear them.
