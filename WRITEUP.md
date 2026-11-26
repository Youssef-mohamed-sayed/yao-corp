# yao-corp: solution (admin only)

1. Recon: the Team page lists Zaady (CEO), Rmdn (Deputy CEO), El-7anklees (Head of IT), el-batta (Operations Assistant).
2. /portal: login as el-batta with el-batta123 (weak, name-based). Profile reveals the nickname/2024 -> hanklees2024.
3. /portal as el-7anklees / hanklees2024. Profile: company yaocorp + lucky number 77.
4. /portal as rmdn / yaocorp@77. Profile has a link to the Executive Portal (/exec) and shows boss Zaady, founded 2024, company yaocorp.
5. /exec as zaady / Zaady@yaocorp2024 -> /exec/flag shows the flag.

Alternative: brute-force each login with wordlist.txt.
Estimated time: 20-30 minutes for a beginner.
