# YaoCorp CTF: Penetration Test Report

**Analyst:** `[YOUR NAME / HANDLE]`
**Date:** `[YYYY-MM-DD]`
**Target:** YaoCorp training environment (fictional)
**Total time spent:** `[HH:MM]`

> **Redaction rules before you submit**
> - Passwords and secrets: show only the first 2 characters, then `****` (e.g. `mo****`).
> - The flag: replace with `YAO{REDACTED}`. Describe *where* you found it instead.
> - Personal data (names, emails, phone, addresses, IDs, DOB): replace with `[REDACTED-PII]`.
> - Screenshots: black out the same items. Do not paste raw credentials anywhere in this file.
> - Delete every `[PLACEHOLDER]` hint and this box.

---

## 1. Executive summary
`[3-5 sentences, non-technical: what you reached, how far, and the overall risk.]`

**Highest access reached:** `[account / role]`
**Overall risk rating:** `[Low / Medium / High / Critical]`

## 2. Attack path overview
| # | Stage | Account / asset | Technique | Result |
|---|-------|-----------------|-----------|--------|
| 1 | Recon | `[public pages used]` | `[e.g. OSINT]` | `[what you learned]` |
| 2 | Initial access | `[account]` | `[technique]` | `[result]` |
| 3 | Privilege escalation | `[account]` | `[technique]` | `[result]` |
| 4 | Lateral movement | `[account]` | `[technique]` | `[result]` |
| 5 | Persistence | `[account created]` | `[technique]` | `[result]` |
| 6 | Exfiltration | `[data reached]` | `[technique]` | `[result]` |

## 3. Detailed findings

### Stage 1: Reconnaissance
- **What you looked at:** `[URLs / pages]`
- **Information gathered:** `[REDACTED-PII]` (kind of data: `[name / DOB / handle]`)
- **Why it mattered:** `[how it fed the next stage]`
- **Evidence:** `[screenshot, PII blacked out]`

### Stage 2: Initial access
- **How you found the entry point:** `[e.g. a file that hints at hidden paths]`
- **Credential used:** user `[username]`, password `[xx****]`
- **How the password was derived:** `[pattern, not the actual value]`
- **Evidence:** `[screenshot, secrets blacked out]`

### Stage 3: Privilege escalation
- **Target of the pretext:** `[who / which role]`
- **Pretext used (summary):** `[who you claimed to be, what story, which name you dropped]`
- **Number of exchanges needed:** `[n]`
- **Credential obtained:** user `[username]`, password `[xx****]`
- **Why it worked:** `[process gap]`
- **Evidence:** `[transcript excerpt, secrets redacted]`

### Stage 4: Lateral movement
- **Where you looked:** `[page / file]`
- **What you found:** `[type of data, e.g. credentials shared in chat]`
- **Account taken over:** user `[username]`, password `[xx****]`, role `[role]`
- **Evidence:** `[excerpt, secrets redacted]`

### Stage 5: Persistence
- **Feature abused:** `[page / function]`
- **Account created:** username `[name]`, role `[role]`, password `[xx****]`
- **Verification (logged in as new account?):** `[yes / no]`
- **Detection gaps:** `[e.g. missing audit logging]`

### Stage 6: Exfiltration / objective
- **Flag location:** `[page]`  **Flag:** `YAO{REDACTED}`
- **Other sensitive data reachable:** `[employee directory: number of records `[n]`, PII `[REDACTED-PII]`]`
- **Database credentials page:** `[reachable: yes/no; secrets REDACTED]`

## 4. Root-cause analysis
| Weakness | Stage | Category |
|----------|-------|----------|
| `[e.g. password built from public info]` | 2 | `[Weak credentials / OSINT]` |
| `[...]` | `[n]` | `[...]` |

## 5. Recommendations
| # | Fix | Addresses stage | Priority |
|---|-----|-----------------|----------|
| 1 | `[recommendation]` | `[n]` | `[H/M/L]` |
| 2 | `[recommendation]` | `[n]` | `[H/M/L]` |
| 3 | `[recommendation]` | `[n]` | `[H/M/L]` |

## 6. Timeline
| Time | Action |
|------|--------|
| `[HH:MM]` | `[action]` |

## 7. Self-check before submitting
- [ ] No full passwords anywhere (text or screenshots)
- [ ] Flag redacted
- [ ] No names, emails, phone numbers, addresses, IDs or DOB visible
- [ ] Every stage has a technique and a recommendation
- [ ] Removed all `[PLACEHOLDER]` text
