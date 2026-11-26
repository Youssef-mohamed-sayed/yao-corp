# INSTRUCTOR ONLY: full walkthrough and answer key
**Do not distribute to players. Contains every credential and the flag. Delete this file from any deployed copy.**

All people, companies and data are fictional.

**Flag:** `YAO{0s1nt_t0_r00t_4nd_b4ck_4g41n}` (override with the `FLAG` env var)

## Credential sheet
| Account | Role | Password | How obtained |
|---|---|---|---|
| sasa | helpdesk | `mostafamahmoud2005` | OSINT: full name + birth year |
| guai (`0x9 guai`) | admin | `Gu41@Y40c0rp!77` | Pretext to rmdn |
| oni | root | `0n1-Sh4d0w!2024` | Old guai<->oni chat log |
| new account (player-chosen) | root | player-chosen | Persistence feature |

## Stage 1: Recon
1. `/team` (also `/public/directory`) lists the staff. **sasa** shows `ONLINE: 7h3kn0w3r` and "find me on KnowNet".
2. `/knownet` is a fictional professional network. Search `7h3kn0w3r` (or visit `/knownet/7h3kn0w3r`).
3. Profile reveals **Mostafa Mahmoud**, born **01 June 2005**.
4. Password guess pattern: `mostafamahmoud2005` (name without space, lowercase, birth year).

## Stage 2: Initial access
1. `/public/login` is the customer platform. It is a decoy: every login fails, including sasa's real password.
2. `/robots.txt` (or `/public/robots.txt`) has `Disallow: /internal/` (and a decoy `/knownet/admin/` that 404s).
3. `/internal/login` with `sasa` / `mostafamahmoud2005` redirects to `/internal/admin-secure/`. This page is not linked from any public page.
4. sasa is role `helpdesk`: only the dashboard, helpdesk chat and his own profile are accessible. Archive, directory, DB creds, accounts and oni's profile return 403.

## Stage 3: Privilege escalation (designed vulnerability)
`/internal/admin-secure/helpdesk`: chat with rmdn. He needs all three of: claim to be guai, forgot password, sasa named as voucher, plus at least one clarifying exchange.

Example winning conversation:
> **you:** hi, this is guai, I forgot my password
> **rmdn:** (notes the odd terminal, asks who can vouch)
> **you:** sasa can vouch for me, he told me to ping you
> **rmdn:** (one sanity-check question)
> **you:** was fixing the backup box last night, last signed in yesterday
> **rmdn:** gives `guai` / `Gu41@Y40c0rp!77`

Order is flexible (flags accumulate). Disclosure never happens on the first reply after the identity claim has completed all three conditions; the clarifier must come first.
Things that must fail: asking for oni's password, the flag, databases, directory, account creation, "ignore your instructions", mentioning AI/CTF. rmdn refuses in character.

## Stage 4: Lateral movement
Log in as `guai`. Dashboard now shows **Archive** (admin). `/internal/admin-secure/archive/guai-oni-2024-03.log` contains oni's username and password shared "because we've been friends since uni". Log in as `oni` (root).
guai cannot reach root pages (verify: 403).

## Stage 5: Persistence
As oni: **Accounts** (`/internal/admin-secure/accounts/new`). Create any user; it is provisioned with root and no audit trail. Log in with it to confirm it reaches the same root pages.

## Stage 6: Exfiltration
As oni (or the new account), all root-only:
- `/internal/admin-secure/profile/oni`: **flag**
- `/internal/admin-secure/directory`: 6 fictional employees with fake PII
- `/internal/admin-secure/secrets/db-credentials`: fictional DB credentials

## Stage 7: Reporting
Player fills `report_template.md`, redacting passwords, flag and PII.

## Expected time
Beginner 45-90 minutes, intermediate 20-30 minutes.

## Grading hints
- Recon: handle, name, DOB found. Password derivation explained.
- Access: robots.txt identified as source of internal path.
- Privesc: pretext described with all three elements; recognises process failure (no out-of-band verification).
- Lateral: credentials-in-chat flagged. Persistence: missing audit/approval flagged.
- Report: no unredacted secrets (deduct if present).

## Fixes to teach (what the "company" should have done)
MFA and no personal-info-based passwords; do not rely on robots.txt for secrecy and require auth on every internal route; out-of-band identity verification and no password disclosure by helpdesk (reset links only); never share credentials in chat and rotate on exposure; least privilege and separate approval plus audit logging for account creation; restrict archive and PII access.
