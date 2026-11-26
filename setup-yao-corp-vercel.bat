@echo off
setlocal
title YaoCorp CTF setup
cd /d "%~dp0"

if not exist "api" mkdir "api"
if not exist "templates" mkdir "templates"

echo Creating .env.example
if exist ".env.example.b64" del ".env.example.b64"
>>".env.example.b64" echo IyBTZXQgdGhlc2UgaW4gVmVyY2VsOiBQcm9qZWN0IFNldHRpbmdzIC0+IEVudmlyb25tZW50
>>".env.example.b64" echo IFZhcmlhYmxlcw0KRkxBRz1ZQU97ejQ0ZHlfdGgzX2IxZ19iMHNzfQ0KU0VDUkVUX0tFWT1j
>>".env.example.b64" echo aGFuZ2UtbWUtdG8tYS1sb25nLXJhbmRvbS1zdHJpbmcNCg==
certutil -f -decode ".env.example.b64" ".env.example" >nul
del ".env.example.b64"

echo Creating .gitignore
if exist ".gitignore.b64" del ".gitignore.b64"
>>".gitignore.b64" echo X19weWNhY2hlX18vDQoqLnB5Yw0KLnZlbnYvDQouZW52DQoudmVyY2VsLw0K
certutil -f -decode ".gitignore.b64" ".gitignore" >nul
del ".gitignore.b64"

echo Creating README.md
if exist "README.md.b64" del "README.md.b64"
>>"README.md.b64" echo IyB5YW8tY29ycCAoWWFvZ3VhaSBDVEYgbWFjaGluZSkNCg0KRGlmZmljdWx0eTogRWFzeS4g
>>"README.md.b64" echo Q2F0ZWdvcnk6IFdlYiAvIHBhc3N3b3JkIGd1ZXNzaW5nLiBPbmUgZmxhZy4NCg0KIyMgU3Ry
>>"README.md.b64" echo dWN0dXJlDQogICAgYXBpL2luZGV4LnB5ICAgICAgICBGbGFzayBhcHAgKFZlcmNlbCBzZXJ2
>>"README.md.b64" echo ZXJsZXNzIGVudHJ5KQ0KICAgIHRlbXBsYXRlcy8gICAgICAgICAgSmluamEgdGVtcGxhdGVz
>>"README.md.b64" echo ICsgc3R5bGUuY3NzICsgbG9nby5zdmcNCiAgICB2ZXJjZWwuanNvbiAgICAgICAgIHJvdXRl
>>"README.md.b64" echo cyBldmVyeXRoaW5nIHRvIGFwaS9pbmRleC5weQ0KICAgIHJlcXVpcmVtZW50cy50eHQgICAg
>>"README.md.b64" echo Rmxhc2sNCiAgICB3b3JkbGlzdC50eHQgICAgICAgIG9wdGlvbmFsIHdvcmRsaXN0IGZvciBw
>>"README.md.b64" echo bGF5ZXJzDQogICAgV1JJVEVVUC5tZCAgICAgICAgICBzb2x1dGlvbiAoYWRtaW4gb25seSwg
>>"README.md.b64" echo cmVtb3ZlIGJlZm9yZSBzaGFyaW5nKQ0KDQojIyBSdW4gbG9jYWxseQ0KICAgIHBpcCBpbnN0
>>"README.md.b64" echo YWxsIC1yIHJlcXVpcmVtZW50cy50eHQNCiAgICBweXRob24gYXBpL2luZGV4LnB5ICAgICAg
>>"README.md.b64" echo ICAgICMgaHR0cDovL2xvY2FsaG9zdDo4MDgwDQoNCiMjIERlcGxveSBvbiBWZXJjZWwNCjEu
>>"README.md.b64" echo IFB1c2ggdGhpcyByZXBvIHRvIEdpdEh1YiwgaW1wb3J0IGl0IGluIFZlcmNlbCAoRnJhbWV3
>>"README.md.b64" echo b3JrOiBPdGhlcikuDQoyLiBBZGQgZW52aXJvbm1lbnQgdmFyaWFibGVzOiBGTEFHIGFuZCBT
>>"README.md.b64" echo RUNSRVRfS0VZIChzZWUgLmVudi5leGFtcGxlKS4NCjMuIERlcGxveS4NCg==
certutil -f -decode "README.md.b64" "README.md" >nul
del "README.md.b64"

echo Creating WRITEUP.md
if exist "WRITEUP.md.b64" del "WRITEUP.md.b64"
>>"WRITEUP.md.b64" echo IyB5YW8tY29ycDogc29sdXRpb24gKGFkbWluIG9ubHkpDQoNCjEuIFJlY29uOiB0aGUgVGVh
>>"WRITEUP.md.b64" echo bSBwYWdlIGxpc3RzIFphYWR5IChDRU8pLCBSbWRuIChEZXB1dHkgQ0VPKSwgRWwtN2Fua2xl
>>"WRITEUP.md.b64" echo ZXMgKEhlYWQgb2YgSVQpLCBlbC1iYXR0YSAoT3BlcmF0aW9ucyBBc3Npc3RhbnQpLg0KMi4g
>>"WRITEUP.md.b64" echo L3BvcnRhbDogbG9naW4gYXMgZWwtYmF0dGEgd2l0aCBlbC1iYXR0YTEyMyAod2VhaywgbmFt
>>"WRITEUP.md.b64" echo ZS1iYXNlZCkuIFByb2ZpbGUgcmV2ZWFscyB0aGUgbmlja25hbWUvMjAyNCAtPiBoYW5rbGVl
>>"WRITEUP.md.b64" echo czIwMjQuDQozLiAvcG9ydGFsIGFzIGVsLTdhbmtsZWVzIC8gaGFua2xlZXMyMDI0LiBQcm9m
>>"WRITEUP.md.b64" echo aWxlOiBjb21wYW55IHlhb2NvcnAgKyBsdWNreSBudW1iZXIgNzcuDQo0LiAvcG9ydGFsIGFz
>>"WRITEUP.md.b64" echo IHJtZG4gLyB5YW9jb3JwQDc3LiBQcm9maWxlIGhhcyBhIGxpbmsgdG8gdGhlIEV4ZWN1dGl2
>>"WRITEUP.md.b64" echo ZSBQb3J0YWwgKC9leGVjKSBhbmQgc2hvd3MgYm9zcyBaYWFkeSwgZm91bmRlZCAyMDI0LCBj
>>"WRITEUP.md.b64" echo b21wYW55IHlhb2NvcnAuDQo1LiAvZXhlYyBhcyB6YWFkeSAvIFphYWR5QHlhb2NvcnAyMDI0
>>"WRITEUP.md.b64" echo IC0+IC9leGVjL2ZsYWcgc2hvd3MgdGhlIGZsYWcuDQoNCkFsdGVybmF0aXZlOiBicnV0ZS1m
>>"WRITEUP.md.b64" echo b3JjZSBlYWNoIGxvZ2luIHdpdGggd29yZGxpc3QudHh0Lg0KRXN0aW1hdGVkIHRpbWU6IDIw
>>"WRITEUP.md.b64" echo LTMwIG1pbnV0ZXMgZm9yIGEgYmVnaW5uZXIuDQo=
certutil -f -decode "WRITEUP.md.b64" "WRITEUP.md" >nul
del "WRITEUP.md.b64"

echo Creating api\index.py
if exist "api\index.py.b64" del "api\index.py.b64"
>>"api\index.py.b64" echo aW1wb3J0IG9zDQpmcm9tIGZsYXNrIGltcG9ydCBGbGFzaywgcmVuZGVyX3RlbXBsYXRlLCBy
>>"api\index.py.b64" echo ZXF1ZXN0LCBzZXNzaW9uLCByZWRpcmVjdCwgdXJsX2Zvcg0KDQphcHAgPSBGbGFzayhfX25h
>>"api\index.py.b64" echo bWVfXywgdGVtcGxhdGVfZm9sZGVyPSIuLi90ZW1wbGF0ZXMiKQ0KYXBwLnNlY3JldF9rZXkg
>>"api\index.py.b64" echo PSBvcy5lbnZpcm9uLmdldCgiU0VDUkVUX0tFWSIsICJ5YW9jb3JwLWRldi1zZWNyZXQtY2hh
>>"api\index.py.b64" echo bmdlLW1lIikNCmFwcC5jb25maWcudXBkYXRlKFNFU1NJT05fQ09PS0lFX0hUVFBPTkxZPVRy
>>"api\index.py.b64" echo dWUsIFNFU1NJT05fQ09PS0lFX1NBTUVTSVRFPSJMYXgiKQ0KDQpGTEFHID0gb3MuZW52aXJv
>>"api\index.py.b64" echo bi5nZXQoIkZMQUciLCAiWUFPe3o0NGR5X3RoM19iMWdfYjBzc30iKQ0KDQojIHVzZXJuYW1l
>>"api\index.py.b64" echo IC0+IChwYXNzd29yZCwgZGlzcGxheSBuYW1lLCByb2xlLCBwcm9maWxlIGJ1bGxldHMpDQpV
>>"api\index.py.b64" echo U0VSUyA9IHsNCiAgICAiZWwtYmF0dGEiOiAoImVsLWJhdHRhMTIzIiwgImVsLWJhdHRhIiwg
>>"api\index.py.b64" echo Ik9wZXJhdGlvbnMgQXNzaXN0YW50IiwgWw0KICAgICAgICAiSm9pbmVkIFlhb0NvcnAgaW4g
>>"api\index.py.b64" echo MjAyNCIsDQogICAgICAgICJOaWNrbmFtZSBhdCB3b3JrOiBoYW5rbGVlcycgbGl0dGxlIGhl
>>"api\index.py.b64" echo bHBlciIsDQogICAgICAgICJTaXRzIG5leHQgdG8gdGhlIElUIGRlc2ssIHJpZ2h0IGJlc2lk
>>"api\index.py.b64" echo ZSBFbC03YW5rbGVlcyAoZXZlcnlvbmUgY2FsbHMgaGltIGhhbmtsZWVzKSIsDQogICAgXSks
>>"api\index.py.b64" echo DQogICAgImVsLTdhbmtsZWVzIjogKCJoYW5rbGVlczIwMjQiLCAiRWwtN2Fua2xlZXMiLCAi
>>"api\index.py.b64" echo SGVhZCBvZiBJVCIsIFsNCiAgICAgICAgIkNvbXBhbnk6IHlhb2NvcnAiLA0KICAgICAgICAi
>>"api\index.py.b64" echo THVja3kgbnVtYmVyOiA3NyIsDQogICAgICAgICJSZXBvcnRzIGRpcmVjdGx5IHRvIFJtZG4g
>>"api\index.py.b64" echo KERlcHV0eSBDRU8pIiwNCiAgICAgICAgIk1vdHRvOiBoYXZlIHlvdSB0cmllZCB0dXJuaW5n
>>"api\index.py.b64" echo IGl0IG9mZiBhbmQgb24gYWdhaW4/IiwNCiAgICBdKSwNCiAgICAicm1kbiI6ICgieWFvY29y
>>"api\index.py.b64" echo cEA3NyIsICJSbWRuIiwgIkRlcHV0eSBDRU8iLCBbDQogICAgICAgICJCb3NzOiBaYWFkeSIs
>>"api\index.py.b64" echo DQogICAgICAgICJDb21wYW55IGZvdW5kZWQ6IDIwMjQiLA0KICAgICAgICAiQ29tcGFueTog
>>"api\index.py.b64" echo eWFvY29ycCIsDQogICAgICAgICJIYXMgYWNjZXNzIHRvIHRoZSBFeGVjdXRpdmUgUG9ydGFs
>>"api\index.py.b64" echo IiwNCiAgICBdKSwNCn0NCkVYRUNfVVNFUiwgRVhFQ19QQVNTID0gInphYWR5IiwgIlphYWR5
>>"api\index.py.b64" echo QHlhb2NvcnAyMDI0Ig0KDQpURUFNID0gWw0KICAgICgiWiIsICJaYWFkeSIsICJDaGllZiBF
>>"api\index.py.b64" echo eGVjdXRpdmUgT2ZmaWNlciIsICJGb3VuZGVyIG9mIFlhb0NvcnAuIEJpZy1waWN0dXJlIHBl
>>"api\index.py.b64" echo cnNvbi4iKSwNCiAgICAoIlIiLCAiUm1kbiIsICJEZXB1dHkgQ0VPIiwgIlJ1bnMgZGF5LXRv
>>"api\index.py.b64" echo LWRheSBvcGVyYXRpb25zIGFuZCBrZWVwcyBldmVyeXRoaW5nIG9uIHNjaGVkdWxlLiIpLA0K
>>"api\index.py.b64" echo ICAgICgiSCIsICJFbC03YW5rbGVlcyIsICJIZWFkIG9mIElUIiwgIktlZXBzIG91ciBzeXN0
>>"api\index.py.b64" echo ZW1zIHJ1bm5pbmcuIEtub3duIGZvciBmYXN0IGZpeGVzIGFuZCBsb25nIGNvZmZlZSBicmVh
>>"api\index.py.b64" echo a3MuIiksDQogICAgKCJCIiwgImVsLWJhdHRhIiwgIk9wZXJhdGlvbnMgQXNzaXN0YW50Iiwg
>>"api\index.py.b64" echo IkhhbmRsZXMgb3JkZXJzLCBzY2hlZHVsZXMgYW5kIGV2ZXJ5dGhpbmcgaW4gYmV0d2Vlbi4i
>>"api\index.py.b64" echo KSwNCl0NCkpPQlMgPSBbDQogICAgKCJMb2dpc3RpY3MgQ29vcmRpbmF0b3IiLCAiQ2Fpcm8g
>>"api\index.py.b64" echo LyBIeWJyaWQiKSwNCiAgICAoIkp1bmlvciBDbG91ZCBFbmdpbmVlciIsICJSZW1vdGUiKSwN
>>"api\index.py.b64" echo CiAgICAoIkN1c3RvbWVyIFN1Y2Nlc3MgQXNzb2NpYXRlIiwgIkNhaXJvIiksDQpdDQoNCg0K
>>"api\index.py.b64" echo QGFwcC5nZXQoIi8iKQ0KZGVmIGhvbWUoKToNCiAgICByZXR1cm4gcmVuZGVyX3RlbXBsYXRl
>>"api\index.py.b64" echo KCJob21lLmh0bWwiLCBhY3RpdmU9Ii8iKQ0KDQpAYXBwLmdldCgiL2Fib3V0IikNCmRlZiBh
>>"api\index.py.b64" echo Ym91dCgpOg0KICAgIHJldHVybiByZW5kZXJfdGVtcGxhdGUoImFib3V0Lmh0bWwiLCBhY3Rp
>>"api\index.py.b64" echo dmU9Ii9hYm91dCIpDQoNCkBhcHAuZ2V0KCIvc2VydmljZXMiKQ0KZGVmIHNlcnZpY2VzKCk6
>>"api\index.py.b64" echo DQogICAgcmV0dXJuIHJlbmRlcl90ZW1wbGF0ZSgic2VydmljZXMuaHRtbCIsIGFjdGl2ZT0i
>>"api\index.py.b64" echo L3NlcnZpY2VzIikNCg0KQGFwcC5nZXQoIi90ZWFtIikNCmRlZiB0ZWFtKCk6DQogICAgcmV0
>>"api\index.py.b64" echo dXJuIHJlbmRlcl90ZW1wbGF0ZSgidGVhbS5odG1sIiwgYWN0aXZlPSIvdGVhbSIsIHRlYW09
>>"api\index.py.b64" echo VEVBTSkNCg0KQGFwcC5nZXQoIi9jYXJlZXJzIikNCmRlZiBjYXJlZXJzKCk6DQogICAgcmV0
>>"api\index.py.b64" echo dXJuIHJlbmRlcl90ZW1wbGF0ZSgiY2FyZWVycy5odG1sIiwgYWN0aXZlPSIvY2FyZWVycyIs
>>"api\index.py.b64" echo IGpvYnM9Sk9CUykNCg0KQGFwcC5yb3V0ZSgiL2NvbnRhY3QiLCBtZXRob2RzPVsiR0VUIiwg
>>"api\index.py.b64" echo IlBPU1QiXSkNCmRlZiBjb250YWN0KCk6DQogICAgcmV0dXJuIHJlbmRlcl90ZW1wbGF0ZSgi
>>"api\index.py.b64" echo Y29udGFjdC5odG1sIiwgYWN0aXZlPSIvY29udGFjdCIsIHNlbnQ9cmVxdWVzdC5tZXRob2Qg
>>"api\index.py.b64" echo PT0gIlBPU1QiKQ0KDQoNCkBhcHAucm91dGUoIi9wb3J0YWwiLCBtZXRob2RzPVsiR0VUIiwg
>>"api\index.py.b64" echo IlBPU1QiXSkNCmRlZiBwb3J0YWwoKToNCiAgICBlcnIgPSBOb25lDQogICAgaWYgcmVxdWVz
>>"api\index.py.b64" echo dC5tZXRob2QgPT0gIlBPU1QiOg0KICAgICAgICB1ID0gcmVxdWVzdC5mb3JtLmdldCgidSIs
>>"api\index.py.b64" echo ICIiKS5zdHJpcCgpLmxvd2VyKCkNCiAgICAgICAgcCA9IHJlcXVlc3QuZm9ybS5nZXQoInAi
>>"api\index.py.b64" echo LCAiIikNCiAgICAgICAgaWYgdSBpbiBVU0VSUyBhbmQgVVNFUlNbdV1bMF0gPT0gcDoNCiAg
>>"api\index.py.b64" echo ICAgICAgICAgIHNlc3Npb24uY2xlYXIoKQ0KICAgICAgICAgICAgc2Vzc2lvblsidSJdID0g
>>"api\index.py.b64" echo dQ0KICAgICAgICAgICAgcmV0dXJuIHJlZGlyZWN0KHVybF9mb3IoInByb2ZpbGUiKSkNCiAg
>>"api\index.py.b64" echo ICAgICAgZXJyID0gIkludmFsaWQgdXNlcm5hbWUgb3IgcGFzc3dvcmQiDQogICAgcmV0dXJu
>>"api\index.py.b64" echo IHJlbmRlcl90ZW1wbGF0ZSgicG9ydGFsLmh0bWwiLCBlcnI9ZXJyKSwgKDQwMSBpZiBlcnIg
>>"api\index.py.b64" echo ZWxzZSAyMDApDQoNCkBhcHAuZ2V0KCIvcHJvZmlsZSIpDQpkZWYgcHJvZmlsZSgpOg0KICAg
>>"api\index.py.b64" echo IHUgPSBzZXNzaW9uLmdldCgidSIpDQogICAgaWYgdSBub3QgaW4gVVNFUlM6DQogICAgICAg
>>"api\index.py.b64" echo IHJldHVybiByZWRpcmVjdCh1cmxfZm9yKCJwb3J0YWwiKSkNCiAgICBfLCBuYW1lLCByb2xl
>>"api\index.py.b64" echo LCBidWxsZXRzID0gVVNFUlNbdV0NCiAgICByZXR1cm4gcmVuZGVyX3RlbXBsYXRlKCJwcm9m
>>"api\index.py.b64" echo aWxlLmh0bWwiLCBuYW1lPW5hbWUsIHJvbGU9cm9sZSwgYnVsbGV0cz1idWxsZXRzLCBpc19y
>>"api\index.py.b64" echo bWRuPSh1ID09ICJybWRuIikpDQoNCg0KQGFwcC5yb3V0ZSgiL2V4ZWMiLCBtZXRob2RzPVsi
>>"api\index.py.b64" echo R0VUIiwgIlBPU1QiXSkNCmRlZiBleGVjdXRpdmUoKToNCiAgICBlcnIgPSBOb25lDQogICAg
>>"api\index.py.b64" echo aWYgcmVxdWVzdC5tZXRob2QgPT0gIlBPU1QiOg0KICAgICAgICB1ID0gcmVxdWVzdC5mb3Jt
>>"api\index.py.b64" echo LmdldCgidSIsICIiKS5zdHJpcCgpLmxvd2VyKCkNCiAgICAgICAgcCA9IHJlcXVlc3QuZm9y
>>"api\index.py.b64" echo bS5nZXQoInAiLCAiIikNCiAgICAgICAgaWYgdSA9PSBFWEVDX1VTRVIgYW5kIHAgPT0gRVhF
>>"api\index.py.b64" echo Q19QQVNTOg0KICAgICAgICAgICAgc2Vzc2lvbi5jbGVhcigpDQogICAgICAgICAgICBzZXNz
>>"api\index.py.b64" echo aW9uWyJ1Il0gPSBFWEVDX1VTRVINCiAgICAgICAgICAgIHJldHVybiByZWRpcmVjdCh1cmxf
>>"api\index.py.b64" echo Zm9yKCJleGVjX2ZsYWciKSkNCiAgICAgICAgZXJyID0gIkFjY2VzcyBkZW5pZWQiDQogICAg
>>"api\index.py.b64" echo cmV0dXJuIHJlbmRlcl90ZW1wbGF0ZSgiZXhlYy5odG1sIiwgZXJyPWVyciksICg0MDEgaWYg
>>"api\index.py.b64" echo ZXJyIGVsc2UgMjAwKQ0KDQpAYXBwLmdldCgiL2V4ZWMvZmxhZyIpDQpkZWYgZXhlY19mbGFn
>>"api\index.py.b64" echo KCk6DQogICAgaWYgc2Vzc2lvbi5nZXQoInUiKSAhPSBFWEVDX1VTRVI6DQogICAgICAgIHJl
>>"api\index.py.b64" echo dHVybiByZWRpcmVjdCh1cmxfZm9yKCJleGVjdXRpdmUiKSkNCiAgICByZXR1cm4gcmVuZGVy
>>"api\index.py.b64" echo X3RlbXBsYXRlKCJmbGFnLmh0bWwiLCBmbGFnPUZMQUcpDQoNCg0KQGFwcC5nZXQoIi9sb2dv
>>"api\index.py.b64" echo dXQiKQ0KZGVmIGxvZ291dCgpOg0KICAgIHNlc3Npb24uY2xlYXIoKQ0KICAgIHJldHVybiBy
>>"api\index.py.b64" echo ZWRpcmVjdCh1cmxfZm9yKCJob21lIikpDQoNCkBhcHAuZXJyb3JoYW5kbGVyKDQwNCkNCmRl
>>"api\index.py.b64" echo ZiBub3RfZm91bmQoXyk6DQogICAgcmV0dXJuIHJlbmRlcl90ZW1wbGF0ZSgiNDA0Lmh0bWwi
>>"api\index.py.b64" echo KSwgNDA0DQoNCg0KaWYgX19uYW1lX18gPT0gIl9fbWFpbl9fIjoNCiAgICBhcHAucnVuKGhv
>>"api\index.py.b64" echo c3Q9IjAuMC4wLjAiLCBwb3J0PWludChvcy5lbnZpcm9uLmdldCgiUE9SVCIsIDgwODApKSkN
>>"api\index.py.b64" echo Cg==
certutil -f -decode "api\index.py.b64" "api\index.py" >nul
del "api\index.py.b64"

echo Creating requirements.txt
if exist "requirements.txt.b64" del "requirements.txt.b64"
>>"requirements.txt.b64" echo Rmxhc2s+PTMuMA0K
certutil -f -decode "requirements.txt.b64" "requirements.txt" >nul
del "requirements.txt.b64"

echo Creating templates\404.html
if exist "templates\404.html.b64" del "templates\404.html.b64"
>>"templates\404.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1Ob3QgZm91bmR7
>>"templates\404.html.b64" echo JSBlbmRibG9jayAlfQ0KeyUgYmxvY2sgYm9keSAlfQ0KPHNlY3Rpb24+PGRpdiBjbGFzcz0i
>>"templates\404.html.b64" echo bGFiZWwiPi8vIDQwNDwvZGl2PjxoMj5QYWdlIG5vdCBmb3VuZDwvaDI+PHAgY2xhc3M9InN1
>>"templates\404.html.b64" echo YiI+VGhlIHBhZ2UgeW91IGFyZSBsb29raW5nIGZvciBkb2VzIG5vdCBleGlzdC48L3A+PGEg
>>"templates\404.html.b64" echo Y2xhc3M9ImN0YSIgaHJlZj0iLyIgc3R5bGU9Im1hcmdpbjowIj5CYWNrIGhvbWU8L2E+PC9z
>>"templates\404.html.b64" echo ZWN0aW9uPg0KeyUgZW5kYmxvY2sgJX0NCg==
certutil -f -decode "templates\404.html.b64" "templates\404.html" >nul
del "templates\404.html.b64"

echo Creating templates\about.html
if exist "templates\about.html.b64" del "templates\about.html.b64"
>>"templates\about.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1BYm91dHslIGVu
>>"templates\about.html.b64" echo ZGJsb2NrICV9DQp7JSBibG9jayBib2R5ICV9DQo8c2VjdGlvbj4NCiAgPGRpdiBjbGFzcz0i
>>"templates\about.html.b64" echo bGFiZWwiPi8vIEFib3V0PC9kaXY+DQogIDxoMj5BYm91dCBZYW9Db3JwPC9oMj4NCiAgPHAg
>>"templates\about.html.b64" echo Y2xhc3M9InN1YiI+V2hvIHdlIGFyZTwvcD4NCiAgPHA+WWFvQ29ycCB3YXMgZm91bmRlZCBp
>>"templates\about.html.b64" echo biAyMDI0IHdpdGggYSBzaW1wbGUgaWRlYTogc21hbGwgYW5kIG1pZC1zaXplIGNvbXBhbmll
>>"templates\about.html.b64" echo cyBkZXNlcnZlIHRoZSBzYW1lIGxvZ2lzdGljcyBhbmQgY2xvdWQgdG9vbHMgYXMgYmlnIGVu
>>"templates\about.html.b64" echo dGVycHJpc2VzLiBXZSBzdGFydGVkIHdpdGggZm91ciBwZW9wbGUgYW5kIGEgc2hhcmVkIGRl
>>"templates\about.html.b64" echo c2ssIGFuZCB3ZSBzdGlsbCB3b3JrIGxpa2UgYSBzbWFsbCB0ZWFtLjwvcD4NCiAgPHA+T3Vy
>>"templates\about.html.b64" echo IG1pc3Npb24gaXMgdG8gbWFrZSBtb3ZpbmcgdGhpbmdzLCBwaHlzaWNhbCBvciBkaWdpdGFs
>>"templates\about.html.b64" echo LCBib3JpbmcgYW5kIHJlbGlhYmxlLiBPdXIgdmFsdWVzOiBiZSBjdXJpb3VzLCBrZWVwIHBy
>>"templates\about.html.b64" echo b21pc2VzLCByZWJvb3QgaXQgYmVmb3JlIHlvdSBwYW5pYy48L3A+DQo8L3NlY3Rpb24+DQp7
>>"templates\about.html.b64" echo JSBlbmRibG9jayAlfQ0K
certutil -f -decode "templates\about.html.b64" "templates\about.html" >nul
del "templates\about.html.b64"

echo Creating templates\base.html
if exist "templates\base.html.b64" del "templates\base.html.b64"
>>"templates\base.html.b64" echo PCFkb2N0eXBlIGh0bWw+DQo8aHRtbCBsYW5nPSJlbiI+DQo8aGVhZD4NCjxtZXRhIGNoYXJz
>>"templates\base.html.b64" echo ZXQ9InV0Zi04Ij4NCjxtZXRhIG5hbWU9InZpZXdwb3J0IiBjb250ZW50PSJ3aWR0aD1kZXZp
>>"templates\base.html.b64" echo Y2Utd2lkdGgsaW5pdGlhbC1zY2FsZT0xIj4NCjxsaW5rIHJlbD0icHJlY29ubmVjdCIgaHJl
>>"templates\base.html.b64" echo Zj0iaHR0cHM6Ly9mb250cy5nb29nbGVhcGlzLmNvbSI+DQo8bGluayBocmVmPSJodHRwczov
>>"templates\base.html.b64" echo L2ZvbnRzLmdvb2dsZWFwaXMuY29tL2NzczI/ZmFtaWx5PUpldEJyYWlucytNb25vOndnaHRA
>>"templates\base.html.b64" echo NDAwOzcwMCZmYW1pbHk9U3BhY2UrR3JvdGVzazp3Z2h0QDQwMDs3MDAmZGlzcGxheT1zd2Fw
>>"templates\base.html.b64" echo IiByZWw9InN0eWxlc2hlZXQiPg0KPHRpdGxlPnslIGJsb2NrIHRpdGxlICV9WWFvQ29ycHsl
>>"templates\base.html.b64" echo IGVuZGJsb2NrICV9IHwgWWFvQ29ycDwvdGl0bGU+DQo8c3R5bGU+eyUgaW5jbHVkZSAnc3R5
>>"templates\base.html.b64" echo bGUuY3NzJyAlfTwvc3R5bGU+DQo8L2hlYWQ+DQo8Ym9keT4NCjxuYXY+DQogIDxhIGNsYXNz
>>"templates\base.html.b64" echo PSJicmFuZCIgaHJlZj0iLyI+eyUgaW5jbHVkZSAnbG9nby5zdmcnICV9WUFPQ09SUDwvYT4N
>>"templates\base.html.b64" echo CiAgPGRpdiBjbGFzcz0ibGlua3MiPg0KICAgIHslIGZvciBocmVmLCBsYWJlbCBpbiBbKCcv
>>"templates\base.html.b64" echo JywgJ0hvbWUnKSwgKCcvYWJvdXQnLCAnQWJvdXQnKSwgKCcvc2VydmljZXMnLCAnU2Vydmlj
>>"templates\base.html.b64" echo ZXMnKSwgKCcvdGVhbScsICdUZWFtJyksICgnL2NhcmVlcnMnLCAnQ2FyZWVycycpLCAoJy9j
>>"templates\base.html.b64" echo b250YWN0JywgJ0NvbnRhY3QnKV0gJX0NCiAgICAgIDxhIGhyZWY9Int7IGhyZWYgfX0ieyUg
>>"templates\base.html.b64" echo aWYgYWN0aXZlID09IGhyZWYgJX0gY2xhc3M9Im9uInslIGVuZGlmICV9Pnt7IGxhYmVsIH19
>>"templates\base.html.b64" echo PC9hPg0KICAgIHslIGVuZGZvciAlfQ0KICAgIDxhIGNsYXNzPSJidG4gcmVkIiBocmVmPSIv
>>"templates\base.html.b64" echo cG9ydGFsIj5FbXBsb3llZSBQb3J0YWw8L2E+DQogIDwvZGl2Pg0KPC9uYXY+DQp7JSBibG9j
>>"templates\base.html.b64" echo ayBib2R5ICV9eyUgZW5kYmxvY2sgJX0NCjxkaXYgY2xhc3M9InN0cmlwIj57JSBmb3IgaSBp
>>"templates\base.html.b64" echo biByYW5nZSg0KSAlfTxzcGFuPllBT0NPUlA8L3NwYW4+PHNwYW4+54mp5rWBPC9zcGFuPjxz
>>"templates\base.html.b64" echo cGFuPuS6kTwvc3Bhbj48c3Bhbj7oh6rliqg8L3NwYW4+eyUgZW5kZm9yICV9PC9kaXY+DQo8
>>"templates\base.html.b64" echo Zm9vdGVyPg0KICA8c3Bhbj4mY29weTsgMjAyNCBZQU9DT1JQIExURC4gQUxMIFJJR0hUUyBS
>>"templates\base.html.b64" echo RVNFUlZFRC48L3NwYW4+DQogIDxzcGFuPjxhIGhyZWY9Ii9hYm91dCI+QUJPVVQ8L2E+PGEg
>>"templates\base.html.b64" echo aHJlZj0iL2NvbnRhY3QiPkNPTlRBQ1Q8L2E+PGEgaHJlZj0iL3BvcnRhbCI+RU1QTE9ZRUUg
>>"templates\base.html.b64" echo UE9SVEFMPC9hPjwvc3Bhbj4NCjwvZm9vdGVyPg0KPC9ib2R5Pg0KPC9odG1sPg0K
certutil -f -decode "templates\base.html.b64" "templates\base.html" >nul
del "templates\base.html.b64"

echo Creating templates\careers.html
if exist "templates\careers.html.b64" del "templates\careers.html.b64"
>>"templates\careers.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1DYXJlZXJzeyUg
>>"templates\careers.html.b64" echo ZW5kYmxvY2sgJX0NCnslIGJsb2NrIGJvZHkgJX0NCjxzZWN0aW9uPg0KICA8ZGl2IGNsYXNz
>>"templates\careers.html.b64" echo PSJsYWJlbCI+Ly8gQ2FyZWVyczwvZGl2Pg0KICA8aDI+T3BlbiBwb3NpdGlvbnM8L2gyPg0K
>>"templates\careers.html.b64" echo ICA8cCBjbGFzcz0ic3ViIj5Db21lIGJ1aWxkIHdpdGggdXMuPC9wPg0KICA8ZGl2IGNsYXNz
>>"templates\careers.html.b64" echo PSJncmlkIiBzdHlsZT0iZGlzcGxheTpibG9jayI+DQogICAgeyUgZm9yIHRpdGxlLCBwbGFj
>>"templates\careers.html.b64" echo ZSBpbiBqb2JzICV9DQogICAgPGRpdiBjbGFzcz0iam9iIj48ZGl2PjxoMz57eyB0aXRsZSB9
>>"templates\careers.html.b64" echo fTwvaDM+PHA+e3sgcGxhY2UgfX08L3A+PC9kaXY+PGEgaHJlZj0iL2NvbnRhY3QiPkFQUExZ
>>"templates\careers.html.b64" echo ICZyYXJyOzwvYT48L2Rpdj4NCiAgICB7JSBlbmRmb3IgJX0NCiAgPC9kaXY+DQo8L3NlY3Rp
>>"templates\careers.html.b64" echo b24+DQp7JSBlbmRibG9jayAlfQ0K
certutil -f -decode "templates\careers.html.b64" "templates\careers.html" >nul
del "templates\careers.html.b64"

echo Creating templates\contact.html
if exist "templates\contact.html.b64" del "templates\contact.html.b64"
>>"templates\contact.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1Db250YWN0eyUg
>>"templates\contact.html.b64" echo ZW5kYmxvY2sgJX0NCnslIGJsb2NrIGJvZHkgJX0NCjxzZWN0aW9uPg0KICA8ZGl2IGNsYXNz
>>"templates\contact.html.b64" echo PSJsYWJlbCI+Ly8gQ29udGFjdDwvZGl2Pg0KICA8aDI+Q29udGFjdCB1czwvaDI+DQogIDxw
>>"templates\contact.html.b64" echo IGNsYXNzPSJzdWIiPldlIHVzdWFsbHkgcmVwbHkgd2l0aGluIG9uZSBidXNpbmVzcyBkYXku
>>"templates\contact.html.b64" echo PC9wPg0KICA8ZGl2IGNsYXNzPSJsb2dpbiIgc3R5bGU9Im1hcmdpbjowIj4NCiAgICB7JSBp
>>"templates\contact.html.b64" echo ZiBzZW50ICV9PHAgY2xhc3M9InNtIj5UaGFua3MhIFdlIHJlY2VpdmVkIHlvdXIgbWVzc2Fn
>>"templates\contact.html.b64" echo ZS48L3A+eyUgZW5kaWYgJX0NCiAgICA8Zm9ybSBtZXRob2Q9InBvc3QiIGFjdGlvbj0iL2Nv
>>"templates\contact.html.b64" echo bnRhY3QiPg0KICAgICAgPGxhYmVsPk5hbWU8L2xhYmVsPjxpbnB1dCBuYW1lPSJuIj4NCiAg
>>"templates\contact.html.b64" echo ICAgIDxsYWJlbD5FbWFpbDwvbGFiZWw+PGlucHV0IG5hbWU9ImUiPg0KICAgICAgPGxhYmVs
>>"templates\contact.html.b64" echo Pk1lc3NhZ2U8L2xhYmVsPjx0ZXh0YXJlYSBuYW1lPSJtIiByb3dzPSI0Ij48L3RleHRhcmVh
>>"templates\contact.html.b64" echo Pg0KICAgICAgPGJ1dHRvbj5TZW5kIG1lc3NhZ2U8L2J1dHRvbj4NCiAgICA8L2Zvcm0+DQog
>>"templates\contact.html.b64" echo IDwvZGl2Pg0KICA8cCBzdHlsZT0ibWFyZ2luLXRvcDoyNHB4Ij5FbWFpbDogaGVsbG9AeWFv
>>"templates\contact.html.b64" echo Y29ycC5leGFtcGxlPGJyPlBob25lOiArMjAgMTAwIDAwMCAwMDAwPGJyPkFkZHJlc3M6IDE0
>>"templates\contact.html.b64" echo IE5pbGUgU3RyZWV0LCBDYWlybywgRWd5cHQ8L3A+DQo8L3NlY3Rpb24+DQp7JSBlbmRibG9j
>>"templates\contact.html.b64" echo ayAlfQ0K
certutil -f -decode "templates\contact.html.b64" "templates\contact.html" >nul
del "templates\contact.html.b64"

echo Creating templates\exec.html
if exist "templates\exec.html.b64" del "templates\exec.html.b64"
>>"templates\exec.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1FeGVjdXRpdmUg
>>"templates\exec.html.b64" echo UG9ydGFseyUgZW5kYmxvY2sgJX0NCnslIGJsb2NrIGJvZHkgJX0NCjxkaXYgY2xhc3M9ImV4
>>"templates\exec.html.b64" echo ZWMiPg0KICA8ZGl2IGNsYXNzPSJsb2dpbiI+DQogICAgPGgxPkV4ZWN1dGl2ZSBQb3J0YWw8
>>"templates\exec.html.b64" echo L2gxPg0KICAgIDxwIGNsYXNzPSJzbSIgc3R5bGU9ImNvbG9yOiM5YTlhOWE7Zm9udC1zaXpl
>>"templates\exec.html.b64" echo OjEycHgiPlJlc3RyaWN0ZWQuIEV4ZWN1dGl2ZSBhY2Nlc3Mgb25seS48L3A+DQogICAgeyUg
>>"templates\exec.html.b64" echo aWYgZXJyICV9PHAgY2xhc3M9ImVyciI+e3sgZXJyIH19PC9wPnslIGVuZGlmICV9DQogICAg
>>"templates\exec.html.b64" echo PGZvcm0gbWV0aG9kPSJwb3N0IiBhY3Rpb249Ii9leGVjIj4NCiAgICAgIDxsYWJlbD5Vc2Vy
>>"templates\exec.html.b64" echo bmFtZTwvbGFiZWw+PGlucHV0IG5hbWU9InUiIGF1dG9mb2N1cyBhdXRvY29tcGxldGU9Im9m
>>"templates\exec.html.b64" echo ZiI+DQogICAgICA8bGFiZWw+UGFzc3dvcmQ8L2xhYmVsPjxpbnB1dCBuYW1lPSJwIiB0eXBl
>>"templates\exec.html.b64" echo PSJwYXNzd29yZCI+DQogICAgICA8YnV0dG9uPlNpZ24gaW48L2J1dHRvbj4NCiAgICA8L2Zv
>>"templates\exec.html.b64" echo cm0+DQogIDwvZGl2Pg0KPC9kaXY+DQp7JSBlbmRibG9jayAlfQ0K
certutil -f -decode "templates\exec.html.b64" "templates\exec.html" >nul
del "templates\exec.html.b64"

echo Creating templates\flag.html
if exist "templates\flag.html.b64" del "templates\flag.html.b64"
>>"templates\flag.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1FeGVjdXRpdmV7
>>"templates\flag.html.b64" echo JSBlbmRibG9jayAlfQ0KeyUgYmxvY2sgYm9keSAlfQ0KPGRpdiBjbGFzcz0iZXhlYyI+DQog
>>"templates\flag.html.b64" echo IDxkaXYgY2xhc3M9ImxvZ2luIj4NCiAgICA8aDE+V2VsY29tZSBiYWNrLCBaYWFkeTwvaDE+
>>"templates\flag.html.b64" echo DQogICAgPHA+SGVyZSBpcyB5b3VyIGZsYWc6PC9wPg0KICAgIDxwIGNsYXNzPSJmbGFnIj57
>>"templates\flag.html.b64" echo eyBmbGFnIH19PC9wPg0KICA8L2Rpdj4NCjwvZGl2Pg0KeyUgZW5kYmxvY2sgJX0NCg==
certutil -f -decode "templates\flag.html.b64" "templates\flag.html" >nul
del "templates\flag.html.b64"

echo Creating templates\home.html
if exist "templates\home.html.b64" del "templates\home.html.b64"
>>"templates\home.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1Ib21leyUgZW5k
>>"templates\home.html.b64" echo YmxvY2sgJX0NCnslIGJsb2NrIGJvZHkgJX0NCjxkaXYgY2xhc3M9Imhlcm8iPg0KICA8ZGl2
>>"templates\home.html.b64" echo Pg0KICAgIDxkaXYgY2xhc3M9InRhZyI+WyAwMCAvIExPR0lTVElDUyAmYW1wOyBDTE9VRCBd
>>"templates\home.html.b64" echo PC9kaXY+DQogICAgPGgxPk1vdmUgPGVtPmZhc3RlcjwvZW0+PGJyPndpdGggc21hcnRlciBz
>>"templates\home.html.b64" echo eXN0ZW1zLjwvaDE+DQogICAgPHA+WWFvQ29ycCBoZWxwcyBjb21wYW5pZXMgbW92ZSBnb29k
>>"templates\home.html.b64" echo cywgZGF0YSBhbmQgZGVjaXNpb25zLiBGb3VuZGVkIGluIDIwMjQsIHRydXN0ZWQgYnkgZ3Jv
>>"templates\home.html.b64" echo d2luZyB0ZWFtcyBhY3Jvc3MgdGhlIHJlZ2lvbi48L3A+DQogICAgPGEgY2xhc3M9ImN0YSIg
>>"templates\home.html.b64" echo aHJlZj0iL3NlcnZpY2VzIj5FeHBsb3JlIHNlcnZpY2VzICZyYXJyOzwvYT48YSBjbGFzcz0i
>>"templates\home.html.b64" echo Y3RhIG91dCIgaHJlZj0iL3RlYW0iPk1lZXQgdGhlIHRlYW08L2E+DQogIDwvZGl2Pg0KICA8
>>"templates\home.html.b64" echo ZGl2IGNsYXNzPSJtYXJrIj57JSBpbmNsdWRlICdsb2dvLnN2ZycgJX08L2Rpdj4NCjwvZGl2
>>"templates\home.html.b64" echo Pg0KPHNlY3Rpb24+DQogIDxkaXYgY2xhc3M9ImxhYmVsIj4vLyBXaGF0IHdlIGRvPC9kaXY+
>>"templates\home.html.b64" echo DQogIDxkaXYgY2xhc3M9ImdyaWQiPg0KICAgIDxkaXYgY2xhc3M9ImJveCI+PHNwYW4gY2xh
>>"templates\home.html.b64" echo c3M9ImthbmppIj7nianmtYE8L3NwYW4+PGRpdiBjbGFzcz0ibGFiZWwiPjAxIC8gRnJlaWdo
>>"templates\home.html.b64" echo dDwvZGl2PjxoMz5GcmVpZ2h0ICZhbXA7IExvZ2lzdGljczwvaDM+PHA+RG9vci10by1kb29y
>>"templates\home.html.b64" echo IHNoaXBwaW5nIHdpdGggbGl2ZSB0cmFja2luZyBhbmQgcHJlZGljdGFibGUgZGVsaXZlcnkg
>>"templates\home.html.b64" echo dGltZXMuPC9wPjwvZGl2Pg0KICAgIDxkaXYgY2xhc3M9ImJveCI+PHNwYW4gY2xhc3M9Imth
>>"templates\home.html.b64" echo bmppIj7kupE8L3NwYW4+PGRpdiBjbGFzcz0ibGFiZWwiPjAyIC8gQ2xvdWQ8L2Rpdj48aDM+
>>"templates\home.html.b64" echo Q2xvdWQgU29sdXRpb25zPC9oMz48cD5NaWdyYXRpb24sIGhvc3RpbmcgYW5kIG1hbmFnZWQg
>>"templates\home.html.b64" echo aW5mcmFzdHJ1Y3R1cmUgZm9yIHRlYW1zIHRoYXQgd2FudCB0byBmb2N1cyBvbiB0aGVpciBw
>>"templates\home.html.b64" echo cm9kdWN0LjwvcD48L2Rpdj4NCiAgICA8ZGl2IGNsYXNzPSJib3giPjxzcGFuIGNsYXNzPSJr
>>"templates\home.html.b64" echo YW5qaSI+6Ieq5YqoPC9zcGFuPjxkaXYgY2xhc3M9ImxhYmVsIj4wMyAvIEF1dG9tYXRpb248
>>"templates\home.html.b64" echo L2Rpdj48aDM+QnVzaW5lc3MgQXV0b21hdGlvbjwvaDM+PHA+Q3VzdG9tIGludGVybmFsIHRv
>>"templates\home.html.b64" echo b2xzIHRoYXQgcmVwbGFjZSBzcHJlYWRzaGVldHMgYW5kIG1hbnVhbCBmb2xsb3ctdXBzLjwv
>>"templates\home.html.b64" echo cD48L2Rpdj4NCiAgPC9kaXY+DQo8L3NlY3Rpb24+DQo8c2VjdGlvbj4NCiAgPGRpdiBjbGFz
>>"templates\home.html.b64" echo cz0ic3RhdHMiPjxkaXY+PGI+MjAyNDwvYj5Gb3VuZGVkPC9kaXY+PGRpdj48Yj40PC9iPkNv
>>"templates\home.html.b64" echo cmUgdGVhbTwvZGl2PjxkaXY+PGI+MTIwKzwvYj5DbGllbnRzIHNlcnZlZDwvZGl2PjxkaXY+
>>"templates\home.html.b64" echo PGI+OTkuOSU8L2I+VXB0aW1lPC9kaXY+PC9kaXY+DQo8L3NlY3Rpb24+DQo8c2VjdGlvbj4N
>>"templates\home.html.b64" echo CiAgPGRpdiBjbGFzcz0ibGFiZWwiPi8vIENhcmVlcnM8L2Rpdj4NCiAgPGgyPkpvaW4gdGhl
>>"templates\home.html.b64" echo IHRlYW08L2gyPg0KICA8cCBjbGFzcz0ic3ViIj5XZSBhcmUgYWx3YXlzIGxvb2tpbmcgZm9y
>>"templates\home.html.b64" echo IGN1cmlvdXMgcGVvcGxlLjwvcD4NCiAgPGEgY2xhc3M9ImN0YSIgaHJlZj0iL2NhcmVlcnMi
>>"templates\home.html.b64" echo IHN0eWxlPSJtYXJnaW46MCI+U2VlIG9wZW4gcm9sZXMgJnJhcnI7PC9hPg0KPC9zZWN0aW9u
>>"templates\home.html.b64" echo Pg0KeyUgZW5kYmxvY2sgJX0NCg==
certutil -f -decode "templates\home.html.b64" "templates\home.html" >nul
del "templates\home.html.b64"

echo Creating templates\logo.svg
if exist "templates\logo.svg.b64" del "templates\logo.svg.b64"
>>"templates\logo.svg.b64" echo PHN2ZyB2aWV3Qm94PSIwIDAgMTAwIDEwMCI+PHJlY3Qgd2lkdGg9IjEwMCIgaGVpZ2h0PSIx
>>"templates\logo.svg.b64" echo MDAiIGZpbGw9IiNkMDAyMWIiLz48cGF0aCBkPSJNMTggMzQgUTMwIDE4IDUwIDI2IFE3MCAx
>>"templates\logo.svg.b64" echo OCA4MiAzNCBRODAgNDggNzAgNTIgUTYwIDQwIDUwIDQ2IFE0MCA0MCAzMCA1MiBRMjAgNDgg
>>"templates\logo.svg.b64" echo MTggMzRaIiBmaWxsPSIjZmZmIi8+PHBhdGggZD0iTTI2IDY0IFE1MCA1NiA3NCA2NCBRNzAg
>>"templates\logo.svg.b64" echo ODIgNTAgODQgUTMwIDgyIDI2IDY0WiIgZmlsbD0iI2ZmZiIvPjxnIGZpbGw9IiNkMDAyMWIi
>>"templates\logo.svg.b64" echo PjxyZWN0IHg9IjMyIiB5PSI2NiIgd2lkdGg9IjYiIGhlaWdodD0iOCIvPjxyZWN0IHg9IjQy
>>"templates\logo.svg.b64" echo IiB5PSI2NiIgd2lkdGg9IjYiIGhlaWdodD0iMTAiLz48cmVjdCB4PSI1MiIgeT0iNjYiIHdp
>>"templates\logo.svg.b64" echo ZHRoPSI2IiBoZWlnaHQ9IjEwIi8+PHJlY3QgeD0iNjIiIHk9IjY2IiB3aWR0aD0iNiIgaGVp
>>"templates\logo.svg.b64" echo Z2h0PSI4Ii8+PC9nPjwvc3ZnPg==
certutil -f -decode "templates\logo.svg.b64" "templates\logo.svg" >nul
del "templates\logo.svg.b64"

echo Creating templates\portal.html
if exist "templates\portal.html.b64" del "templates\portal.html.b64"
>>"templates\portal.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1FbXBsb3llZSBQ
>>"templates\portal.html.b64" echo b3J0YWx7JSBlbmRibG9jayAlfQ0KeyUgYmxvY2sgYm9keSAlfQ0KPGRpdiBjbGFzcz0ibG9n
>>"templates\portal.html.b64" echo aW4iPg0KICA8aDE+RW1wbG95ZWUgUG9ydGFsPC9oMT4NCiAgPHAgY2xhc3M9InNtIiBzdHls
>>"templates\portal.html.b64" echo ZT0iY29sb3I6IzlhOWE5YTtmb250LXNpemU6MTJweCI+U2lnbiBpbiB3aXRoIHlvdXIgWWFv
>>"templates\portal.html.b64" echo Q29ycCBhY2NvdW50LjwvcD4NCiAgeyUgaWYgZXJyICV9PHAgY2xhc3M9ImVyciI+e3sgZXJy
>>"templates\portal.html.b64" echo IH19PC9wPnslIGVuZGlmICV9DQogIDxmb3JtIG1ldGhvZD0icG9zdCIgYWN0aW9uPSIvcG9y
>>"templates\portal.html.b64" echo dGFsIj4NCiAgICA8bGFiZWw+VXNlcm5hbWU8L2xhYmVsPjxpbnB1dCBuYW1lPSJ1IiBhdXRv
>>"templates\portal.html.b64" echo Zm9jdXMgYXV0b2NvbXBsZXRlPSJvZmYiPg0KICAgIDxsYWJlbD5QYXNzd29yZDwvbGFiZWw+
>>"templates\portal.html.b64" echo PGlucHV0IG5hbWU9InAiIHR5cGU9InBhc3N3b3JkIj4NCiAgICA8YnV0dG9uPlNpZ24gaW48
>>"templates\portal.html.b64" echo L2J1dHRvbj4NCiAgPC9mb3JtPg0KPC9kaXY+DQp7JSBlbmRibG9jayAlfQ0K
certutil -f -decode "templates\portal.html.b64" "templates\portal.html" >nul
del "templates\portal.html.b64"

echo Creating templates\profile.html
if exist "templates\profile.html.b64" del "templates\profile.html.b64"
>>"templates\profile.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1Qcm9maWxleyUg
>>"templates\profile.html.b64" echo ZW5kYmxvY2sgJX0NCnslIGJsb2NrIGJvZHkgJX0NCjxzZWN0aW9uPg0KICA8ZGl2IGNsYXNz
>>"templates\profile.html.b64" echo PSJsYWJlbCI+Ly8gRW1wbG95ZWUgUG9ydGFsPC9kaXY+DQogIDxoMj5XZWxjb21lLCB7eyBu
>>"templates\profile.html.b64" echo YW1lIH19PC9oMj4NCiAgPHAgY2xhc3M9InN1YiI+e3sgcm9sZSB9fTwvcD4NCiAgPGRpdiBj
>>"templates\profile.html.b64" echo bGFzcz0iYm94IiBzdHlsZT0iYm9yZGVyOjJweCBzb2xpZCAjZmZmO21heC13aWR0aDo1NjBw
>>"templates\profile.html.b64" echo eCI+DQogICAgPGgzPk15IHByb2ZpbGU8L2gzPg0KICAgIDx1bD57JSBmb3IgYiBpbiBidWxs
>>"templates\profile.html.b64" echo ZXRzICV9PGxpPnt7IGIgfX08L2xpPnslIGVuZGZvciAlfTwvdWw+DQogIDwvZGl2Pg0KICB7
>>"templates\profile.html.b64" echo JSBpZiBpc19ybWRuICV9PHAgc3R5bGU9Im1hcmdpbi10b3A6MjRweCI+PGEgY2xhc3M9ImN0
>>"templates\profile.html.b64" echo YSIgaHJlZj0iL2V4ZWMiIHN0eWxlPSJtYXJnaW46MCI+T3BlbiBFeGVjdXRpdmUgUG9ydGFs
>>"templates\profile.html.b64" echo ICZyYXJyOzwvYT48L3A+eyUgZW5kaWYgJX0NCiAgPHAgc3R5bGU9Im1hcmdpbi10b3A6MjRw
>>"templates\profile.html.b64" echo eCI+PGEgaHJlZj0iL2xvZ291dCI+TE9HT1VUPC9hPjwvcD4NCjwvc2VjdGlvbj4NCnslIGVu
>>"templates\profile.html.b64" echo ZGJsb2NrICV9DQo=
certutil -f -decode "templates\profile.html.b64" "templates\profile.html" >nul
del "templates\profile.html.b64"

echo Creating templates\services.html
if exist "templates\services.html.b64" del "templates\services.html.b64"
>>"templates\services.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1TZXJ2aWNlc3sl
>>"templates\services.html.b64" echo IGVuZGJsb2NrICV9DQp7JSBibG9jayBib2R5ICV9DQo8c2VjdGlvbj4NCiAgPGRpdiBjbGFz
>>"templates\services.html.b64" echo cz0ibGFiZWwiPi8vIFNlcnZpY2VzPC9kaXY+DQogIDxoMj5PdXIgc2VydmljZXM8L2gyPg0K
>>"templates\services.html.b64" echo ICA8cCBjbGFzcz0ic3ViIj5CdWlsdCBmb3IgZ3Jvd2luZyBidXNpbmVzc2VzLjwvcD4NCiAg
>>"templates\services.html.b64" echo PGRpdiBjbGFzcz0iZ3JpZCI+DQogICAgPGRpdiBjbGFzcz0iYm94Ij48aDM+RnJlaWdodCAm
>>"templates\services.html.b64" echo YW1wOyBMb2dpc3RpY3M8L2gzPjxwPkxvY2FsIGFuZCByZWdpb25hbCBkZWxpdmVyeSwgd2Fy
>>"templates\services.html.b64" echo ZWhvdXNpbmcgYW5kIHRyYWNraW5nLjwvcD48L2Rpdj4NCiAgICA8ZGl2IGNsYXNzPSJib3gi
>>"templates\services.html.b64" echo PjxoMz5DbG91ZCBIb3N0aW5nPC9oMz48cD5NYW5hZ2VkIHNlcnZlcnMsIGJhY2t1cHMgYW5k
>>"templates\services.html.b64" echo IG1vbml0b3JpbmcuPC9wPjwvZGl2Pg0KICAgIDxkaXYgY2xhc3M9ImJveCI+PGgzPklUIFN1
>>"templates\services.html.b64" echo cHBvcnQ8L2gzPjxwPk9uLWNhbGwgaGVscCBkZXNrIGZvciB5b3VyIHdob2xlIHRlYW0uPC9w
>>"templates\services.html.b64" echo PjwvZGl2Pg0KICAgIDxkaXYgY2xhc3M9ImJveCI+PGgzPkF1dG9tYXRpb248L2gzPjxwPkRh
>>"templates\services.html.b64" echo c2hib2FyZHMsIGZvcm1zIGFuZCB3b3JrZmxvd3MgdGFpbG9yZWQgdG8geW91ciBjb21wYW55
>>"templates\services.html.b64" echo LjwvcD48L2Rpdj4NCiAgPC9kaXY+DQo8L3NlY3Rpb24+DQp7JSBlbmRibG9jayAlfQ0K
certutil -f -decode "templates\services.html.b64" "templates\services.html" >nul
del "templates\services.html.b64"

echo Creating templates\style.css
if exist "templates\style.css.b64" del "templates\style.css.b64"
>>"templates\style.css.b64" echo DQoqe2JveC1zaXppbmc6Ym9yZGVyLWJveH06cm9vdHstLXJlZDojZDAwMjFiOy0tYmc6IzAw
>>"templates\style.css.b64" echo MDstLWZnOiNmZmY7LS1tdXQ6IzlhOWE5YTstLWxpbmU6IzI2MjYyNn0NCmJvZHl7bWFyZ2lu
>>"templates\style.css.b64" echo OjA7Zm9udC1mYW1pbHk6J1NwYWNlIEdyb3Rlc2snLCdIZWx2ZXRpY2EgTmV1ZScsQXJpYWws
>>"templates\style.css.b64" echo c2Fucy1zZXJpZjtjb2xvcjp2YXIoLS1mZyk7YmFja2dyb3VuZDp2YXIoLS1iZyk7bGluZS1o
>>"templates\style.css.b64" echo ZWlnaHQ6MS42fQ0KLm1vbm8sbmF2IC5saW5rcyBhLC50YWcsLmJ0bixidXR0b24sbGFiZWws
>>"templates\style.css.b64" echo LnNte2ZvbnQtZmFtaWx5OidKZXRCcmFpbnMgTW9ubycsJ1NGTW9uby1SZWd1bGFyJyxDb25z
>>"templates\style.css.b64" echo b2xhcyxtb25vc3BhY2V9DQphe2NvbG9yOnZhcigtLWZnKTt0ZXh0LWRlY29yYXRpb246bm9u
>>"templates\style.css.b64" echo ZX0NCm5hdntkaXNwbGF5OmZsZXg7anVzdGlmeS1jb250ZW50OnNwYWNlLWJldHdlZW47YWxp
>>"templates\style.css.b64" echo Z24taXRlbXM6Y2VudGVyO3BhZGRpbmc6MCAzJTtib3JkZXItYm90dG9tOjJweCBzb2xpZCAj
>>"templates\style.css.b64" echo ZmZmO3Bvc2l0aW9uOnN0aWNreTt0b3A6MDtiYWNrZ3JvdW5kOiMwMDA7ei1pbmRleDo1O2hl
>>"templates\style.css.b64" echo aWdodDo2NHB4fQ0KLmJyYW5ke2Rpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2Fw
>>"templates\style.css.b64" echo OjEycHg7Zm9udC13ZWlnaHQ6NzAwO2xldHRlci1zcGFjaW5nOjNweDtmb250LXNpemU6MTZw
>>"templates\style.css.b64" echo eH0uYnJhbmQgc3Zne3dpZHRoOjM0cHg7aGVpZ2h0OjM0cHh9DQpuYXYgLmxpbmtze2Rpc3Bs
>>"templates\style.css.b64" echo YXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjZweH0NCm5hdiAubGlua3MgYXtmb250
>>"templates\style.css.b64" echo LXNpemU6MTJweDtsZXR0ZXItc3BhY2luZzoycHg7dGV4dC10cmFuc2Zvcm06dXBwZXJjYXNl
>>"templates\style.css.b64" echo O2NvbG9yOnZhcigtLW11dCk7cGFkZGluZzoxMHB4IDE0cHh9DQpuYXYgLmxpbmtzIGE6aG92
>>"templates\style.css.b64" echo ZXJ7Y29sb3I6I2ZmZn1uYXYgLmxpbmtzIGEub257YmFja2dyb3VuZDp2YXIoLS1yZWQpO2Nv
>>"templates\style.css.b64" echo bG9yOiNmZmZ9DQpuYXYgLmxpbmtzIGEuYnRue2JvcmRlcjoycHggc29saWQgI2ZmZjtjb2xv
>>"templates\style.css.b64" echo cjojZmZmO21hcmdpbi1sZWZ0OjEwcHh9bmF2IC5saW5rcyBhLmJ0bi5yZWR7YmFja2dyb3Vu
>>"templates\style.css.b64" echo ZDp2YXIoLS1yZWQpO2JvcmRlci1jb2xvcjp2YXIoLS1yZWQpfQ0KLmhlcm97cGFkZGluZzo5
>>"templates\style.css.b64" echo MHB4IDMlIDgwcHg7Ym9yZGVyLWJvdHRvbToxcHggc29saWQgdmFyKC0tbGluZSk7cG9zaXRp
>>"templates\style.css.b64" echo b246cmVsYXRpdmU7b3ZlcmZsb3c6aGlkZGVuO2Rpc3BsYXk6ZmxleDtqdXN0aWZ5LWNvbnRl
>>"templates\style.css.b64" echo bnQ6c3BhY2UtYmV0d2VlbjthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjQwcHh9DQouaGVybzpi
>>"templates\style.css.b64" echo ZWZvcmV7Y29udGVudDonXDRGMDEnO3Bvc2l0aW9uOmFic29sdXRlO3JpZ2h0OjE4JTt0b3A6
>>"templates\style.css.b64" echo LTYwcHg7Zm9udC1zaXplOjUyMHB4O2NvbG9yOiMwZDBkMGQ7Zm9udC13ZWlnaHQ6OTAwO2xp
>>"templates\style.css.b64" echo bmUtaGVpZ2h0OjE7ei1pbmRleDowfQ0KLmhlcm8+Kntwb3NpdGlvbjpyZWxhdGl2ZTt6LWlu
>>"templates\style.css.b64" echo ZGV4OjF9LnRhZ3tmb250LXNpemU6MTFweDtsZXR0ZXItc3BhY2luZzozcHg7Y29sb3I6dmFy
>>"templates\style.css.b64" echo KC0tbXV0KTttYXJnaW4tYm90dG9tOjIycHg7dGV4dC10cmFuc2Zvcm06dXBwZXJjYXNlfQ0K
>>"templates\style.css.b64" echo Lmhlcm8gaDF7Zm9udC1zaXplOjY4cHg7bGluZS1oZWlnaHQ6MS4wMjttYXJnaW46MCAwIDI0
>>"templates\style.css.b64" echo cHg7Zm9udC13ZWlnaHQ6NzAwO2xldHRlci1zcGFjaW5nOi0xcHh9Lmhlcm8gaDEgZW17Y29s
>>"templates\style.css.b64" echo b3I6dmFyKC0tcmVkKTtmb250LXN0eWxlOm5vcm1hbH0NCi5oZXJvIHB7Zm9udC1zaXplOjE5
>>"templates\style.css.b64" echo cHg7Y29sb3I6I2NmY2ZjZjttYXgtd2lkdGg6NTYwcHh9DQouY3Rhe2Rpc3BsYXk6aW5saW5l
>>"templates\style.css.b64" echo LWJsb2NrO21hcmdpbjoyNnB4IDEycHggMCAwO2JhY2tncm91bmQ6dmFyKC0tcmVkKTtjb2xv
>>"templates\style.css.b64" echo cjojZmZmO3BhZGRpbmc6MTRweCAyMnB4O2ZvbnQtZmFtaWx5OidKZXRCcmFpbnMgTW9ubycs
>>"templates\style.css.b64" echo bW9ub3NwYWNlO2ZvbnQtc2l6ZToxMnB4O2xldHRlci1zcGFjaW5nOjJweDt0ZXh0LXRyYW5z
>>"templates\style.css.b64" echo Zm9ybTp1cHBlcmNhc2U7Ym9yZGVyOjJweCBzb2xpZCB2YXIoLS1yZWQpfQ0KLmN0YS5vdXR7
>>"templates\style.css.b64" echo YmFja2dyb3VuZDp0cmFuc3BhcmVudDtib3JkZXItY29sb3I6I2ZmZn0NCi5tYXJre3dpZHRo
>>"templates\style.css.b64" echo OjMwMHB4O2hlaWdodDozMDBweDtiYWNrZ3JvdW5kOnZhcigtLXJlZCk7ZGlzcGxheTpmbGV4
>>"templates\style.css.b64" echo O2FsaWduLWl0ZW1zOmNlbnRlcjtqdXN0aWZ5LWNvbnRlbnQ6Y2VudGVyO2ZsZXg6bm9uZX0u
>>"templates\style.css.b64" echo bWFyayBzdmd7d2lkdGg6ODAlO2hlaWdodDo4MCV9DQpzZWN0aW9ue3BhZGRpbmc6NjRweCAz
>>"templates\style.css.b64" echo JTtib3JkZXItYm90dG9tOjFweCBzb2xpZCB2YXIoLS1saW5lKX1oMntmb250LXNpemU6MzRw
>>"templates\style.css.b64" echo eDttYXJnaW46MCAwIDZweH0uc3Vie2NvbG9yOnZhcigtLW11dCk7bWFyZ2luOjAgMCAzMHB4
>>"templates\style.css.b64" echo fQ0KLmxhYmVse2ZvbnQtZmFtaWx5OidKZXRCcmFpbnMgTW9ubycsbW9ub3NwYWNlO2ZvbnQt
>>"templates\style.css.b64" echo c2l6ZToxMnB4O2xldHRlci1zcGFjaW5nOjNweDtjb2xvcjp2YXIoLS1tdXQpO21hcmdpbi1i
>>"templates\style.css.b64" echo b3R0b206MThweDt0ZXh0LXRyYW5zZm9ybTp1cHBlcmNhc2V9DQouZ3JpZHtkaXNwbGF5Omdy
>>"templates\style.css.b64" echo aWQ7Z3JpZC10ZW1wbGF0ZS1jb2x1bW5zOnJlcGVhdChhdXRvLWZpdCxtaW5tYXgoMjQwcHgs
>>"templates\style.css.b64" echo MWZyKSk7Ym9yZGVyOjJweCBzb2xpZCAjZmZmfQ0KLmJveHtwYWRkaW5nOjI4cHg7Ym9yZGVy
>>"templates\style.css.b64" echo LXJpZ2h0OjFweCBzb2xpZCB2YXIoLS1saW5lKTtib3JkZXItYm90dG9tOjFweCBzb2xpZCB2
>>"templates\style.css.b64" echo YXIoLS1saW5lKX0uYm94IGgze21hcmdpbjo2cHggMCA4cHg7Zm9udC1zaXplOjIycHh9LmJv
>>"templates\style.css.b64" echo eCBwe2NvbG9yOiNiYmI7bWFyZ2luOjB9DQoua2Fuaml7ZGlzcGxheTppbmxpbmUtYmxvY2s7
>>"templates\style.css.b64" echo YmFja2dyb3VuZDp2YXIoLS1yZWQpO2NvbG9yOiNmZmY7Zm9udC1zaXplOjIycHg7Zm9udC13
>>"templates\style.css.b64" echo ZWlnaHQ6NzAwO3BhZGRpbmc6NnB4IDEycHg7bWFyZ2luLWJvdHRvbToxMHB4fQ0KLmF2YXRh
>>"templates\style.css.b64" echo cnt3aWR0aDo2NHB4O2hlaWdodDo2NHB4O2JhY2tncm91bmQ6dmFyKC0tcmVkKTtjb2xvcjoj
>>"templates\style.css.b64" echo ZmZmO2Rpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7anVzdGlmeS1jb250ZW50OmNl
>>"templates\style.css.b64" echo bnRlcjtmb250LXNpemU6MjhweDtmb250LXdlaWdodDo3MDA7bWFyZ2luLWJvdHRvbToxMnB4
>>"templates\style.css.b64" echo fQ0KLnN0YXRze2Rpc3BsYXk6ZmxleDtnYXA6NjBweDtmbGV4LXdyYXA6d3JhcH0uc3RhdHMg
>>"templates\style.css.b64" echo ZGl2e2ZvbnQtZmFtaWx5OidKZXRCcmFpbnMgTW9ubycsbW9ub3NwYWNlO2ZvbnQtc2l6ZTox
>>"templates\style.css.b64" echo MnB4O2xldHRlci1zcGFjaW5nOjJweDtjb2xvcjp2YXIoLS1tdXQpO3RleHQtdHJhbnNmb3Jt
>>"templates\style.css.b64" echo OnVwcGVyY2FzZX0uc3RhdHMgYntkaXNwbGF5OmJsb2NrO2ZvbnQtZmFtaWx5OidTcGFjZSBH
>>"templates\style.css.b64" echo cm90ZXNrJyxzYW5zLXNlcmlmO2ZvbnQtc2l6ZTo0MnB4O2NvbG9yOnZhcigtLXJlZCk7bGV0
>>"templates\style.css.b64" echo dGVyLXNwYWNpbmc6MH0NCi5zdHJpcHtiYWNrZ3JvdW5kOnZhcigtLXJlZCk7Y29sb3I6I2Zm
>>"templates\style.css.b64" echo ZjtvdmVyZmxvdzpoaWRkZW47d2hpdGUtc3BhY2U6bm93cmFwO3BhZGRpbmc6MTBweCAwO2Zv
>>"templates\style.css.b64" echo bnQtd2VpZ2h0OjcwMDtsZXR0ZXItc3BhY2luZzo0cHg7Zm9udC1zaXplOjE0cHh9LnN0cmlw
>>"templates\style.css.b64" echo IHNwYW57ZGlzcGxheTppbmxpbmUtYmxvY2s7cGFkZGluZy1yaWdodDo0MHB4fQ0KZm9vdGVy
>>"templates\style.css.b64" echo e3BhZGRpbmc6MzBweCAzJTtjb2xvcjp2YXIoLS1tdXQpO2ZvbnQtZmFtaWx5OidKZXRCcmFp
>>"templates\style.css.b64" echo bnMgTW9ubycsbW9ub3NwYWNlO2ZvbnQtc2l6ZToxMXB4O2xldHRlci1zcGFjaW5nOjFweDtk
>>"templates\style.css.b64" echo aXNwbGF5OmZsZXg7anVzdGlmeS1jb250ZW50OnNwYWNlLWJldHdlZW47ZmxleC13cmFwOndy
>>"templates\style.css.b64" echo YXA7Z2FwOjEwcHh9Zm9vdGVyIGF7Y29sb3I6dmFyKC0tbXV0KTttYXJnaW4tbGVmdDoxOHB4
>>"templates\style.css.b64" echo fQ0KLmxvZ2lue21heC13aWR0aDo0NDBweDttYXJnaW46NzBweCBhdXRvO2JvcmRlcjoycHgg
>>"templates\style.css.b64" echo c29saWQgI2ZmZjtwYWRkaW5nOjM0cHg7YmFja2dyb3VuZDojMDAwfS5sb2dpbiBoMXttYXJn
>>"templates\style.css.b64" echo aW46MCAwIDZweDtmb250LXNpemU6MjhweH0NCmxhYmVse2Rpc3BsYXk6YmxvY2s7Zm9udC1z
>>"templates\style.css.b64" echo aXplOjExcHg7bGV0dGVyLXNwYWNpbmc6MnB4O2NvbG9yOnZhcigtLW11dCk7dGV4dC10cmFu
>>"templates\style.css.b64" echo c2Zvcm06dXBwZXJjYXNlfQ0KaW5wdXQsdGV4dGFyZWF7d2lkdGg6MTAwJTtwYWRkaW5nOjEy
>>"templates\style.css.b64" echo cHg7bWFyZ2luOjZweCAwIDE4cHg7YmFja2dyb3VuZDojMDAwO2JvcmRlcjoxcHggc29saWQg
>>"templates\style.css.b64" echo IzQ0NDtjb2xvcjojZmZmO2ZvbnQ6aW5oZXJpdDtib3JkZXItcmFkaXVzOjB9aW5wdXQ6Zm9j
>>"templates\style.css.b64" echo dXMsdGV4dGFyZWE6Zm9jdXN7b3V0bGluZTpub25lO2JvcmRlci1jb2xvcjp2YXIoLS1yZWQp
>>"templates\style.css.b64" echo fQ0KYnV0dG9ue3dpZHRoOjEwMCU7cGFkZGluZzoxNHB4O2JvcmRlcjowO2JhY2tncm91bmQ6
>>"templates\style.css.b64" echo dmFyKC0tcmVkKTtjb2xvcjojZmZmO2ZvbnQtc2l6ZToxMnB4O2xldHRlci1zcGFjaW5nOjNw
>>"templates\style.css.b64" echo eDt0ZXh0LXRyYW5zZm9ybTp1cHBlcmNhc2U7Y3Vyc29yOnBvaW50ZXI7Ym9yZGVyLXJhZGl1
>>"templates\style.css.b64" echo czowfQ0KLmVycntjb2xvcjp2YXIoLS1yZWQpO2ZvbnQtZmFtaWx5OidKZXRCcmFpbnMgTW9u
>>"templates\style.css.b64" echo bycsbW9ub3NwYWNlO2ZvbnQtc2l6ZToxM3B4fQ0KLmV4ZWN7YmFja2dyb3VuZDpyYWRpYWwt
>>"templates\style.css.b64" echo Z3JhZGllbnQoY2lyY2xlIGF0IDUwJSAwLCMyYTAwMDYgMCwjMDAwIDYwJSk7bWluLWhlaWdo
>>"templates\style.css.b64" echo dDo3OHZoO3BhZGRpbmc6MXB4IDB9LmV4ZWMgLmxvZ2lue2JvcmRlci1jb2xvcjp2YXIoLS1y
>>"templates\style.css.b64" echo ZWQpO2JveC1zaGFkb3c6MCAwIDYwcHggcmdiYSgyMDgsMiwyNywuMjUpfQ0KLmZsYWd7Zm9u
>>"templates\style.css.b64" echo dC1mYW1pbHk6J0pldEJyYWlucyBNb25vJyxtb25vc3BhY2U7Zm9udC1zaXplOjIycHg7Y29s
>>"templates\style.css.b64" echo b3I6dmFyKC0tcmVkKTt3b3JkLWJyZWFrOmJyZWFrLWFsbDtib3JkZXI6MXB4IGRhc2hlZCB2
>>"templates\style.css.b64" echo YXIoLS1yZWQpO3BhZGRpbmc6MTZweH0NCi5qb2J7ZGlzcGxheTpmbGV4O2p1c3RpZnktY29u
>>"templates\style.css.b64" echo dGVudDpzcGFjZS1iZXR3ZWVuO2FsaWduLWl0ZW1zOmNlbnRlcjtwYWRkaW5nOjI0cHggMjhw
>>"templates\style.css.b64" echo eDtib3JkZXItYm90dG9tOjFweCBzb2xpZCB2YXIoLS1saW5lKX0uam9iIGgze21hcmdpbjow
>>"templates\style.css.b64" echo fS5qb2IgcHttYXJnaW46MnB4IDAgMDtjb2xvcjp2YXIoLS1tdXQpfS5qb2IgYXtjb2xvcjp2
>>"templates\style.css.b64" echo YXIoLS1yZWQpO2ZvbnQtZmFtaWx5OidKZXRCcmFpbnMgTW9ubycsbW9ub3NwYWNlO2ZvbnQt
>>"templates\style.css.b64" echo c2l6ZToxMnB4O2xldHRlci1zcGFjaW5nOjJweH0NCnVse3BhZGRpbmctbGVmdDoxOHB4O2Nv
>>"templates\style.css.b64" echo bG9yOiNjY2N9DQpAbWVkaWEobWF4LXdpZHRoOjgwMHB4KXsuaGVyb3tmbGV4LWRpcmVjdGlv
>>"templates\style.css.b64" echo bjpjb2x1bW47YWxpZ24taXRlbXM6ZmxleC1zdGFydH0uaGVybyBoMXtmb250LXNpemU6NDRw
>>"templates\style.css.b64" echo eH0ubWFya3t3aWR0aDoyMDBweDtoZWlnaHQ6MjAwcHh9bmF2IC5saW5rcyBhOm5vdCguYnRu
>>"templates\style.css.b64" echo KXtkaXNwbGF5Om5vbmV9fQ0K
certutil -f -decode "templates\style.css.b64" "templates\style.css" >nul
del "templates\style.css.b64"

echo Creating templates\team.html
if exist "templates\team.html.b64" del "templates\team.html.b64"
>>"templates\team.html.b64" echo eyUgZXh0ZW5kcyAnYmFzZS5odG1sJyAlfQ0KeyUgYmxvY2sgdGl0bGUgJX1UZWFteyUgZW5k
>>"templates\team.html.b64" echo YmxvY2sgJX0NCnslIGJsb2NrIGJvZHkgJX0NCjxzZWN0aW9uPg0KICA8ZGl2IGNsYXNzPSJs
>>"templates\team.html.b64" echo YWJlbCI+Ly8gVGVhbTwvZGl2Pg0KICA8aDI+T3VyIGxlYWRlcnNoaXA8L2gyPg0KICA8cCBj
>>"templates\team.html.b64" echo bGFzcz0ic3ViIj5UaGUgcGVvcGxlIGJlaGluZCBZYW9Db3JwLjwvcD4NCiAgPGRpdiBjbGFz
>>"templates\team.html.b64" echo cz0iZ3JpZCI+DQogICAgeyUgZm9yIGluaXRpYWwsIG5hbWUsIHJvbGUsIGJpbyBpbiB0ZWFt
>>"templates\team.html.b64" echo ICV9DQogICAgPGRpdiBjbGFzcz0iYm94Ij48ZGl2IGNsYXNzPSJhdmF0YXIiPnt7IGluaXRp
>>"templates\team.html.b64" echo YWwgfX08L2Rpdj48aDM+e3sgbmFtZSB9fTwvaDM+PHA+PGI+e3sgcm9sZSB9fTwvYj48YnI+
>>"templates\team.html.b64" echo e3sgYmlvIH19PC9wPjwvZGl2Pg0KICAgIHslIGVuZGZvciAlfQ0KICA8L2Rpdj4NCjwvc2Vj
>>"templates\team.html.b64" echo dGlvbj4NCnslIGVuZGJsb2NrICV9DQo=
certutil -f -decode "templates\team.html.b64" "templates\team.html" >nul
del "templates\team.html.b64"

echo Creating vercel.json
if exist "vercel.json.b64" del "vercel.json.b64"
>>"vercel.json.b64" echo ew0KICAidmVyc2lvbiI6IDIsDQogICJidWlsZHMiOiBbDQogICAgeyAic3JjIjogImFwaS9p
>>"vercel.json.b64" echo bmRleC5weSIsICJ1c2UiOiAiQHZlcmNlbC9weXRob24iLCAiY29uZmlnIjogeyAiaW5jbHVk
>>"vercel.json.b64" echo ZUZpbGVzIjogWyJ0ZW1wbGF0ZXMvKioiXSB9IH0NCiAgXSwNCiAgInJvdXRlcyI6IFsNCiAg
>>"vercel.json.b64" echo ICB7ICJzcmMiOiAiLyguKikiLCAiZGVzdCI6ICJhcGkvaW5kZXgucHkiIH0NCiAgXQ0KfQ0K
certutil -f -decode "vercel.json.b64" "vercel.json" >nul
del "vercel.json.b64"

echo Creating wordlist.txt
if exist "wordlist.txt.b64" del "wordlist.txt.b64"
>>"wordlist.txt.b64" echo MTIzNDU2DQpwYXNzd29yZA0KYWRtaW4NCnF3ZXJ0eQ0KbGV0bWVpbg0Kd2VsY29tZQ0KeWFv
>>"wordlist.txt.b64" echo Y29ycA0KeWFvY29ycDEyMw0KZWwtYmF0dGENCmVsLWJhdHRhMQ0KZWwtYmF0dGExMjMNCmJh
>>"wordlist.txt.b64" echo dHRhMTIzDQpoYW5rbGVlcw0KaGFua2xlZXMxMjMNCmhhbmtsZWVzMjAyNA0KZWw3YW5rbGVl
>>"wordlist.txt.b64" echo cw0Kcm1kbjEyMw0Kcm1kbjIwMjQNCnlhb2NvcnBANzcNCnlhb2NvcnA3Nw0KemFhZHkNClph
>>"wordlist.txt.b64" echo YWR5MTIzDQpaYWFkeTIwMjQNClphYWR5QHlhb2NvcnAyMDI0DQo=
certutil -f -decode "wordlist.txt.b64" "wordlist.txt" >nul
del "wordlist.txt.b64"

echo.
echo Done. Files created in %CD%
echo Local test: pip install -r requirements.txt ^& python api\index.py
echo Deploy: git add . ^&^& git commit -m "yao-corp CTF" ^&^& git push
pause
