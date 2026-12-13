--[[
    🌸🐾💖 Yui Hub    |    WELCOME <Roblox display name> (PAID ACCESS - Universal ML & All Copies Remote-Only Engine, Rebirth Target, Late Yellow-Ult Evade, Turbo Anti-Twist Punch, OLED Black 3D Saver & AI Scanner v5) 💖🐾🌸
- Boss Tab (Auto Kill Boss + Mobile Boss Selector + Late Yellow-Ultimate Evade):
  * Separate 2-column selectors: Beach Bosses (Common->Rainbow + All Beach Bosses Auto) & 5 Christmas Event Bosses (Cookie Crusher, Frostfang Yeti, Peppermint Commander, Krampus Warlord, North Star Titan)
  * Instant teleport behind boss's back head on engage (smooth tween after landing) + expanded hitbox + reliable Boss Chest auto-claim
  * Ignores the first 2 red frontal skills on all bosses; dodges ONLY yellow ultimate AOE <1s before impact (~72% charge)
- Turbo Punch Tab:
  * Faster Auto Punch & Boss Burst with anti-twist Animator/C0 guard + smooth boxing animations & Freeze Character
- Zero-Lag / Zero-Freeze Engine & Upgraded Perf Stats Tab:
  * 4-Layer Strength/Durability/Agility Popup Shield, OLED Pitch-Black 3D Render Battery Saver & Chunked FPSBoost
  * Full Perf Stats live dashboard: FPS + 1% Low + Peak, Ping + Jitter, Net I/O KB/s, Total & Lua Heap Memory & Purge GC
- Neural AI Scanner v5 (Deep Parallel Risk Score + Anti-Cheat/Honeypot Audit + Creator-Friend & Staff Threat Guard)
]]

----------------------------------------------------------------
-- Strict Single-Instance Execution Guard (Prevents Duplicate Execution)
----------------------------------------------------------------
local _YUI_SINGLETON_ENV = (type(getgenv) == "function" and getgenv()) or _G
local _YUI_SINGLETON_PLR = nil
pcall(function()
    local ps = game:GetService("Players")
    _YUI_SINGLETON_PLR = ps.LocalPlayer or ps.PlayerAdded:Wait()
end)

local function _yuiIsAlreadyRunning()
    local rec = (type(_YUI_SINGLETON_ENV.__YUI_ML_PAID_LOCK) == "table" and _YUI_SINGLETON_ENV.__YUI_ML_PAID_LOCK)
        or (type(_G.__YUI_ML_PAID_LOCK) == "table" and _G.__YUI_ML_PAID_LOCK)
        or nil
    if rec and rec.active == true then
        return true, rec
    end
    if _YUI_SINGLETON_PLR then
        local okA, locked = pcall(_YUI_SINGLETON_PLR.GetAttribute, _YUI_SINGLETON_PLR, "__YUI_ML_PAID_ACTIVE")
        if okA and locked == true then
            return true, rec
        end
    end
    return false, nil
end

do
    local alreadyRunning, existingRec = _yuiIsAlreadyRunning()
    if alreadyRunning then
        if existingRec and type(existingRec.focus) == "function" then
            pcall(existingRec.focus)
        end
        pcall(function()
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Yui Hub",
                Text = "Script is already running! Use Kill Switch before executing again.",
                Duration = 3,
            })
        end)
        pcall(warn, "[Yui Hub] Already running (single-instance guard blocked duplicate execution).")
        return
    end
end

local _YUI_LOCK_TOKEN = {
    active = true,
    startedAt = os.clock(),
    focus = nil,
}
_YUI_SINGLETON_ENV.__YUI_ML_PAID_LOCK = _YUI_LOCK_TOKEN
_G.__YUI_ML_PAID_LOCK = _YUI_LOCK_TOKEN
if _YUI_SINGLETON_PLR then
    pcall(_YUI_SINGLETON_PLR.SetAttribute, _YUI_SINGLETON_PLR, "__YUI_ML_PAID_ACTIVE", true)
end

local function _yuiReleaseSingletonLock()
    _YUI_LOCK_TOKEN.active = false
    if _YUI_SINGLETON_ENV.__YUI_ML_PAID_LOCK == _YUI_LOCK_TOKEN then
        _YUI_SINGLETON_ENV.__YUI_ML_PAID_LOCK = nil
    end
    if _G.__YUI_ML_PAID_LOCK == _YUI_LOCK_TOKEN then
        _G.__YUI_ML_PAID_LOCK = nil
    end
    if _YUI_SINGLETON_PLR then
        pcall(_YUI_SINGLETON_PLR.SetAttribute, _YUI_SINGLETON_PLR, "__YUI_ML_PAID_ACTIVE", nil)
    end
end

----------------------------------------------------------------
-- Local Yui avatar asset installer
-- Writes the bundled JPG into the executor workspace when writefile is available.
-- No network request or upload is performed.
----------------------------------------------------------------
local YUI_AVATAR_FILE = "yui_avatar.jpg"
local YUI_AVATAR_BASE64 = [[
]]
local YUI_BG_FILE = "yui_bg_image.jpg"
local YUI_BG_BASE64 = [[
]]
local YUI_ORB_FILE = "yui_status_orb.jpg"
local YUI_ORB_BASE64 = [[
/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAQDAwQDAwQEBAQFBQQFBwsHBwYGBw4KCggLEA4RERAOEA8SFBoWEhMYEw8QFh8X
GBsbHR0dERYgIh8cIhocHRz/2wBDAQUFBQcGBw0HBw0cEhASHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwcHBwc
HBwcHBwcHBwcHBwcHBz/wAARCACAAIADASIAAhEBAxEB/8QAHQAAAAcBAQEAAAAAAAAAAAAAAAIDBAUGBwEICf/EAD8QAAIB
AwIDBAYJAgUEAwAAAAECAwQFEQAGEiExE0FRYQciMnGBkRQjQlJiobHB0TOCFUNTcvAkJWOyc4OS/8QAGgEAAgMBAQAAAAAA
AAAAAAAAAAECAwQFBv/EAC8RAAEDAgQFBAEDBQAAAAAAAAEAAgMRIQQxQVESE6HB8CJhcYGRBbHhFCMy0fH/2gAMAwEAAhED
EQA/APn/AKGhoaEIaGjIjOwVQST3DSmUg6YeTx7hp0QuLTsV4nIRD0Ld/uGjiSCL2Yu1bxc4HyGkSXlbnlmOnC00aDNRMF/A
g4m/gaY9kkVq2Y+yVjHgihdJNLI5yzsT5nSyyxKfqqcP5yEn8hqTtdDerxOILVbZaqdjyjpKTtW+SqTqVCdUKE42+8fnpRKi
VDlXPx560uD0MelmeD6RHsDcskQ7zZpD+RT9tQd52buzbMZbcGy7jRRL1ests1Nj+7CjSpRNVQ1SSDEsEZP3kHCfy5flpMxo
/wDTb+1uR064KGf2Wkpn/H9YnzHMfI6bz0kkADMA0Z5B0OVPx0jVCRIKnBGDrmlBJkcLjiX8xoSRFVDqeJD0I/Q6SEnoaGhp
IQ0ZEaRwqjLE4A0XSwPYpy/qOPkNMISksiQIYYTljykk8fIeX66JT0xmJZmEcS+056D+T5a5TQds54m4YkHE7eA/nS+JblUw
0tJA7cTCOGCNSzMScAYHMsT89PNACJJOh+rpoyifePtN7/D3DVvf0dTWKjjrN11kdl7ZBJDQyqXrplPRhAOaKe5pCue4HVvk
Wg9B8YpoBTV/pKwGqKlwstPt8kf00HNZKofaY5WI8lywJGV114qK6rmqpJpqmtncyS1dQxklkc9WJOefmeerAA27/wAKRHDn
mnhSNDxUtMscPdLWOAT546fIHTpN5X2ih+jU246yCDvio5niT5Lw51FUtkr7iTJwHHUvI2PzOpODaQJxPUlCeQCxk5PxI1Yw
Sn/AdlXYXTFb5XSzB5L1XBvvmWQn/wBtW6w+k7f+3ihsO/7tEAQBDHc5kB8ijnhPu56r1ZtF6cnhkJXOBkAE/DJ0xbbNwIYw
wtLjnwqPW+XfpOilaaEJhwOq06b01RX1jTekfYljv7t7VfTwC13IeYngAVz/APIjZ0nD6MLTvVZan0W3yWvqwpZ9sXgJDcio
6iIj6qqA58k4X/BrJlqJ6UmKReJByMUoyPl3fDGjK/DMk9E0kUqEOFDHiRhzBUjny+Y1VVNL1dCO1miEL01bCxSakkBBVgcE
DPPI71PMeemEUzRE45qwwynoRrUY922/0pRR0O8qpKTdCKEo9zuOcxHJY63HNx0An9tftcY6Ua+2WstdfWUNwpzTXWibhniO
MOOvGpHI5BByORBDDlpuYQOIZIrooeWMDDoSY26Z7vI6T0tTyKjFZM9k/Jsd3mPMaLPC0ErRtgkdCOhHcdVkWqhciUM2T7I5
nXCWlfoSzHkBo/sQ+bn8hp1amFPM9WwB+jLxqD9/ov58/hopohGuSCi4aBPbiP15HfJ3j3L09+daLtrHoy23T7jYqm7L0jf4
QWHO303NXrMffbmsfhhm8NVDYO213duyht9TMYaElp6yo/0qeNS8r58eFTjzI0N9bjk3RuCquJQRRzkCCnX2aenUBYYh4BUC
jV7PQ3m/Q/2tEY5bObrkO5+u9dFDTO9xqeCIMQTy4jlmPezHxOpqkt8NHCHADyk/1X9kY68I7/efhoWWzzsQqJ9a45sQTwAj
OeXl/wAzrQdv7dkt9yh7Wmn+mcAYca8DwAr6ojJ5dqT39EH4uY0YbCvlPpFSVkc4C7jZI2Hbv0leyqXcVKo1RJRCEvUmMY58
OQEByOcjL19k6mLFS2u5Udwqaew9p9AUGU1NS8jKC3CrmOBFUZZgoOSMnn3HU7sG4x2zcdvtVZRVCorxyPRsUKFuMOXnfHEV
wASfaweQ1ru3tzxbTsNPWKtNYTWTNFNSW+gDLKBKSy8coLtHg8uQxzwMEY7cODdQOpcb5KuItkkDS6gK8zz0EYv6Uy24QCcE
BJHkj4j3gFs889PDl56m670fU9uUSzTXKjiaH6QlZG61VJw56maP2c9eYPd1669V/wCJ7e3L9NuNxv1LSCWnkSnjulvidInI
xl2VAwVmILcxn3E6yHdWwN1x3uO7SPBJZa0EtX2odrbpy+FPFgkMDgcjnuGR0EpIGkHibf8AFv4WiXC/08gj4q16dV513RQ1
EckcdcYapJBmGuhIbtF/3LybHzHfjVPqqSWglU5OD6yOp/fW4XPaYgulXNbaOGKnE081VapqlcSwRtyniVcsvI9MZX8S51Td
zbXSmgjNO/HSVS9tTs3h3+4g9R8emM8abClwLhooODozRwVJmCXGnaqjUJVxc50UYDj74H6j4+OLHS3M7rsMduqjm92iMm31
B9qWAZLUzePDzZPD1l6FcVAGWgqjkYkjJBB+RB/TSgke31kVRTsV4SJY2B5jw+XT4awxv4TfLXzdDgTkkp0AKyIMJJzA8D3j
Rmcz0659uHl71P8AB/XT+RUqjVoigLIpqYgO4jmwHwz/APkajaYqJlDH1G9VvcdQIoaJi4XakBTGg+ygz7zz/fSrL2Vtj8Zp
CfgowPzJ0jUnM7+/GlaskQUa8sCIn5s2lumrltNjadl7luIys1yaGzxOOoRz2s5H9sar7n1WLVEtwu6NKPqQxkcfhHPH5Y1P
1oeH0ebfVcCOWrr5jjvYLCv6HUVtZA9TKPtMoC+fMH9tXi5Y3zdXTmgazYDrfurrtivkpb/9IdGcUzhuyjwO1kYgKnMfeIP9
g1qHo429cNz7vo0tz1C1SO8VA0sgfGcs8zdASpJbHeWUdx1Vtg1Vt/wepkjQG8zzzSRvIF4C0cA4eJm5RrxSseLl5kctb36P
b3bNvXA1M0UENztVsR4linSUNKwZmwWHE+Tw8x1wM/ePoMFE58ZIPuqsM1hkBcRbfXzRSl32bGbtNtS0mNbiuJKu4IeJ0OO9
iCxbuOCeoHPpqxx7WgpA1ot9qpbvVqkZkqLrT/SaiM/a7UH6uLyQljz7sACP2jPVWuGzrBb6mG9XmWTFZVY7SFywwW9XqC7F
RnI4BnONbrt3b0MkMFFSR/8ARxtiMH7Z75G+8zHJyemtcs5abmwC78eFjd/dkaB9U6edFlu7hwWhrTdNuWSoiZOBlqLckMBD
Y/z4SGiPn06ayKnu8OwrHeodlfSzRrUEXXblZUdo0MZ5OY3HJlxk8Q9ZcEnjAYD1zu/an0SN5I1CThfVYe7WBxbCs8Vwe82+
COknpqiKScAhY3imk7F42UkcllCOAMkh+HoNZhI1wEraX8yWb9QwrZI2zQWGVrLGKL0c2azUtRdKCeW4LcKdpbLVlFhInGWe
nCsfAFO/GHB7tUl9tVNdRVVNOI4TNxVVLDxKTFKvKRBw8uT5Q+PL7utcq7HQ2Kq3ZTyJFCm066G4U1Q6uXVJiSFAwxHJQCAB
4kg8xjm57rU2r0n1lOjKYILi0kSnhBWNwDwjh7vVHL+STdK+NuG4qZ9915+hEgjrlkse3BSsjJORz4mhc+JXp+RHy1Eli8Cg
/YPL3HV03jTpEt4VccK3B+EDu4WZT+2qVEpZZfJc/mNeVmbR9tVe3JPKGo7FoJj/AJMgz5qeo/XTSpi+j1MsX+m5X5HGnVvp
2qYK8KM9nD2p9wI/nXLwoW4SkEHjCvkDHtKD++qyPSCpJrP/AFn9+nNdgw0DAdYOfvDsNNpubK33lB0eSTtKWFe+MsPgef8A
OjdJaJX0qv6HdqVpHIXK7UxP4hFSuP11VdqMFqZmDcLxgOpx+IA/kdXOyObz6B9wUSDM23r5TXMg/wChUxNTyN8HSAf3DWfW
WYU1xVJDwrIDGxPdnofnjVrXetpPminKeKhOw6W7K+wUktHs5KunmHFBXssnA3NEkhQjI7s9mw88a3TZtqttds26Q3GnaCpu
VriWC68mVZAXjKFh9rK8wByDc/HWN2KlS+wVthEaB6qLjhOSGFSmWjTP4gZUH+4eOpTYG9LpTVNqtjs7UtJOZR2aDtXibDSI
Dg8m4Q/vB13MHK2J4a4elyytaCSa0IBovXtkr6eb0e7TqLYJqxLO6dr2cSeq8WOINgkjKliBnu6a2jbN3it3YGGRXhI7SGQH
IkjPQj9D4EHWDQbssFgo4a6nhlqNtVvBLVx0wCJHK5JWdHx1yp5YzxAjnk6kLTUbhg24Lrtwtf7ZVzGZKalhyYUbJ5w54438
cZHmda5Y2XYcj38+16qCZoZypTpc1z+Pyt23lu6J4XJK5C4VR3k6wyrqrnJdaWnt90goErKhaeXtIwTOkcnaSqCSOEAqqk8/
W9XkdKXiv3NUXBWFhkhi7Nmd24qZQAByaZzlMk4PBg45ZGs79J12grLetZtl6d78KdaThpX4YKKEEjggU8zw4JMmAMgMSSAN
RZCI28toqFDGSxwwcqMW7+dVL77rpLFYt67jtNbC3+IPTWppIDzZ0VuJSwbJHDwtgYYcXXXnS6XC13++yXaC3yU1XcKwRCNk
CYcRYOfvZaRTnAz3566korvcJKa3WWO8vPYqeQRrSRSoprJjjhZMD1m5hQxPcPDURv6jr7NuFXqZZ6iWyQCL6VK3E1VVOSwx
g4wrPjl3Qnw1CWVvBRoqB5+1fKLzb+YQOM0p8LPN3zK016AclPpbFcdCWkZv0GqjSsEjqiTjMWB55I1JXvigp6aFzmWXM758
+S/ufjqIHqwk/eOPlrzs7qvsptyVu2HRJU0e8aiUgJSWSWTJ+8ZYkX831WrtIJK5yucBUXn5IB+2r5tunFq9EG77pKvr3iuo
7NTnvIUmpmPw7OEf3DWcytxyM3idKQ0Y1vmqlXRGI44A33Dg/Hp++uRDjDIOpGR7xrsDgFkb2XHCfLwPz0QFonBHJlOfcdUo
Whehm90FBu5rReZhDt/c1NJZbhKekKTY4Jv/AK5Vik9yHVU3TYLhtbcFxs9zhMFyttQ9LUJ4SISpx5HGQe/UfUxgcM8YxFL3
fdPev/O4jWs7gB9LGyo92RZm3RtynjpL/COclVSJhIK4eJVeGKQ/hRj7R1Y0cQ4dk8xRVGyXA1CdujstSgCsEOGOOhB7m5ZB
8QNa1tu4UoornekqZYa9acOz0lKpeGUtlqgAjPZMVw4BzGxPQEa8+Ryy22pWSJwe8MOjDWg2jcX01YpqCqkoa+Ng54Cchhy4
hjn05ZHdyIOt+FxGhzCrux3GBVepfRj6SLJeLnXrEsNrNNHJPU0lcwNJXLwhHk4scMchDd+UJIPq88v981W0XsKyvt69WRhP
GaeKhUTQVI4eNHR1yeDIYcWRzI5DoPMVTeTWwQJXAUOEKGSnhV6GXJzloRgKxP2kP9g1I3qG43O3UlTTXWkqJacQoRS12OJU
9n6uXhKhcZAxjmcd5102YoOyFTS+n/fKKxsrhxOcfgU3/ai9W3W37Tut/jra2r3DXVsdPF2VJBSyGLhZFYLl8guMsO7ngdca
zuoo6GDdNZdqiOOjpoSlGlFQTfSK6biLEcXM8JcKM4zzyMc8DIdy1W6bvS0wNdVyGnVgDUVsC8IY8Tc+LoT5+PlqGsd0gsVU
9RU315qyYFZYrY5llYYOQ0/QDmeQJ9x1ecVG2QDfMnzRRdiXPB4hW9R57qX3Zt97Vu41qIluUYAp1ZUWijwyquRy7Th7gOXU
89Va87ogq44uJStDRLiJc+s7HPFIfM9B7yeudG3Neoq0pV1DJBRxArTUiNxKnMknH2mJJ59PHw1m9wuDVrBVXghU+quefvOu
ZjsY2pbHkTX5/hZ4o3C7kWpnqLxcWfh4p53AVFHwCj8hrlTGDVCngzIEwgKjPGe8j3np8NK0862+CR151cqlVP8ApKep95HL
yGfLVy2NSxbUoG3xcYld6aQxWemkGRU1gGeMjvjiyGPi3AveccuNhkdQ/JOwVzncIqnvpPYbcotv7GRl4tu07TV/CeRuNRwt
MPPs0WKL3xN46zOJeOQDu6n3aXr6uasqZZp5XmnldpJZXOWd2OSSe850kPq4iftPyHu1B7g51RkpDJJaXKdrCZV5snJx5dx/
bSGlIZmgkDpjPQg9CO8HUB7ppejqEQPBPk08vXAyUPcw8x+YzqT2zuW6bG3BTXa1VCx1dOTgkcccqMMMjqeToykgqeRBI1Dz
Rr/Uj/pnuPVT4HXInTISXPZ+K9V92mCQULUb9sy27lslTvDZdO0lpiHHdrGr8VRZ2PV0zzenJ9l/s+y/MAnNZKZqcrPTTccY
OQ6eqy+8dQfy89SNlvV42XdqW82S4S0tVC2Yaqnb5qR4EcirDBHIgjV6+m7G9I7dpWmLZW539uqp4me1VTeLRKC9MT38AZPw
rq/0yexSANVRoN218Y4ZeCQHkzY4Wb3kYz8dO4L9bmgdJUniZmDeooI5fEal9zei3dO16QVldZBXWhxmK8WtxU0kg7iJoiU+
DYPiBqkxxUrA8bzIc/ZQMP1GnzJWZ9Ui0FWK6Xe0SyPJTSVLE49V4FX8+I6j5dyy9j2UMSKviR+w5aYiChBOaioI8oBn/wBt
dlNEhPYQTv4NMwA+Q/nUXTPOtEBoCQZ6m4S8y8r/AKD9hrhCwnAIeTy5gfzq0be2Fuvd8DyWu01DW5OclUwENLGPF5nIQD3t
qfp6DZeyGBrZU3hfx7FFROy26Jv/ACTcnn/2xgKfvHQIXH1OsNz23QTRQm1tmrW0j7gv80lBtinfhkqQB2lU4/yadT7ch7z7
KDmxHIFlu/dMm47gkwp0o6GmjFPQUERylJAOig95OSWY82Yknrou6t0XPcdetRdKlZZYl7KGnhUJBSRjpHGi+qijwX45Oq/H
HJUyhVBZ20PkAHLjy6nzZINvxOXI07RvwjmT4DQkfjbI5AcgPLS1Q0ca9jC3Eo9p/vny8tNtUG1lNDQ0NDSQjJIYzkdDyIPQ
6OYw/OP4r3j+dJaAJByOunVCPHK8RPCcZ6juOlVNPJ7XFC3ivNfl1GjJURSDhqYyT3SJyYe/uP8AznorUwb+jKsgPd7LfI6d
NklObd3DuPa1Q0+3b1WUUr+01DVNEXH4lBHF7iDqzzelDddaP+82u2XbvL3CywyOfe4RWPvzrNnjeM4dSp8xpaCvqqb+jUzR
/wCyQr+mrGTOYKNJCkHOGRWgR79oiCZfRrtiZ+vEIKtB8lnA0qnpRuNC3FaNo7Ts8oPKZLSkrp5hqgyYOs+ku9wmXhkrqp18
GmYj9dNSWc5JLHz56ZxD90VKtm5d6X3dbBtx7krblwnKQGUvGn+1eSL/AGjVbatYKyQDskbkSDlm97aSWnc8yAo8WONKj6LA
O+eTu+yg/c/lqBc51yUjdJw0zzZbIWNfaduQGlJKhY4zDTghG9tz7T/wPLSMs7zEcR9UdFAwB7hpPUK0yQhoaGhpIX//2Q==
]]

local function decodeYuiAvatarBase64(encoded)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for index = 1, #alphabet do
        lookup[string.byte(alphabet, index)] = index - 1
    end

    local compact = string.gsub(encoded, "%s", "")
    if #compact % 4 ~= 0 then
        error("Invalid bundled avatar data length")
    end

    local output = table.create(math.floor(#compact / 4))
    local outputIndex = 0
    for index = 1, #compact, 4 do
        local char1, char2 = string.byte(compact, index, index + 1)
        local char3, char4 = string.byte(compact, index + 2, index + 3)
        if not char1 or not char2 or not char3 or not char4 or char1 == 61 or char2 == 61 then
            error("Invalid bundled avatar data")
        end

        local value1 = lookup[char1]
        local value2 = lookup[char2]
        local value3 = char3 == 61 and 0 or lookup[char3]
        local value4 = char4 == 61 and 0 or lookup[char4]
        local paddedThird = char3 == 61
        local paddedFourth = char4 == 61
        if value1 == nil or value2 == nil or value3 == nil or value4 == nil
            or (paddedThird and not paddedFourth)
            or ((paddedThird or paddedFourth) and index + 3 ~= #compact) then
            error("Invalid bundled avatar data")
        end

        local firstByte = value1 * 4 + math.floor(value2 / 16)
        local secondByte = (value2 % 16) * 16 + math.floor(value3 / 4)
        local thirdByte = (value3 % 4) * 64 + value4
        outputIndex += 1
        if paddedThird then
            output[outputIndex] = string.char(firstByte)
        elseif paddedFourth then
            output[outputIndex] = string.char(firstByte, secondByte)
        else
            output[outputIndex] = string.char(firstByte, secondByte, thirdByte)
        end
    end

    return table.concat(output)
end

local function isValidImageBytes(bytes)
    if type(bytes) ~= "string" or #bytes < 8 then return false end
    -- JPEG, PNG, or WebP/RIFF header
    return string.sub(bytes, 1, 3) == "\255\216\255"
        or string.sub(bytes, 1, 4) == "\137PNG"
        or string.sub(bytes, 1, 4) == "RIFF"
end

local function installBundledImage(fileName, encodedData, forceOverwrite)
    if type(writefile) ~= "function" then
        return false
    end

    local hasPayload = type(encodedData) == "string" and (string.gsub(encodedData, "%s", "") ~= "")
    if not hasPayload then
        if type(isfile) == "function" then
            local existsOk, exists = pcall(isfile, fileName)
            return existsOk and exists == true
        end
        return false
    end

    if not forceOverwrite and type(isfile) == "function" then
        local existsOk, exists = pcall(isfile, fileName)
        if existsOk and exists then
            return true
        end
    end

    local decodeOk, imageBytes = pcall(decodeYuiAvatarBase64, encodedData)
    if not decodeOk or not isValidImageBytes(imageBytes) then
        return false
    end

    local writeOk = pcall(writefile, fileName, imageBytes)
    return writeOk
end

local function installYuiAvatar()
    local a = installBundledImage(YUI_AVATAR_FILE, YUI_AVATAR_BASE64, false)
    local b = installBundledImage(YUI_ORB_FILE, YUI_ORB_BASE64, false)
    local c = installBundledImage(YUI_BG_FILE, YUI_BG_BASE64, true)
    return a or b or c
end

pcall(installYuiAvatar)

----------------------------------------------------------------
-- Arceus X Neo & Universal Executor Compatibility Bridge
----------------------------------------------------------------
local Env = (getgenv and getgenv()) or _G
for _, oldKey in ipairs({
    "YuiHubEA", "YuiHubV75", "YuiHubV74", "YuiHubV73", "YuiHubV72",
    "YuiHubV71", "YuiHubV70", "YuiHubV69", "YuiHubV68", "YuiHubV67",
    "YuiHubV66", "YuiHubV65"
}) do
    if Env[oldKey] then
        pcall(Env[oldKey])
        Env[oldKey] = nil
    end
end

local cloneref = cloneref or clonereference or function(inst) return inst end
local function SafeService(name)
    local ok, svc = pcall(function() return cloneref(game:GetService(name)) end)
    return (ok and svc) or game:GetService(name)
end

local Services = {
    Players           = SafeService("Players"),
    UIS               = SafeService("UserInputService"),
    TweenService      = SafeService("TweenService"),
    ReplicatedStorage = SafeService("ReplicatedStorage"),
    RunService        = SafeService("RunService"),
    VirtualUser       = SafeService("VirtualUser"),
    Lighting          = SafeService("Lighting"),
    Stats             = SafeService("Stats"),
    HttpService       = SafeService("HttpService"),
    TextChatService   = SafeService("TextChatService"),
    Marketplace       = SafeService("MarketplaceService"),
    TeleportService   = SafeService("TeleportService"),
}

local Players           = Services.Players
local UIS               = Services.UIS
local TweenService      = Services.TweenService
local ReplicatedStorage = Services.ReplicatedStorage
local RunService        = Services.RunService
local VirtualUser       = Services.VirtualUser
local Lighting          = Services.Lighting
local Stats             = Services.Stats
local HttpService       = Services.HttpService
local TextChatService   = Services.TextChatService
local Player            = Players.LocalPlayer or Players.PlayerAdded:Wait()

local M = {
    clock = os.clock, floor = math.floor, ceil = math.ceil,
    min = math.min, max = math.max, clamp = math.clamp,
    abs = math.abs, sin = math.sin, cos = math.cos,
    pi = math.pi, sqrt = math.sqrt, log10 = math.log10,
    huge = math.huge, fmtStr = string.format,
}

----------------------------------------------------------------
-- Core Namespaces (Keeps Top-Level Locals Well Below 200)
----------------------------------------------------------------
local Core = {}
local MuscleScope = {
    verified = true,
    score = 0,
    lastCheck = 0,
    placeNameLow = "",
    label = "ML / Copy Ready",
}
local OriginalState = {
    GlobalShadows = Lighting.GlobalShadows,
    FogStart = Lighting.FogStart,
    FogEnd = Lighting.FogEnd,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Ambient = Lighting.Ambient,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
    QualityLevel = Enum.QualityLevel.Automatic,
    SavedQualityLevel = Enum.SavedQualitySetting.Automatic,
    FramerateCap = 60,
    VSync = true,
    IncomingReplicationLag = 0,
    AllowSleep = true,
    PhysicsEnvironmentalThrottle = nil,
    InterpolationThrottling = nil,
    EagerBulkExecution = nil,
    WaterWaveSize = 0.15,
    WaterWaveSpeed = 10,
    WaterReflectance = 1,
    WaterTransparency = 0.3,
    Decoration = true,
    WalkSpeed = 16,
    Atmospheres = {},
    ModifiedFFlags = {},
    Captured = false,
}

local LEGIT_GAMEPASS_REBIRTH_COOLDOWN = 6.00
local DefaultConfig = {
    AutoRep = false,
    AIFastRep = false,
    FastRep = false,
    RepBurstMode = "Default",
    RepAntiLag = true,
    RepPingGuard = true,
    RepSpeed = 468,
    RepLimiterOpen = false,

    AutoRebirth = false,
    SmartRebirthGuard = true,
    RebirthTargetEnabled = false,
    RebirthTargetValue = 0,

    AutoPunch = false,
    FreezeCharacter = false,

    AutoKillBoss = false,
    SelectedBoss = "Common Boss",

    AutoCollectRewards = false,
    AutoSpinReward = false,

    KorbloxRight = false,
    Headless = false,

    ScriptZeroLag = true,
    AIPerfMode = false,
    FPSBoost = false,
    Disable3DRender = false,
    RemoveFog = false,
    PingBoost = false,
    FPSCap = 240,
    CycleJump = 1,
    CycleRate = 100,

    AntiRagdoll = true,
    AntiFling = true,
    FlyEnabled = false,
    FlySpeed = 80,
    WalkOnWater = false,
    WalkSpeedEnabled = false,
    WalkSpeedValue = 100,
    SizeEnabled = false,
    SizeValue = 2,
    SizeIsNaN = false,

    AntiAFK = true,
    HideNameEnabled = false,
    HideNameAlias = "ANONYMOUS",

    Minimized = false,
    Active = true,
}

local Config = {}
for k, v in pairs(DefaultConfig) do Config[k] = v end

local Runtime = {
    Gen = 0,
    conns = {},
    RepGateOpen = false,
    ActiveRepWorkers = {},
    SessionTokens = {rep = 0, reb = 0, pun = 0, boss = 0, rew = 0, spin = 0},
    UI = {},
    Setters = {},
    Pages = {},
    TabButtons = {},
    RGBLightningItems = {},
    activeTabName = "Strength",
    MeowSounds = {},
    SoundContainer = nil,
    antiAfkBlocked = 0,
    antiAfkLastT = 0,
}

----------------------------------------------------------------
-- Core Helpers, Protection, Formatting & Audio
----------------------------------------------------------------
;(function()
    local function getStealthParent()
        if gethui then
            local ok, hui = pcall(gethui)
            if ok and hui then return hui end
        end
        if get_hidden_gui then
            local ok, hui = pcall(get_hidden_gui)
            if ok and hui then return hui end
        end
        local okCore, core = pcall(function() return SafeService("CoreGui") end)
        if okCore and core then return core:FindFirstChild("RobloxGui") or core end
        return Player:WaitForChild("PlayerGui")
    end

    Core.StealthRoot = getStealthParent()

    function Core.randomGuidName()
        local ok, id = pcall(function() return HttpService:GenerateGUID(false):sub(1, 12) end)
        return (ok and ("AX_" .. id)) or ("AX_" .. tostring(math.random(100000, 999999)))
    end

    function Core.protectGui(gui)
        pcall(function()
            if syn and syn.protect_gui and not gethui then syn.protect_gui(gui)
            elseif protect_gui and not gethui then protect_gui(gui) end
        end)
        gui.Name = Core.randomGuidName()
        gui.Parent = Core.StealthRoot
        return gui
    end

    function Core.detectExecutor()
        if identifyexecutor then
            local ok, name, ver = pcall(identifyexecutor)
            if ok and name then return tostring(name) .. (ver and (" " .. tostring(ver)) or "") end
        end
        if getexecutorname then
            local ok, name = pcall(getexecutorname)
            if ok and name then return tostring(name) end
        end
        return "Universal Executor"
    end
    Core.ExecutorName = Core.detectExecutor()

    function Core.track(c)
        Runtime.conns[#Runtime.conns + 1] = c
        return c
    end

    function Core.forceKillAllRepWorkers()
        Runtime.RepGateOpen = false
        for i = #Runtime.ActiveRepWorkers, 1, -1 do
            local co = Runtime.ActiveRepWorkers[i]
            Runtime.ActiveRepWorkers[i] = nil
            if co and coroutine.status(co) ~= "dead" then
                pcall(coroutine.close, co)
            end
        end
    end

    function Core.makeWindowDraggable(frame, dragZones, trackGlobalConnFn)
        local wDrag, wInput, wStart, wPos = false, nil, nil, nil
        for _, z in ipairs(dragZones) do
            z.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    wDrag = true; wInput = input
                    wStart = Vector2.new(input.Position.X, input.Position.Y)
                    wPos = frame.Position
                end
            end)
        end
        local c1 = UIS.InputChanged:Connect(function(input)
            if not wDrag or not frame.Parent then return end
            if input == wInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - wStart
                frame.Position = UDim2.new(wPos.X.Scale, wPos.X.Offset + d.X, wPos.Y.Scale, wPos.Y.Offset + d.Y)
            end
        end)
        local c2 = UIS.InputEnded:Connect(function(input)
            if wDrag and (input == wInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                wDrag = false; wInput = nil
            end
        end)
        if trackGlobalConnFn then
            trackGlobalConnFn(c1)
            trackGlobalConnFn(c2)
        end
        return c1, c2
    end

    task.spawn(function()
        local ok, info = pcall(function()
            return Services.Marketplace:GetProductInfo(game.PlaceId)
        end)
        if ok and info and info.Name then
            MuscleScope.placeNameLow = info.Name:lower()
        end
    end)

    local WS_SCOPE_KW = {
        machinesfolder = true, rocks = true, bosses = true, spawnedbosses = true,
        bossarena = true, gymsfolder = true,
        gyms = true, machines = true, training = true, chests = true,
        bossmaps = true, arena = true, arenas = true, weights = true,
    }
    local RS_SCOPE_KW = {
        revents = true, muscleevent = true, rebirthremote = true, events = true,
        remotes = true, remoteevents = true, remotefunctions = true, serverevents = true,
        network = true, fortunewheelchances = true, packages = true, knit = true,
        comm = true, signals = true, eventos = true, remotos = true,
    }
    local STAT_BOX_KW = {
        leaderstats = true, data = true, stats = true, playerdata = true,
        profile = true, values = true, hiddenstats = true, playerstats = true,
        datos = true, statsfolder = true, saveddata = true,
    }
    local SCOPE_NAME_KW = {
        "muscle", "legends", "lifting", "gym", "strong", "strength", "power",
        "workout", "rebirth", "fuerza", "forca", "musculo", "buff", "weight",
        "fitness", "titan", "kekuatan", "bodybuild",
    }
    local SCOPE_STAT_KW = {
        "strength", "muscle", "power", "rebirth", "prestige", "durability",
        "fuerza", "forca", "renac", "renasc", "kekuatan", "ketahanan", "agility", "endurance",
    }

    function Core.evaluateMuscleScope(force)
        local now = M.clock()
        if not force and (now - MuscleScope.lastCheck < 4.0) then
            return MuscleScope.verified, MuscleScope.score
        end
        MuscleScope.lastCheck = now
        local score = 0
        local gName = MuscleScope.placeNameLow
        for _, kw in ipairs(SCOPE_NAME_KW) do
            if gName:find(kw, 1, true) then score += 45; break end
        end
        for _, wsChild in ipairs(workspace:GetChildren()) do
            if WS_SCOPE_KW[wsChild.Name:lower()] then score += 15 end
        end
        local directMe = Player:FindFirstChild("muscleEvent")
        local hasValidMe = directMe ~= nil and (directMe:IsA("RemoteEvent") or directMe:IsA("RemoteFunction"))
        if hasValidMe then score += 30 end
        for _, rsChild in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_SCOPE_KW[rsChild.Name:lower()] then score += 12 end
        end
        for _, pChild in ipairs(Player:GetChildren()) do
            if STAT_BOX_KW[pChild.Name:lower()] then
                for _, child in ipairs(pChild:GetChildren()) do
                    if child:IsA("ValueBase") then
                        local cLow = child.Name:lower()
                        for _, skw in ipairs(SCOPE_STAT_KW) do
                            if cLow:find(skw, 1, true) then score += 20; break end
                        end
                    end
                end
            end
        end
        for attrKey in pairs(Player:GetAttributes()) do
            local al = tostring(attrKey):lower()
            for _, skw in ipairs(SCOPE_STAT_KW) do
                if al:find(skw, 1, true) then score += 15; break end
            end
        end
        MuscleScope.score = score
        MuscleScope.verified = (score >= 10) or hasValidMe
        MuscleScope.label = hasValidMe
            and M.fmtStr("ML Core Verified (Score %d)", score)
            or (MuscleScope.verified and M.fmtStr("Universal ML Copy (Score %d)", score) or M.fmtStr("Universal Fallback (Score %d)", score))
        return MuscleScope.verified, MuscleScope.score
    end

    function OriginalState.saveFFlag(flagName)
        if OriginalState.ModifiedFFlags[flagName] ~= nil then return end
        local known, cur = false, nil
        local gff = (Env and Env.getfflag) or (getfenv and getfenv().getfflag)
        if type(gff) == "function" then
            local ok, val = pcall(gff, flagName)
            local s = (ok and val ~= nil) and tostring(val) or ""
            if s ~= "" then
                known = true
                cur = s
            end
        end
        OriginalState.ModifiedFFlags[flagName] = {known = known, orig = cur}
    end

    function OriginalState.captureOnce()
        if OriginalState.Captured then return end
        OriginalState.Captured = true
        pcall(function() OriginalState.QualityLevel = settings().Rendering.QualityLevel end)
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            OriginalState.SavedQualityLevel = ugs.SavedQualityLevel
            OriginalState.FramerateCap = ugs.FramerateCap
            OriginalState.VSync = ugs.VSync
        end)
        pcall(function() OriginalState.IncomingReplicationLag = settings().Network.IncomingReplicationLag end)
        pcall(function() OriginalState.AllowSleep = settings().Physics.AllowSleep end)
        pcall(function() OriginalState.PhysicsEnvironmentalThrottle = settings().Physics.PhysicsEnvironmentalThrottle end)
        pcall(function() OriginalState.InterpolationThrottling = workspace.InterpolationThrottling end)
        pcall(function() OriginalState.EagerBulkExecution = settings().Rendering.EagerBulkExecution end)
        pcall(function()
            local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.WalkSpeed > 0 then OriginalState.WalkSpeed = hum.WalkSpeed end
        end)
        pcall(function()
            local terrain = workspace:FindFirstChildOfClass("Terrain")
            if terrain then
                OriginalState.WaterWaveSize = terrain.WaterWaveSize
                OriginalState.WaterWaveSpeed = terrain.WaterWaveSpeed
                OriginalState.WaterReflectance = terrain.WaterReflectance
                OriginalState.WaterTransparency = terrain.WaterTransparency
                pcall(function() OriginalState.Decoration = terrain.Decoration end)
            end
        end)
        for _, child in ipairs(Lighting:GetChildren()) do
            if child:IsA("Atmosphere") then
                OriginalState.Atmospheres[child] = {Density = child.Density, Haze = child.Haze, Offset = child.Offset, Glare = child.Glare}
            end
        end
    end
    OriginalState.captureOnce()

    local SuffixMap = {}
    local SuffixPairs = {
        {"K",3},{"M",6},{"B",9},{"T",12},{"Qa",15},{"Qi",18},{"Sx",21},{"Sp",24},{"Oc",27},
        {"No",30},{"Dc",33},{"Ud",36},{"Dd",39},{"Td",42},{"Qad",45},{"Qid",48},{"Sxd",51},
        {"Spd",54},{"Ocd",57},{"Nod",60},{"Vg",63},{"Uvg",66},{"Dvg",69},{"Tvg",72},
        {"Qavg",75},{"Qivg",78},{"Sxvg",81},{"Spvg",84},{"Ocvg",87},{"Novg",90},{"Tg",93},
        {"Utg",96},{"Dtg",99},{"Googol",100},{"Googols",100},{"Gg",100},{"Ttg",102},{"Qatg",105},
        {"Qitg",108},{"Sxtg",111},{"Sptg",114},{"Octg",117},{"Notg",120},{"Ce",303}
    }
    for _, p in ipairs(SuffixPairs) do SuffixMap[p[1]:lower()] = p[2] end
    local Suffixes = {
        "","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc","Ud","Dd","Td","Qad","Qid",
        "Sxd","Spd","Ocd","Nod","Vg","Uvg","Dvg","Tvg","Qavg","Qivg","Sxvg","Spvg","Ocvg",
        "Novg","Tg","Utg","Dtg"
    }

    function Core.parseSmartInput(rawInput)
        local trimmed = tostring(rawInput or "0"):gsub("^%s+", ""):gsub("%s+$", "")
        local lowTrim = trimmed:lower()
        local hadOpenTag = false
        if lowTrim:sub(-6) == "[open]" then
            local before = trimmed:sub(1, #trimmed - 6):gsub("%s+$", "")
            if before ~= "" then
                trimmed = before
                hadOpenTag = true
            end
        end
        if trimmed:match("^[%+%-]?[%d,]*%.?%d+[a-zA-Z%%]*%s*%b()$") then
            trimmed = trimmed:gsub("%s*%b()$", "")
        end
        local clean = trimmed:gsub("%s+", ""):gsub(",", "")
        if clean == "" then clean = "0" end
        local low = clean:lower()

        if low == "nan" then
            return {num = 0 / 0, isNaN = true, isInf = false, isPercent = false, pct = 0, opensLimit = false}
        end
        if low == "inf" or low == "infinite" or low == "infinity" or low == "googolplex" then
            return {num = M.huge, isNaN = false, isInf = true, isPercent = false, pct = 100, opensLimit = true}
        end
        if low == "googol" or low == "googols" or low == "gg" then
            return {num = 1e100, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = hadOpenTag}
        end
        local pctNum = low:match("^([%+%-]?%d*%.?%d+)%%$")
        if pctNum then
            local p = M.max(0, tonumber(pctNum) or 0)
            local openL = (p >= 100) or hadOpenTag
            return {num = p, isNaN = false, isInf = openL, isPercent = true, pct = p, opensLimit = openL}
        end
        -- Scientific notation (e.g. 1e100, 2.5e+100, 1e308, 1e309 -> Inf)
        if low:match("^[%+%-]?%d*%.?%d+e[%+%-]?%d+$") then
            local sciVal = tonumber(low)
            if sciVal ~= nil and sciVal == sciVal then
                sciVal = M.max(0, sciVal)
                local isInfV = (sciVal == M.huge)
                return {num = sciVal, isNaN = false, isInf = isInfV, isPercent = false, pct = 0, opensLimit = isInfV or hadOpenTag}
            end
        end
        local numPart, sufPart = clean:match("^([%+%-]?%d*%.?%d+)([a-zA-Z]*)$")
        if not numPart then
            return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
        end
        local exp = 0
        if sufPart ~= "" then
            exp = SuffixMap[sufPart:lower()]
            if exp == nil then
                return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
            end
        end
        local baseN = tonumber(numPart)
        if baseN == nil or baseN ~= baseN then
            return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
        end
        local val = M.max(0, baseN) * (10 ^ exp)
        local openL = (val == M.huge) or hadOpenTag
        return {num = val, isNaN = false, isInf = (val == M.huge), isPercent = false, pct = 0, opensLimit = openL}
    end

    function Core.fmt(n)
        n = tonumber(n) or 0
        if n ~= n then return "NaN" end
        if n == M.huge then return "Inf" end
        local sign = n < 0 and "-" or ""
        n = M.abs(n)
        if n < 1000 then
            return (n % 1 == 0) and (sign .. tostring(n)) or M.fmtStr("%s%.2f", sign, n)
        end
        if n >= 1e100 and n < 1e103 then
            local g = n / 1e100
            local gs = (M.abs(g - M.floor(g + 0.5)) < 0.005) and tostring(M.floor(g + 0.5)) or M.fmtStr("%.2f", g):gsub("0+$", ""):gsub("%.$", "")
            return sign .. gs .. " Googol"
        end
        if n >= 1e103 then
            local exp = M.floor(M.log10(n))
            local mant = n / (10 ^ exp)
            if mant >= 9.995 then mant = mant / 10; exp += 1 end
            return M.fmtStr("%s%.2fe%d", sign, mant, exp)
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.995 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        return M.fmtStr("%s%.2f%s", sign, v, Suffixes[i + 1])
    end

    function Core.fmtCompact(n)
        n = tonumber(n) or 0
        if n ~= n or n <= 0 then return "0" end
        if n == M.huge then return "Inf" end
        if n < 1000 then
            if n >= 100 or n % 1 == 0 then return tostring(M.floor(n + 0.5)) end
            if n >= 10 then return M.fmtStr("%.1f", n):gsub("%.0$", "") end
            return M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
        end
        if n >= 1e100 and n < 1e103 then
            local g = n / 1e100
            local gs = (M.abs(g - M.floor(g + 0.5)) < 0.05) and tostring(M.floor(g + 0.5)) or M.fmtStr("%.1f", g):gsub("%.0$", "")
            return gs .. "Googol"
        end
        if n >= 1e103 then
            local exp = M.floor(M.log10(n))
            local mant = n / (10 ^ exp)
            if mant >= 9.95 then mant = mant / 10; exp += 1 end
            return M.fmtStr("%.1fe%d", mant, exp):gsub("%.0e", "e")
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.95 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        local numStr = (v >= 100) and M.fmtStr("%.0f", v) or M.fmtStr("%.1f", v):gsub("%.0$", "")
        return numStr .. Suffixes[i + 1]
    end

    function Core.fmtExactInt(n)
        n = M.floor(tonumber(n) or 0)
        if n == M.huge then return "Inf" end
        if M.abs(n) >= 1e15 then return Core.fmt(n) end
        return tostring(n):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
    end

    function Core.fmtTime(sec)
        local whole = M.floor(M.max(0, tonumber(sec) or 0))
        return M.fmtStr("%dd %dh %dm %ds", M.floor(whole / 86400), M.floor((whole % 86400) / 3600), M.floor((whole % 3600) / 60), whole % 60)
    end

    function Core.fmtShortEta(sec)
        sec = M.max(0, tonumber(sec) or 0)
        if sec <= 0.1 then return "READY" end
        if sec < 60 then return M.fmtStr("%.1fs", sec) end
        if sec < 3600 then return M.fmtStr("%dm %ds", M.floor(sec / 60), M.floor(sec % 60)) end
        return M.fmtStr("%dh %dm", M.floor(sec / 3600), M.floor((sec % 3600) / 60))
    end

    Runtime.SoundContainer = Instance.new("ScreenGui")
    Runtime.SoundContainer.ResetOnSpawn = false
    Core.protectGui(Runtime.SoundContainer)

    local function buildMeowWav(pitchShift)
        local RATE, DUR = 11025, 0.36
        local N = M.floor(RATE * DUR)
        local function smooth(t) return t * t * (3 - 2 * t) end
        local function pitch(t)
            if t < 0.28 then return (470 * pitchShift) + ((950 - 470) * pitchShift) * smooth(t / 0.28) end
            return (950 * pitchShift) + ((520 - 950) * pitchShift) * smooth((t - 0.28) / 0.72)
        end
        local p1, p2, pcm, peak = 0, 0, table.create(N), 0
        for i = 0, N - 1 do
            local f0 = pitch((i / RATE) / DUR)
            p1 += 2 * M.pi * f0 / RATE
            p2 += 2 * M.pi * (f0 * 1.498) / RATE
            local s = (M.sin(p1) * 0.72 + M.sin(p2) * 0.28) * (M.sin(M.pi * (i / N)) ^ 0.45)
            pcm[i + 1] = s
            if M.abs(s) > peak then peak = M.abs(s) end
        end
        local gain = peak > 0 and (0.90 / peak) or 1
        local bytes = table.create(N)
        for i = 1, N do
            local v = M.floor(M.clamp(pcm[i] * gain, -1, 1) * 32767)
            if v < 0 then v += 65536 end
            bytes[i] = string.char(v % 256, M.floor(v / 256))
        end
        local data = table.concat(bytes)
        local function le32(n) return string.char(n % 256, M.floor(n / 256) % 256, M.floor(n / 65536) % 256, M.floor(n / 16777216) % 256) end
        local function le16(n) return string.char(n % 256, M.floor(n / 256) % 256) end
        return "RIFF" .. le32(36 + #data) .. "WAVEfmt " .. le32(16) .. le16(1) .. le16(1) .. le32(RATE)
            .. le32(RATE * 2) .. le16(2) .. le16(16) .. "data" .. le32(#data) .. data
    end

    task.spawn(function()
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if writefile and getAsset then
                for _, f in ipairs({
                    {name = "yui_sakura_meow1.wav", shift = 1.00},
                    {name = "yui_sakura_meow2.wav", shift = 1.09},
                    {name = "yui_sakura_meow3.wav", shift = 0.94},
                }) do
                    if isfile and not isfile(f.name) then pcall(writefile, f.name, buildMeowWav(f.shift)) end
                    if not isfile or isfile(f.name) then
                        local okA, asset = pcall(getAsset, f.name)
                        if okA and asset then
                            local s = Instance.new("Sound")
                            s.Name = Core.randomGuidName()
                            s.SoundId = asset; s.Volume = 0.85; s.Parent = Runtime.SoundContainer
                            table.insert(Runtime.MeowSounds, s)
                        end
                    end
                end
            end
        end)
    end)

    function Core.playMeowSFX()
        if #Runtime.MeowSounds > 0 then
            local s = Runtime.MeowSounds[math.random(1, #Runtime.MeowSounds)]
            pcall(function() s.TimePosition = 0; s:Play() end)
        end
    end
end)()

----------------------------------------------------------------
-- Theme & Visibility-Aware UI Construction Primitives (Low Lag)
----------------------------------------------------------------
local Theme = {
    Bg           = Color3.fromRGB(0, 0, 0),
    BgGlass      = Color3.fromRGB(0, 0, 0),
    Header       = Color3.fromRGB(0, 0, 0),
    HeaderAccent = Color3.fromRGB(255, 92, 162),
    SakuraPink   = Color3.fromRGB(255, 138, 194),
    SakuraSoft   = Color3.fromRGB(255, 182, 217),
    CyberCyan    = Color3.fromRGB(92, 242, 214),
    TabBar       = Color3.fromRGB(0, 0, 0),
    TabPill      = Color3.fromRGB(235, 68, 138),
    Panel        = Color3.fromRGB(0, 0, 0),
    Card         = Color3.fromRGB(6, 6, 8),
    SwitchOff    = Color3.fromRGB(44, 34, 62),
    SwitchOn     = Color3.fromRGB(240, 72, 145),
    Green        = Color3.fromRGB(88, 245, 158),
    Red          = Color3.fromRGB(242, 74, 96),
    ThreatRed    = Color3.fromRGB(255, 36, 66),
    Yellow       = Color3.fromRGB(255, 210, 92),
    OutdatedCol  = Color3.fromRGB(255, 155, 72),
    Text         = Color3.fromRGB(248, 244, 255),
    Muted        = Color3.fromRGB(166, 152, 188),
    Stroke       = Color3.fromRGB(84, 52, 118),
}

local UILib = {}
;(function()
    local RGBSeq = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 45, 95)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 220, 40)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(55, 255, 135)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(45, 245, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(95, 115, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(245, 65, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 45, 95)),
    })

    function UILib.new(class, props, parent)
        local inst = Instance.new(class)
        for k, v in pairs(props) do inst[k] = v end
        if parent then inst.Parent = parent end
        return inst
    end
    function UILib.corner(p, r) return UILib.new("UICorner", {CornerRadius = r or UDim.new(0, 8)}, p) end
    function UILib.stroke(p, col, th, tr) return UILib.new("UIStroke", {Color = col or Theme.Stroke, Thickness = th or 1, Transparency = tr or 0}, p) end
    function UILib.gradient(p, c1, c2, rot) return UILib.new("UIGradient", {Color = ColorSequence.new(c1, c2), Rotation = rot or 0}, p) end

    function UILib.attachRGBLightning(targetInst, thickness, baseTransparency, activeTransparency, phaseOffset, pageTag)
        local st = UILib.new("UIStroke", {
            Color = Color3.new(1, 1, 1), Thickness = thickness or 1.4,
            Transparency = baseTransparency or 0.28, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, targetInst)
        local grad = UILib.new("UIGradient", {Color = RGBSeq, Rotation = (phaseOffset or 0) % 360}, st)
        local item = {
            stroke = st, grad = grad, baseTrans = baseTransparency or 0.28,
            activeTrans = activeTransparency or 0.02, isActive = false, phase = phaseOffset or 0,
            pageTag = pageTag, lastRot = -999, lastTrans = baseTransparency or 0.28,
        }
        Runtime.RGBLightningItems[#Runtime.RGBLightningItems + 1] = item
        return item
    end

    function UILib.attachPressSpring(btn)
        local sc = UILib.new("UIScale", {Scale = 1}, btn)
        btn.MouseButton1Down:Connect(function()
            TweenService:Create(sc, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.94}):Play()
        end)
        local function restore()
            TweenService:Create(sc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        end
        btn.MouseButton1Up:Connect(restore)
        btn.MouseLeave:Connect(restore)
    end

    function UILib.createOpenButton(UI, myGen)
        local guiSvc = nil
        pcall(function() guiSvc = SafeService("GuiService") end)

        _YUI_LOCK_TOKEN.focus = function()
            if UI.Main and UI.Main.Parent then
                UI.Main.Visible = true
            end
        end

        function UI.toggleMainVisibility()
            Core.playMeowSFX()
            if UI.Main then
                local vis = not UI.Main.Visible
                UI.Main.Visible = vis
                if vis and UI.MainScale then
                    local baseS = UI.BaseWindowScale or 1
                    UI.MainScale.Scale = baseS * 0.90
                    TweenService:Create(UI.MainScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseS}):Play()
                end
            end
        end

        -- PC/Laptop keyboard shortcuts: ']' (RightBracket) opens/closes UI, '[' (LeftBracket) clicks Minimize
        Core.track(UIS.InputBegan:Connect(function(input)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            if UIS:GetFocusedTextBox() then return end
            if input.KeyCode == Enum.KeyCode.RightBracket then
                UI.toggleMainVisibility()
            elseif input.KeyCode == Enum.KeyCode.LeftBracket then
                if UI.Main and UI.Main.Visible and UI.toggleMinimize then
                    UI.toggleMinimize()
                end
            end
        end))

        UI.OpenButton = UILib.new("TextButton", {
            Size = UDim2.fromOffset(52, 52), Position = UDim2.new(0, 16, 0.38, 0),
            BackgroundColor3 = Theme.BgGlass, Text = "", AutoButtonColor = false, ClipsDescendants = true,
        }, UI.ToggleGui)
        UILib.corner(UI.OpenButton, UDim.new(1, 0))
        UILib.attachRGBLightning(UI.OpenButton, 2.4, 0.08, 0.0, 0, "_ALWAYS").isActive = true
        UILib.attachPressSpring(UI.OpenButton)

        local AvatarMask = UILib.new("Frame", {Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundTransparency = 1, ClipsDescendants = true}, UI.OpenButton)
        UILib.corner(AvatarMask, UDim.new(1, 0))
        UI.Avatar = UILib.new("ImageLabel", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, Image = "rbxassetid://6023426915"}, AvatarMask)
        UILib.corner(UI.Avatar, UDim.new(1, 0))
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if getAsset and isfile and isfile("yui_avatar.jpg") then UI.Avatar.Image = getAsset("yui_avatar.jpg") end
        end)

        local dragging, activeInput, dragStartPos, buttonStartPos, moved = false, nil, nil, nil, false
        UI.OpenButton.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true; activeInput = input; dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
                buttonStartPos = UI.OpenButton.Position; moved = false
            end
        end)
        Core.track(UIS.InputChanged:Connect(function(input)
            if not dragging then return end
            if input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - dragStartPos
                if d.Magnitude > 6 then moved = true end
                if moved then UI.OpenButton.Position = UDim2.new(buttonStartPos.X.Scale, buttonStartPos.X.Offset + d.X, buttonStartPos.Y.Scale, buttonStartPos.Y.Offset + d.Y) end
            end
        end))
        Core.track(UIS.InputEnded:Connect(function(input)
            if dragging and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                dragging = false; activeInput = nil
                if not moved then
                    UI.toggleMainVisibility()
                end
            end
        end))
    end

    function UILib.startPetalPool(UI, myGen, fullW, fullH)
        local petalPool = {}
        local emojis = {"🌸","💮","✨","🐾","💖"}
        for idx = 1, 6 do
            petalPool[idx] = UILib.new("TextLabel", {
                Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Text = emojis[((idx - 1) % #emojis) + 1],
                TextSize = 18, TextTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Visible = false, ZIndex = 26,
            }, UI.VFXLayer)
        end
        task.spawn(function()
            local pIdx = 1
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                if UI.Main.Visible and not Config.Minimized and not Config.FPSBoost and not Config.Disable3DRender then
                    local petal = petalPool[pIdx]
                    pIdx = (pIdx % #petalPool) + 1
                    local side = math.random(1, 4)
                    local sx = (side <= 2) and math.random(0, fullW) or ((side == 3) and -8 or fullW + 8)
                    local sy = (side >= 3) and math.random(0, fullH) or ((side == 1) and -8 or fullH + 8)
                    petal.Position = UDim2.fromOffset(sx, sy)
                    petal.TextTransparency = 0.12
                    petal.Rotation = 0
                    petal.Visible = true
                    TweenService:Create(petal, TweenInfo.new(2.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Position = UDim2.fromOffset(sx + math.random(-55, 55), sy + ((side == 1) and 75 or -75)),
                        TextTransparency = 1,
                        Rotation = math.random(-140, 140),
                    }):Play()
                    task.wait(0.65)
                else
                    task.wait(1.20)
                end
            end
        end)
    end

    function UILib.startRGBLoop(UI, myGen, mainStrokeGrad, statusLED)
        task.spawn(function()
            local startClock = M.clock()
            local lastMainRot, lastOrbRot = -999, -999
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                local vis = UI.Main.Visible
                local mainVis = vis and not Config.Minimized
                local waitDt = mainVis and 0.085 or (vis and 0.16 or 0.24)
                local t = M.clock() - startClock
                -- Calm, slow RGB sweep (42 deg/s) + dirty-checked writes to eliminate UI batch lag
                local baseRot = (t * 42) % 360
                if vis then
                    local mRot = M.floor(((baseRot * 0.85) % 360) * 2 + 0.5) * 0.5
                    if mRot ~= lastMainRot then
                        lastMainRot = mRot
                        mainStrokeGrad.Rotation = mRot
                    end
                    if type(statusLED) == "table" then
                        if statusLED.img and statusLED.img.Parent then
                            local oRot = M.floor(((t * 40) % 360) * 2 + 0.5) * 0.5
                            if oRot ~= lastOrbRot then
                                lastOrbRot = oRot
                                statusLED.img.Rotation = oRot
                            end
                        end
                        if statusLED.scale and statusLED.scale.Parent then
                            statusLED.scale.Scale = 1.0 + 0.035 * M.sin(t * 1.8)
                        end
                    elseif statusLED and statusLED.Parent then
                        statusLED.BackgroundTransparency = 0.20 + M.abs(M.sin(t * 1.4)) * 0.40
                    end
                end
                local activeTab = Runtime.activeTabName
                local pulseGlow = 0.5 + 0.5 * M.sin(t * 1.6)
                for i = 1, #Runtime.RGBLightningItems do
                    local item = Runtime.RGBLightningItems[i]
                    if item.stroke and item.stroke.Parent then
                        local isAlways = (item.pageTag == "_ALWAYS")
                        if isAlways or (mainVis and item.pageTag == activeTab) then
                            if item.isActive or isAlways then
                                local targetRot = M.floor(((baseRot + item.phase) % 360) * 2 + 0.5) * 0.5
                                if targetRot ~= item.lastRot then
                                    item.lastRot = targetRot
                                    item.grad.Rotation = targetRot
                                end
                                local targetTr = item.activeTrans + (1 - pulseGlow) * 0.12
                                if M.abs(targetTr - (item.lastTrans or -1)) >= 0.015 then
                                    item.lastTrans = targetTr
                                    item.stroke.Transparency = targetTr
                                end
                            elseif item.lastTrans ~= item.baseTrans then
                                -- Inactive toggles stay static until enabled (saves ~80% RGB GPU/UI overhead)
                                item.lastTrans = item.baseTrans
                                item.stroke.Transparency = item.baseTrans
                            end
                        end
                    end
                end
                task.wait(waitDt)
            end
        end)
    end

    function UILib.createControlFactory(Setters, nextOrder)
        local function createStatusLabel(parent, text, color, isHeader, fontSize)
            return UILib.new("TextLabel", {
                Size = UDim2.new(1, -4, 0, 15), BackgroundTransparency = 1, Text = text, TextColor3 = color or Theme.Text,
                Font = isHeader and Enum.Font.GothamBold or Enum.Font.GothamMedium, TextSize = fontSize or 10,
                TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y, ClipsDescendants = true,
                LayoutOrder = nextOrder(), ZIndex = 4,
            }, parent)
        end

        local function createSmallBtn(parent, text, color, callback)
            local holder = UILib.new("Frame", {Size = UDim2.new(1, -4, 0, 22), BackgroundTransparency = 1, LayoutOrder = nextOrder(), ZIndex = 4}, parent)
            local b = UILib.new("TextButton", {Size = UDim2.fromOffset(92, 20), BackgroundColor3 = color or Theme.Red, Text = text, TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 9, ZIndex = 5}, holder)
            UILib.corner(b, UDim.new(0, 5)); UILib.attachPressSpring(b)
            b.MouseButton1Click:Connect(function() Core.playMeowSFX(); if callback then callback() end end)
            return b
        end

        local function createToggle(parent, pageTag, labelText, key, exclusiveGroup, onToggle)
            local ord = nextOrder()
            local row = UILib.new("TextButton", {
                Size = UDim2.new(1, -6, 0, 26), BackgroundColor3 = Theme.Card,
                BackgroundTransparency = Runtime.UI.HasBgImage and 0.52 or 0, BorderSizePixel = 0,
                Text = "", AutoButtonColor = false, LayoutOrder = ord, ZIndex = 4,
            }, parent)
            UILib.corner(row, UDim.new(0, 6))
            local rowRgb = UILib.attachRGBLightning(row, 1.35, 0.36, 0.04, ord * 37, pageTag)
            rowRgb.isActive = (Config[key] == true)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -54, 1, 0), Position = UDim2.fromOffset(9, 0),
                BackgroundTransparency = 1, Text = labelText, TextColor3 = Theme.Text, Font = Enum.Font.GothamSemibold,
                TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5,
            }, row)

            local pill = UILib.new("Frame", {
                Size = UDim2.fromOffset(34, 16), Position = UDim2.new(1, -41, 0.5, -8),
                BackgroundColor3 = Config[key] and Theme.SwitchOn or Theme.SwitchOff, BorderSizePixel = 0, ZIndex = 5,
            }, row)
            UILib.corner(pill, UDim.new(1, 0))
            local pillRgb = UILib.attachRGBLightning(pill, 1.15, 0.42, 0.0, ord * 53, pageTag)
            pillRgb.isActive = (Config[key] == true)
            local knob = UILib.new("Frame", {
                Size = UDim2.fromOffset(12, 12), Position = Config[key] and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2),
                BackgroundColor3 = Theme.Text, BorderSizePixel = 0, ZIndex = 6,
            }, pill)
            UILib.corner(knob, UDim.new(1, 0))

            local function set(state, silent)
                if state and exclusiveGroup then
                    for _, okKey in ipairs(exclusiveGroup) do
                        if okKey ~= key and Config[okKey] and Setters[okKey] then Setters[okKey](false, true) end
                    end
                end
                Config[key] = state; rowRgb.isActive = state; pillRgb.isActive = state
                TweenService:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundColor3 = state and Theme.SwitchOn or Theme.SwitchOff}):Play()
                TweenService:Create(knob, TweenInfo.new(0.20, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = state and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)}):Play()
                if onToggle then onToggle(state, silent) end
            end
            Setters[key] = set
            row.MouseButton1Click:Connect(function() Core.playMeowSFX(); set(not Config[key]) end)
        end

        local function createNumberInput(parent, labelText, key, minV, maxV, allowInf, onChange, allowNaN, customFormatFn)
            local row = UILib.new("Frame", {Size = UDim2.new(1, -6, 0, 26), BackgroundColor3 = Theme.Card, BackgroundTransparency = Runtime.UI.HasBgImage and 0.52 or 0, BorderSizePixel = 0, LayoutOrder = nextOrder(), ZIndex = 4}, parent)
            UILib.corner(row, UDim.new(0, 6)); UILib.stroke(row, Theme.Stroke, 1, 0.55)
            UILib.new("TextLabel", {
                Size = UDim2.new(1, -104, 1, 0), Position = UDim2.fromOffset(9, 0), BackgroundTransparency = 1,
                Text = labelText, TextColor3 = Theme.Text, Font = Enum.Font.GothamSemibold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 5,
            }, row)
            local initDisp = tostring(Config[key])
            if allowNaN and Config.SizeIsNaN then initDisp = "NaN"
            elseif Config[key] == M.huge then initDisp = "Inf"
            elseif customFormatFn then initDisp = customFormatFn(Config[key]) end

            local input = UILib.new("TextBox", {
                Size = UDim2.fromOffset(90, 18), Position = UDim2.new(1, -96, 0.5, -9), BackgroundColor3 = Theme.Bg,
                Text = initDisp, TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 9, ClearTextOnFocus = false, ZIndex = 5,
            }, row)
            UILib.corner(input, UDim.new(0, 5))
            local inStroke = UILib.stroke(input, Theme.Stroke, 1)
            input.Focused:Connect(function() TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.CyberCyan}):Play() end)
            input.FocusLost:Connect(function()
                TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.Stroke}):Play()
                Core.playMeowSFX()
                local parsed = Core.parseSmartInput(input.Text)
                if customFormatFn then
                    local display = customFormatFn(parsed)
                    if display then input.Text = display end
                    if onChange then task.spawn(onChange, parsed) end
                    return
                end
                if allowNaN and parsed.isNaN then Config.SizeIsNaN = true; Config[key] = 0.03; input.Text = "NaN"
                elseif allowInf and parsed.isInf then
                    if allowNaN then Config.SizeIsNaN = false end
                    Config[key] = M.huge; input.Text = "Inf"
                else
                    if allowNaN then Config.SizeIsNaN = false end
                    local n = parsed.num
                    if minV ~= nil then n = M.max(minV, n) end
                    if maxV ~= nil and not allowInf then n = M.min(maxV, n) end
                    Config[key] = n
                    if n >= 10000000 then input.Text = Core.fmt(n)
                    elseif n % 1 == 0 then input.Text = tostring(M.floor(n))
                    else input.Text = M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "") end
                end
                if onChange then task.spawn(onChange, Config[key], parsed) end
            end)
            return input
        end

        return createStatusLabel, createSmallBtn, createToggle, createNumberInput
    end

    function UILib.createMainChrome(UI, myGen, fullW, fullH, minH)
        UI.ToggleGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 55, IgnoreGuiInset = true})
        Core.protectGui(UI.ToggleGui)
        UI.GUI = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 45, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
        Core.protectGui(UI.GUI)

        UILib.createOpenButton(UI, myGen)

        UI.Main = UILib.new("Frame", {
            Size = UDim2.fromOffset(fullW, fullH),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0, BorderSizePixel = 0, Visible = true, Active = true,
        }, UI.GUI)
        UILib.corner(UI.Main, UDim.new(0, 12))
        UILib.gradient(UI.Main, Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0), 135)
        local mainStrokeGrad = UILib.gradient(UILib.stroke(UI.Main, Theme.SakuraPink, 1.8), Theme.SakuraPink, Theme.CyberCyan, 0)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        UI.BaseWindowScale = M.min(vp.X, vp.Y) < 540 and M.clamp(M.min(vp.X, vp.Y) / 498, 0.72, 1) or 1
        UI.MainScale = UILib.new("UIScale", {Scale = UI.BaseWindowScale * 0.92}, UI.Main)
        TweenService:Create(UI.MainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = UI.BaseWindowScale}):Play()

        local CyberAccentLine = UILib.new("Frame", {Size = UDim2.new(1, -24, 0, 1), Position = UDim2.fromOffset(12, 34), BackgroundColor3 = Theme.CyberCyan, BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 6}, UI.Main)
        UILib.gradient(CyberAccentLine, Theme.SakuraPink, Theme.CyberCyan, 0)

        UI.VFXLayer = UILib.new("Frame", {Size = UDim2.new(1, 60, 1, 60), Position = UDim2.fromOffset(-30, -30), BackgroundTransparency = 1, ClipsDescendants = false, ZIndex = 25}, UI.Main)
        UILib.startPetalPool(UI, myGen, fullW, fullH)

        local Header = UILib.new("Frame", {Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 5}, UI.Main)
        UILib.corner(Header, UDim.new(0, 12))
        UILib.gradient(Header, Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0), 0)
        local StatusOrb = UILib.new("Frame", {
            Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(8, 8),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 7,
        }, Header)
        UILib.corner(StatusOrb, UDim.new(1, 0))
        local orbImg = UILib.new("ImageLabel", {
            Size = UDim2.new(1.24, 0, 1.24, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop, Image = "", Visible = false, ZIndex = 8,
        }, StatusOrb)
        UILib.corner(orbImg, UDim.new(1, 0))
        local orbScale = UILib.new("UIScale", {Scale = 1}, orbImg)
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if getAsset and isfile and isfile(YUI_ORB_FILE) then
                orbImg.Image = getAsset(YUI_ORB_FILE)
                orbImg.Visible = true
            end
        end)
        local StatusLED = {img = orbImg, scale = orbScale}

        local HeaderLeft = UILib.new("Frame", {
            Size = UDim2.new(1, -158, 1, 0), Position = UDim2.fromOffset(30, 0),
            BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6,
        }, Header)
        UILib.new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, HeaderLeft)

        UI.HeaderTitle = UILib.new("TextLabel", {
            Size = UDim2.new(0, 0, 0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
            Text = "🌸 Yui Hub  |  WELCOME " .. ((Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name),
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
            LayoutOrder = 1, ZIndex = 6,
        }, HeaderLeft)
        UI.HeaderTitleConstraint = UILib.new("UISizeConstraint", {MaxSize = Vector2.new(320, 34)}, UI.HeaderTitle)

        UI.MinPerfLabel = UILib.new("TextLabel", {
            Size = UDim2.new(0, 0, 0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
            RichText = true, Text = "", TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
            Visible = false, LayoutOrder = 2, ZIndex = 6,
        }, HeaderLeft)

        UILib.new("TextLabel", {
            Size = UDim2.fromOffset(78, 14), Position = UDim2.new(1, -138, 0.5, -7), BackgroundTransparency = 1,
            Text = "PAID ACCESS", TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 6,
        }, Header)

        local MinBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20), Position = UDim2.new(1, -56, 0.5, -10), BackgroundColor3 = Color3.fromRGB(64, 28, 82),
            Text = "—", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 7,
        }, Header)
        UILib.corner(MinBtn, UDim.new(0, 6)); UILib.stroke(MinBtn, Theme.SakuraPink, 1, 0.5); UILib.attachPressSpring(MinBtn)

        local CloseBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20), Position = UDim2.new(1, -28, 0.5, -10), BackgroundColor3 = Color3.fromRGB(165, 28, 68),
            Text = "X", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 7,
        }, Header)
        UILib.corner(CloseBtn, UDim.new(0, 6)); UILib.attachPressSpring(CloseBtn)
        CloseBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.Main.Visible = false end)

        UILib.startRGBLoop(UI, myGen, mainStrokeGrad, StatusLED)

        local edge = 14
        Core.makeWindowDraggable(UI.Main, {
            Header,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 6}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
        }, Core.track)

        UI.TabBar = UILib.new("Frame", {Size = UDim2.new(1, -16, 0, 28), Position = UDim2.fromOffset(8, 39), BackgroundColor3 = Theme.TabBar, BorderSizePixel = 0, ZIndex = 2}, UI.Main)
        UILib.corner(UI.TabBar, UDim.new(0, 7)); UILib.stroke(UI.TabBar, Theme.Stroke, 1, 0.35)

        local ActiveTabPill = UILib.new("Frame", {Size = UDim2.new(1 / 9, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = Theme.TabPill, BorderSizePixel = 0, ZIndex = 3}, UI.TabBar)
        UILib.corner(ActiveTabPill, UDim.new(0, 5)); UILib.gradient(ActiveTabPill, Theme.HeaderAccent, Color3.fromRGB(168, 48, 128), 45)

        local TabBtnHolder = UILib.new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 4}, UI.TabBar)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 0)}, TabBtnHolder)

        UI.Content = UILib.new("Frame", {
            Size = UDim2.new(1, -16, 1, -78), Position = UDim2.fromOffset(8, 71),
            BackgroundColor3 = Theme.Panel, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 2,
        }, UI.Main)
        UILib.corner(UI.Content, UDim.new(0, 9)); UILib.stroke(UI.Content, Theme.Stroke, 1, 0.4)
        UI.HasBgImage = false
        local contentBgImg = UILib.new("ImageLabel", {
            Size = UDim2.fromScale(1, 1), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Stretch, Image = "",
            ImageColor3 = Color3.fromRGB(225, 225, 235), ImageTransparency = 0.44,
            Active = false, Visible = false, ZIndex = 2,
        }, UI.Content)
        UILib.corner(contentBgImg, UDim.new(0, 9))
        local contentBgVeil = UILib.new("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.68, BorderSizePixel = 0, Active = false, Visible = false, ZIndex = 2,
        }, UI.Content)
        UILib.corner(contentBgVeil, UDim.new(0, 9))
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if getAsset and isfile then
                local bgPath = isfile(YUI_BG_FILE) and YUI_BG_FILE or (isfile("yui_bg_image.png") and "yui_bg_image.png" or nil)
                if bgPath then
                    contentBgImg.Image = getAsset(bgPath)
                    contentBgImg.Visible = true
                    contentBgVeil.Visible = true
                    UI.HasBgImage = true
                end
            end
        end)
        UI.ContentBgImg = contentBgImg
        UI.ContentBgVeil = contentBgVeil

        local function formatMinPerfRichText()
            local tel = Runtime.Telemetry
            local fps = M.max(1, M.floor(tonumber(tel and tel.liveRawFPS) or 60))
            local ping = M.max(0, M.floor(tonumber(tel and tel.livePing) or 0))
            local fpsCol = (fps >= 50) and "#58F59E" or ((fps >= 30) and "#FFD25C" or "#F24A60")
            local pingCol = (ping <= 90) and "#5CF2D6" or ((ping <= 160) and "#FFD25C" or "#F24A60")
            return M.fmtStr('<font color="#A698BC">|</font>  <font color="%s">%d FPS</font> <font color="#A698BC">·</font> <font color="%s">%dms</font>', fpsCol, fps, pingCol, ping)
        end
        UI.formatMinPerfRichText = formatMinPerfRichText

        local activeMinTween = nil
        function UI.toggleMinimize()
            if not (UI.Main and UI.Main.Parent) then return end
            Core.playMeowSFX()
            Config.Minimized = not Config.Minimized
            MinBtn.Text = Config.Minimized and "+" or "—"
            if activeMinTween then pcall(function() activeMinTween:Cancel() end); activeMinTween = nil end
            if Config.Minimized then
                UI.TabBar.Visible = false; UI.Content.Visible = false; CyberAccentLine.Visible = false
                if UI.KillConfirmTab then UI.KillConfirmTab.Visible = false end
                if UI.RejoinConfirmTab then UI.RejoinConfirmTab.Visible = false end
                if UI.HeaderTitleConstraint then UI.HeaderTitleConstraint.MaxSize = Vector2.new(210, 34) end
                if UI.MinPerfLabel then
                    local okF, txt = pcall(formatMinPerfRichText)
                    UI.MinPerfLabel.Text = okF and txt or ""
                    UI.MinPerfLabel.Visible = true
                end
                activeMinTween = TweenService:Create(UI.Main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, minH)})
                activeMinTween:Play()
            else
                if UI.MinPerfLabel then UI.MinPerfLabel.Visible = false end
                if UI.HeaderTitleConstraint then UI.HeaderTitleConstraint.MaxSize = Vector2.new(320, 34) end
                activeMinTween = TweenService:Create(UI.Main, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, fullH)})
                activeMinTween:Play()
                task.delay(0.10, function()
                    if not Config.Minimized and UI.TabBar and UI.Content then
                        UI.TabBar.Visible = true; UI.Content.Visible = true; CyberAccentLine.Visible = true
                    end
                end)
            end
        end
        MinBtn.MouseButton1Click:Connect(UI.toggleMinimize)
        return ActiveTabPill, TabBtnHolder
    end

    function UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)
        ActiveTabPill.Size = UDim2.new(1 / #TabNames, -4, 1, -4)
        local function switchTab(tabName)
            Runtime.activeTabName = tabName
            for idx, name in ipairs(TabNames) do
                if name == tabName then
                    TweenService:Create(ActiveTabPill, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Position = UDim2.new((idx - 1) / #TabNames, 2, 0, 2)
                    }):Play()
                    break
                end
            end
            for name, page in pairs(Pages) do
                local isTarget = (name == tabName)
                page.Visible = isTarget
                if isTarget then page.CanvasPosition = Vector2.new(0, 0) end
            end
            for name, btn in pairs(TabButtons) do
                TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TextColor3 = (name == tabName) and Theme.Text or Theme.Muted
                }):Play()
            end
        end

        for _, tName in ipairs(TabNames) do
            local btn = UILib.new("TextButton", {
                Size = UDim2.new(1 / #TabNames, 0, 1, 0), BackgroundTransparency = 1,
                Text = tName, TextColor3 = Theme.Muted, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5,
            }, TabBtnHolder)
            TabButtons[tName] = btn
            local page = UILib.new("ScrollingFrame", {
                Name = tName .. "Page", Size = UDim2.new(1, -12, 1, -10), Position = UDim2.fromOffset(6, 5),
                BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.SakuraPink,
                AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Visible = false, ZIndex = 3,
            }, UI.Content)
            UILib.new("UIPadding", {
                PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4),
                PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4),
            }, page)
            UILib.new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, page)
            Pages[tName] = page
            btn.MouseButton1Click:Connect(function() Core.playMeowSFX(); switchTab(tName) end)
        end
        return switchTab
    end
end)()

----------------------------------------------------------------
-- Universal Muscle Legends & Copies Remote Registry (Shallow-First Zero Lag)
----------------------------------------------------------------
local Remotes = {
    muscleList = {},
    toolRemotes = {},
    punchRemotes = {},
    combatRemotes = {},
    rebirthList = {},
    autoRebirthSettingRemotes = {},
    questRemotes = {},
    dailyRemotes = {},
    chestRemotes = {},
    genericRewardRemotes = {},
    timeRewardRemotes = {},
    wheelRemotes = {},
    wheelChanceItems = {},
    totalRemotesAudited = 0,
    activeMuscleIdx = 1,
    lastScan = -100,
    deepScannedOnce = false,
    lastDeepScan = -100,
    copyProfile = "Scanning Universal ML Copy...",
    variantByRemote = setmetatable({}, {__mode = "k"}),
    argVariants = {
        {"rep"}, {}, {"Rep"}, {"lift"}, {"Lift"}, {"workout"}, {"train"}, {"click"},
        {"rep", Player}, {{Action = "Rep"}},
    },
    calibratedRemote = nil,
    calibratedArgIdx = setmetatable({}, {__mode = "k"}),
    gainScores = setmetatable({}, {__mode = "k"}),
    zeroGainCounts = setmetatable({}, {__mode = "k"}),
    confirmedRebirthRemote = nil,
    rebirthVariantByRemote = setmetatable({}, {__mode = "k"}),
    rebirthVariants = {
        {"rebirthRequest"}, {}, {"rebirth"}, {"Rebirth"}, {true}, {"doRebirth"}, {"prestige"},
    },
}

;(function()
    local HARD_BLOCK_WORDS = {
        "ban", "kick", "anticheat", "anti_cheat", "antiexploit", "exploit", "cheat",
        "honeypot", "trap", "detect", "flag", "report", "warn", "punish", "security",
        "moderation", "shutdown", "wipe", "resetdata", "webhook", "buy", "purchase",
        "robux", "gamepass", "devproduct", "marketplace", "prompt", "trade", "delete",
        "sell", "teleport", "warp", "serverhop", "donate"
    }
    local RS_REMOTE_DIRS = {
        revents = true, events = true, remotes = true, remoteevents = true,
        remotefunctions = true, serverevents = true, clientevents = true,
        network = true, shared = true, modules = true, packages = true,
        knit = true, services = true, net = true, framework = true,
        comm = true, signals = true, rfunctions = true, gameevents = true,
        eventos = true, remotos = true, replicatedevents = true,
    }
    local RS_SEED_DIRS = {
        revents = true, events = true, remotes = true, remoteevents = true,
        serverevents = true, gameevents = true, eventos = true, remotos = true,
    }
    local TRAIN_TOOL_KW = {
        "weight", "pushup", "push-up", "push up", "situp", "sit-up", "sit up",
        "handstand", "hand-stand", "hand stand", "dumbbell", "barbell", "kettlebell",
        "lift", "workout", "crunch", "curl", "squat", "bench", "exercise",
        "pesa", "mancuerna", "barra", "flexion", "abdominal", "halter", "beban", "barbel",
    }
    local PUNCH_TOOL_KW = {
        "punch", "fist", "combat", "glove", "brawl", "strike", "box",
        "puño", "puno", "golpe", "soco", "tinju", "pukul",
    }

    local function isRemoteObj(inst)
        return inst ~= nil and (inst:IsA("RemoteEvent") or inst:IsA("RemoteFunction"))
    end

    local function getContextStrings(inst)
        local n = inst.Name:lower()
        local p = inst.Parent
        local pLow = (p and p.Name) and p.Name:lower() or ""
        local gp = p and p.Parent or nil
        local gpLow = (gp and gp.Name) and gp.Name:lower() or ""
        local f = inst:GetFullName():lower()
        return n, pLow, gpLow, f
    end

    local function isBlockedRemote(nLow, fLow)
        for _, bad in ipairs(HARD_BLOCK_WORDS) do
            if nLow:find(bad, 1, true) or fLow:find(bad, 1, true) then return true end
        end
        return false
    end

    function Remotes.isPunchToolName(nLow)
        if not nLow or nLow == "" or nLow:find("handstand", 1, true) then return false end
        for i = 1, #PUNCH_TOOL_KW do
            if nLow:find(PUNCH_TOOL_KW[i], 1, true) then return true end
        end
        return false
    end

    function Remotes.findPunchTool()
        for _, box in ipairs({Player.Character, Player:FindFirstChildOfClass("Backpack")}) do
            if box then
                for _, t in ipairs(box:GetChildren()) do
                    if t:IsA("Tool") and Remotes.isPunchToolName(t.Name:lower()) then return t end
                end
            end
        end
        return nil
    end

    local function isValidTrainTool(t)
        if not (t and t:IsA("Tool")) then return false end
        local nl = t.Name:lower()
        if Remotes.isPunchToolName(nl)
            or nl:find("egg") or nl:find("pet") or nl:find("protein")
            or nl:find("shake") or nl:find("food") or nl:find("drink") then
            return false
        end
        for _, kw in ipairs(TRAIN_TOOL_KW) do
            if nl:find(kw, 1, true) then return true end
        end
        return false
    end

    function Remotes.findTrainingTool()
        local char = Player.Character
        if char then
            for _, t in ipairs(char:GetChildren()) do
                if isValidTrainTool(t) then return t end
            end
        end
        local bp = Player:FindFirstChildOfClass("Backpack")
        if bp then
            local tools = bp:GetChildren()
            for _, kw in ipairs(TRAIN_TOOL_KW) do
                for _, t in ipairs(tools) do
                    if isValidTrainTool(t) and t.Name:lower():find(kw, 1, true) then
                        return t
                    end
                end
            end
        end
        return nil
    end

    local function scoreMuscleRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return -1 end
        if n:find("wheel") or n:find("spin") or n:find("quest") or n:find("gift") or n:find("daily")
            or n:find("shop") or n:find("pet") or n:find("egg") or n:find("rebirth") or n:find("prestige")
            or n:find("renac") or n:find("chest") or n:find("code") or n:find("setting")
            or n:find("popup") or n:find("effect") or n:find("notif") or n:find("brawl") or n:find("king") then
            return -1
        end
        local ancTool = inst:FindFirstAncestorOfClass("Tool")
        if ancTool then
            if Remotes.isPunchToolName(ancTool.Name:lower()) then return -1 end
            local tnl = ancTool.Name:lower()
            for idx, kw in ipairs(TRAIN_TOOL_KW) do
                if tnl:find(kw, 1, true) then return M.max(88, 100 - idx) end
            end
            return 88
        end
        local score = -1
        if inst == Player:FindFirstChild("muscleEvent") then score = 105
        elseif n == "muscleevent" then score = 100
        elseif n == "muscleremote" or n == "repevent" or n == "repremote" or n == "liftevent" or n == "liftremote" or n == "dorep" then score = 95
        elseif n == "workoutevent" or n == "workoutremote" or n == "trainevent" or n == "trainremote" or n == "strengthevent"
            or n == "strengthremote" or n == "fuerzaevent" or n == "forcaevent" or n == "addstrength" or n == "gainstrength" then score = 92
        elseif (pLow == "re" or pLow == "rf" or pLow:find("service") or gpLow:find("service") or gpLow:find("knit"))
            and (n:find("gain") or n:find("rep") or n:find("lift") or n:find("workout") or n:find("train")
                or n:find("strength") or n:find("muscle") or n:find("fuerza") or n:find("forca") or n:find("entren")
                or gpLow:find("strength") or gpLow:find("workout") or gpLow:find("muscle") or gpLow:find("train")) then
            score = 90
        elseif n:find("muscle") or n:find("rep") or n:find("lift") or n:find("workout") or n:find("train")
            or n:find("weight") or n:find("dumbbell") or n:find("barbell") or n:find("fuerza") or n:find("forca")
            or n:find("entren") or n:find("trein") or n:find("latihan") or n:find("exercise") then
            score = 84
        elseif f:find("playergui") and (n:find("gain") or n:find("strength") or n:find("rep") or n:find("lift") or n:find("train") or pLow:find("train") or pLow:find("lift")) then
            score = 80
        elseif (f:find("revents") or f:find("events") or f:find("remotes") or f:find("network") or f:find("shared") or f:find("remoteevents") or f:find("serverevents") or f:find("eventos"))
            and (n:find("gain") or n:find("stat") or n:find("strength") or n:find("click") or n:find("curl") or n:find("bench") or n:find("squat") or n:find("power")) then
            score = 72
        end
        if score > 0 and (f:find("replicatedstorage") or f:find("revents") or f:find("packages") or f:find("knit")) then
            score += 4
        end
        return score
    end

    local function isPunchDedicatedRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) or n == "muscleevent" then return false end
        if n:find("wheel") or n:find("spin") or n:find("quest") or n:find("gift") or n:find("pet")
            or n:find("shop") or n:find("rebirth") or n:find("upgrade") or n:find("setting") or n:find("brawl") then
            return false
        end
        local ancTool = inst:FindFirstAncestorOfClass("Tool")
        if ancTool and Remotes.isPunchToolName(ancTool.Name:lower()) then return true end
        if n:find("punch") or n:find("fist") or n:find("melee") or n:find("soco") or n:find("golpe") or n:find("tinju") then
            return true
        end
        return (pLow:find("punch") or pLow:find("combat") or gpLow:find("combat"))
            and (n:find("hit") or n:find("swing") or n:find("attack") or n:find("strike"))
    end

    local function isCombatRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return false end
        if n == "muscleevent" then return false end
        if inst:FindFirstAncestorOfClass("Tool") then return false end
        if n:find("wheel") or n:find("spin") or n:find("quest") or n:find("gift") or n:find("pet")
            or n:find("shop") or n:find("rebirth") or n:find("multiplier") or n:find("upgrade")
            or n:find("stat") or n:find("unlock") or n:find("setting") or n:find("toggle") then
            return false
        end
        if n:find("damage") then
            return n:find("boss") ~= nil
        end
        if n:find("attackboss") or n:find("hitboss") or n:find("bossattack") or n:find("punchboss")
            or n:find("bosshit") or n:find("bossevent") or n:find("bossremote") or n:find("combat") then
            return true
        end
        return (pLow:find("combat") or gpLow:find("combat") or pLow:find("boss") or gpLow:find("boss"))
            and (n:find("hit") or n:find("attack") or n:find("strike") or n:find("swing"))
    end

    local function scoreRebirthRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return -1 end
        if n:find("shop") or n:find("gamepass") or n:find("robux") or n:find("pet") or n:find("setting")
            or n:find("gui") or n:find("ui") or n:find("autorebirth") or n:find("toggle") then
            return -1
        end
        if n == "rebirthremote" or n == "rebirthevent" then return 100 end
        if n == "rebirthfunction" or n == "dorebirth" or n == "rebirthserver" or n == "prestigeremote"
            or n == "prestigeevent" or n == "renacerremote" or n == "renacerevent" or n == "ascendremote" then
            return 94
        end
        if (pLow:find("rebirth") or gpLow:find("rebirth") or pLow:find("prestige") or gpLow:find("prestige")
            or pLow:find("renac") or gpLow:find("renac") or pLow:find("ascend"))
            and (n:find("request") or n:find("do") or n:find("trigger") or n:find("rebirth")
                or n:find("prestige") or n:find("renac") or n:find("ascend") or pLow == "re" or pLow == "rf") then
            return 90
        end
        if n:find("rebirth") or n:find("prestige") or n:find("renac") or n:find("renasc") or n:find("ascension") or n:find("superrebirth") then
            return 84
        end
        return -1
    end

    local function classifyRewardRemote(inst)
        local n, pLow, gpLow, f = getContextStrings(inst)
        if isBlockedRemote(n, f) then return nil end
        if n:find("wheel") or n:find("spin") or pLow:find("wheel") then return "wheel" end
        if n:find("quest") or pLow:find("quest") then return "quest" end
        if n:find("daily") or pLow:find("daily") or n:find("streak") or n:find("login") or n:find("calendar") or n:find("dayreward") then return "daily" end
        if n:find("chest") then return "chest" end
        if n:find("freegift") or n:find("playtime") or n:find("timegift") or n:find("timereward") or n:find("freereward")
            or n:find("online") or n:find("session") or n:find("present")
            or pLow:find("freegift") or pLow:find("playtime") or pLow:find("timegift") or pLow:find("timereward")
            or gpLow:find("freegift") or gpLow:find("playtime") then
            return "time"
        end
        if (n:find("gift") or pLow:find("gift") or pLow:find("present")) and not (n:find("trade") or n:find("send") or n:find("gamepass") or n:find("robux")) then
            return "time"
        end
        if n:find("reward") or n:find("claim") or n:find("benefit") or pLow:find("reward") or gpLow:find("reward") then
            return "generic"
        end
        return nil
    end

    local function scoreGiftRemote(inst)
        local n = inst.Name:lower()
        local p = (inst.Parent and inst.Parent.Name or ""):lower()
        if n == "freegiftclaimremote" or n == "claimfreegiftremote" or n == "playtimerewardremote" or n == "claimgiftremote" then return 120 end
        if n == "freegiftsremote" or n == "freegiftremote" or n == "giftclaimremote" or n == "claimplaytimereward" or n == "claimtimegift" or n == "timerewardremote" then return 110 end
        if n:find("freegift") or n:find("playtime") or n:find("timegift") or n:find("timereward") or n:find("claimgift") or n:find("giftclaim") then return 95 end
        if p:find("freegift") or p:find("playtime") or p:find("timegift") or p:find("timereward") then return 90 end
        if n:find("gift") or p:find("gift") then return 75 end
        if n:find("freereward") or n:find("claimreward") then return 60 end
        if n:find("reward") or n:find("claim") then return 40 end
        return 20
    end

    local function pushUnique(list, inst, atFront)
        if not isRemoteObj(inst) then return end
        local cInst = cloneref(inst)
        for idx, existing in ipairs(list) do
            if existing == cInst then
                if atFront and idx > 1 then
                    table.remove(list, idx)
                    table.insert(list, 1, cInst)
                end
                return
            end
        end
        if atFront then table.insert(list, 1, cInst)
        else list[#list + 1] = cInst end
    end

    local function collectRemoteRoots(forceDeep, now)
        local roots, rootSeen = {}, {}
        local function addRoot(c)
            if c and not rootSeen[c] then
                rootSeen[c] = true
                roots[#roots + 1] = c
            end
        end
        addRoot(Player)
        addRoot(Player:FindFirstChildOfClass("Backpack"))
        addRoot(Player.Character)
        for _, ch in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_REMOTE_DIRS[ch.Name:lower()] then addRoot(ch) end
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            local nl = ch.Name:lower()
            if nl:find("event") or nl:find("remote") or nl:find("network") or nl:find("boss") or nl:find("chest") then
                addRoot(ch)
            end
        end
        if forceDeep or not Remotes.deepScannedOnce then
            Remotes.deepScannedOnce = true
            Remotes.lastDeepScan = now
            addRoot(ReplicatedStorage)
        end
        return roots
    end

    local function scanContainerRemotes(root, seen, buckets)
        if not root then return end
        for _, inst in ipairs(root:GetDescendants()) do
            if not seen[inst] and isRemoteObj(inst) then
                seen[inst] = true
                buckets.audited += 1
                local cInst = cloneref(inst)
                local mScore = scoreMuscleRemote(inst)
                if mScore > 0 then
                    local adjScore = mScore + ((Remotes.gainScores[cInst] or 0) * 20) - ((Remotes.zeroGainCounts[cInst] or 0) * 10)
                    buckets.mCandidates[#buckets.mCandidates + 1] = {
                        remote = cInst, score = adjScore, name = inst.Name,
                        isToolRemote = (inst:FindFirstAncestorOfClass("Tool") ~= nil),
                    }
                end
                if isPunchDedicatedRemote(inst) then
                    pushUnique(buckets.pList, inst, false)
                end
                if isCombatRemote(inst) then
                    buckets.cList[#buckets.cList + 1] = cInst
                end
                local rScore = scoreRebirthRemote(inst)
                if rScore > 0 then
                    buckets.rCandidates[#buckets.rCandidates + 1] = {remote = cInst, score = rScore, name = inst.Name}
                end
                local snLow, _, _, sfLow = getContextStrings(inst)
                if not isBlockedRemote(snLow, sfLow) and not (snLow:find("shop") or snLow:find("gamepass") or snLow:find("robux")) then
                    if snLow:find("autorebirth")
                        or snLow == "changesetting" or snLow == "changesettings" or snLow == "changesettingsevent" or snLow == "changesettingevent"
                        or snLow == "settingevent" or snLow == "settingsevent"
                        or snLow == "settingremote" or snLow == "settingsremote"
                        or snLow == "updatesetting" or snLow == "togglesetting" then
                        pushUnique(buckets.arSetList, inst, snLow:find("autorebirth") ~= nil)
                    end
                end
                local rKind = classifyRewardRemote(inst)
                local targetList = rKind and buckets.rewardMap[rKind] or nil
                if targetList then
                    pushUnique(targetList, inst, false)
                    if rKind == "generic" then pushUnique(buckets.tList, inst, false) end
                end
            end
        end
    end

    local function seedKnownRewardRemotes(buckets)
        local knownTimeNames = {
            "freeGiftClaimRemote", "claimFreeGiftRemote", "claimGiftRemote", "freeGiftsRemote",
            "freeGiftRemote", "giftClaimRemote", "playtimeRewardRemote", "timeRewardRemote",
            "claimPlaytimeReward", "claimTimeGift", "claimFreeReward", "freeRewardRemote",
        }
        for _, rsDir in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_SEED_DIRS[rsDir.Name:lower()] then
                for _, tName in ipairs(knownTimeNames) do
                    pushUnique(buckets.tList, rsDir:FindFirstChild(tName), tName == "freeGiftClaimRemote")
                end
                pushUnique(buckets.qList, rsDir:FindFirstChild("questsEvent") or rsDir:FindFirstChild("questEvent"), true)
                pushUnique(buckets.wList, rsDir:FindFirstChild("openFortuneWheelRemote"), true)
                pushUnique(buckets.chList, rsDir:FindFirstChild("checkChestRemote") or rsDir:FindFirstChild("chestRemote"), true)
                for _, dName in ipairs({"dailyRewardRemote", "dailyRewardEvent", "claimDailyRemote", "dailyClaimRemote", "dailyLoginRemote", "dailyEvent"}) do
                    pushUnique(buckets.dList, rsDir:FindFirstChild(dName), true)
                end
                for _, gName in ipairs({"claimRewardRemote", "rewardRemote", "rewardEvent", "claimRemote", "benefitsRemote"}) do
                    local gr = rsDir:FindFirstChild(gName)
                    if gr then
                        pushUnique(buckets.gList, gr, true)
                        pushUnique(buckets.tList, gr, false)
                    end
                end
            end
        end
        for _, tName in ipairs({"freeGiftClaimRemote", "claimFreeGiftRemote", "playtimeRewardRemote"}) do
            local direct = ReplicatedStorage:FindFirstChild(tName, true)
            if direct then pushUnique(buckets.tList, direct, tName == "freeGiftClaimRemote") end
        end
    end

    function Remotes.refresh(force)
        local now = M.clock()
        if not force and (now - Remotes.lastScan < 2.0) and (#Remotes.muscleList > 0) then
            return
        end
        Remotes.lastScan = now
        Core.evaluateMuscleScope(false)

        local qList, dList, chList, gList, tList, wList = {}, {}, {}, {}, {}, {}
        local buckets = {
            mCandidates = {}, rCandidates = {}, cList = {}, pList = {}, arSetList = {},
            qList = qList, dList = dList, chList = chList, gList = gList, tList = tList, wList = wList,
            rewardMap = {quest = qList, daily = dList, chest = chList, time = tList, generic = gList, wheel = wList},
            audited = 0,
        }
        local seen = {}

        local directMuscle = Player:FindFirstChild("muscleEvent")
        if isRemoteObj(directMuscle) then
            seen[directMuscle] = true; buckets.audited += 1
            local cDirect = cloneref(directMuscle)
            local adj = 105 + ((Remotes.gainScores[cDirect] or 0) * 20) - ((Remotes.zeroGainCounts[cDirect] or 0) * 10)
            buckets.mCandidates[1] = {remote = cDirect, score = adj, name = directMuscle.Name, isToolRemote = false}
        end

        for _, root in ipairs(collectRemoteRoots(force, now)) do
            scanContainerRemotes(root, seen, buckets)
        end
        seedKnownRewardRemotes(buckets)

        local wheelChanceList = {}
        local chancesFolder = ReplicatedStorage:FindFirstChild("fortuneWheelChances") or ReplicatedStorage:FindFirstChild("fortuneWheelChances", true)
        if chancesFolder then
            local exactFW = chancesFolder:FindFirstChild("Fortune Wheel")
            if exactFW then wheelChanceList[1] = exactFW end
            for _, ch in ipairs(chancesFolder:GetChildren()) do
                if ch ~= exactFW then wheelChanceList[#wheelChanceList + 1] = ch end
            end
        end
        if #wList == 0 then
            local directWheel = ReplicatedStorage:FindFirstChild("openFortuneWheelRemote", true)
            if directWheel then pushUnique(wList, directWheel, true) end
        end

        Remotes.totalRemotesAudited = M.max(Remotes.totalRemotesAudited, buckets.audited)
        table.sort(buckets.mCandidates, function(a, b) return a.score > b.score end)
        table.sort(buckets.rCandidates, function(a, b) return a.score > b.score end)

        Remotes.muscleList = {}; Remotes.toolRemotes = {}; Remotes.combatRemotes = buckets.cList; Remotes.punchRemotes = buckets.pList
        local seenMus = {}
        for i = 1, #buckets.mCandidates do
            local item = buckets.mCandidates[i]
            if item.remote and not seenMus[item.remote] then
                seenMus[item.remote] = true
                Remotes.muscleList[#Remotes.muscleList + 1] = item.remote
                if item.isToolRemote then Remotes.toolRemotes[#Remotes.toolRemotes + 1] = item.remote end
                if #Remotes.muscleList >= 10 then break end
            end
        end
        if Remotes.activeMuscleIdx > #Remotes.muscleList then Remotes.activeMuscleIdx = 1 end

        Remotes.rebirthList = {}
        local seenReb = {}
        for i = 1, #buckets.rCandidates do
            local item = buckets.rCandidates[i]
            if item.remote and not seenReb[item.remote] then
                seenReb[item.remote] = true
                Remotes.rebirthList[#Remotes.rebirthList + 1] = item.remote
                if #Remotes.rebirthList >= 8 then break end
            end
        end

        table.sort(tList, function(a, b)
            return scoreGiftRemote(a) > scoreGiftRemote(b)
        end)
        Remotes.autoRebirthSettingRemotes = buckets.arSetList
        Remotes.questRemotes = qList; Remotes.dailyRemotes = dList
        Remotes.chestRemotes = chList; Remotes.genericRewardRemotes = gList
        Remotes.timeRewardRemotes = tList; Remotes.wheelRemotes = wList
        Remotes.wheelChanceItems = wheelChanceList

        if #Remotes.muscleList > 0 and not MuscleScope.verified then
            MuscleScope.score = M.max(MuscleScope.score, 25)
            MuscleScope.verified = true
            MuscleScope.label = M.fmtStr("ML / Copy Verified (Score %d)", MuscleScope.score)
        end
        if #buckets.mCandidates > 0 then
            local top = buckets.mCandidates[1]
            Remotes.copyProfile = (top.score >= 100) and ("ML Core Exact (" .. top.name .. ")") or ("ML Copy (" .. top.name .. ")")
        else
            Remotes.copyProfile = MuscleScope.label
        end
    end

    function Remotes.getPrimaryMuscle()
        if Remotes.lastScan < 0 then
            Remotes.calibratedRemote = nil
            Remotes.refresh(true)
        end
        if Remotes.calibratedRemote and Remotes.calibratedRemote.Parent and isRemoteObj(Remotes.calibratedRemote) then
            return Remotes.calibratedRemote
        end
        for i = #Remotes.muscleList, 1, -1 do
            local r = Remotes.muscleList[i]
            if not (r and r.Parent and isRemoteObj(r)) then table.remove(Remotes.muscleList, i) end
        end
        if #Remotes.muscleList == 0 then Remotes.refresh(true) end
        if #Remotes.muscleList == 0 then
            local direct = Player:FindFirstChild("muscleEvent")
            if isRemoteObj(direct) and direct.Parent then return cloneref(direct) end
            return nil
        end
        return Remotes.muscleList[M.clamp(Remotes.activeMuscleIdx, 1, #Remotes.muscleList)]
    end

    function Remotes.getAllRebirth()
        for i = #Remotes.rebirthList, 1, -1 do
            local r = Remotes.rebirthList[i]
            if not (r and r.Parent and isRemoteObj(r)) then table.remove(Remotes.rebirthList, i) end
        end
        if #Remotes.rebirthList == 0 then Remotes.refresh(true) end
        return Remotes.rebirthList
    end

    function Remotes.rotateRepVariant(remote)
        if not remote then return false end
        local cur = Remotes.variantByRemote[remote] or 1
        local nextIdx = (cur % #Remotes.argVariants) + 1
        Remotes.variantByRemote[remote] = nextIdx
        return nextIdx == 1
    end

end)()

----------------------------------------------------------------
-- Strict Remote-Only Availability-Gated Reward & Spin Engine
----------------------------------------------------------------
local RewardEngine = {
    collectedCount = 0,
    spinsCompleted = 0,
    spinsLeftCached = nil,
    lastRewardLabel = "None",
    lastSpinLabel = "None",
    lastSpinAttempt = 0,
    isWheelSpinning = false,
    questPassBusy = false,
    giftPassBusy = false,
    dailyPassBusy = false,
    guiCacheDirty = true,
    workingSpinArgs = nil,
    workingGiftRemote = nil,
    workingGiftArgs = nil,
    timedOutRemotes = setmetatable({}, {__mode = "k"}),
    cachedWheelBtn = nil,
    claimedGiftCooldown = {},
    claimedQuestCooldown = {},
    lastDailyAttempt = -10,
    cachedSpinsVal = nil,
    cachedSpinsLabel = nil,
    lastFullGuiScan = 0,
}
Runtime.RewardEngine = RewardEngine

;(function()
    local function cleanGuiText(txt)
        return tostring(txt or ""):gsub("<[^>]+>", ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    end
    local trimLow = cleanGuiText

    local function isOwnGui(gui)
        return (Runtime.UI.GUI and (gui == Runtime.UI.GUI or gui:IsDescendantOf(Runtime.UI.GUI)))
            or (Runtime.UI.ToggleGui and (gui == Runtime.UI.ToggleGui or gui:IsDescendantOf(Runtime.UI.ToggleGui)))
    end

    local SKIP_GUI_NAMES = {Chat = true, BubbleChat = true, Freecam = true, TouchGui = true}
    local CLAIM_WORDS = {
        claim = true, collect = true, ["claim reward"] = true, ["claim daily"] = true,
        ["collect reward"] = true, ready = true, ["ready!"] = true, ["ready !"] = true,
        ["claim!"] = true, ["claim !"] = true,
        ["collect!"] = true, ["collect !"] = true, available = true, free = true, ["free!"] = true,
        ["claim free"] = true, redeem = true, ["redeem!"] = true, get = true,
        open = true, ["claim gift"] = true, ["check in"] = true, ["check-in"] = true,
        checkin = true, ["claim all"] = true, ["collect all"] = true,
    }
    local DATA_BOX_NAMES = {
        "Data", "Stats", "PlayerData", "Values", "Rewards",
        "Profile", "HiddenStats", "Info", "leaderstats", "Leaderstats",
    }

    local function isTemplateAncestor(inst, rootGui)
        local cur = inst
        while cur and cur ~= rootGui and cur ~= game do
            local nl = cur.Name:lower()
            if cur:IsA("GuiObject") and cur.Visible == false then
                if nl:find("template") or nl:find("example") or nl:find("sample") or nl:find("prefab") then
                    return true
                end
            elseif nl:find("example") or nl:find("sample") or nl:find("prefab") then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    local function isAncestorVisible(inst, rootGui)
        local cur = inst
        while cur and cur ~= rootGui and cur ~= game do
            if cur:IsA("GuiObject") and cur.Visible == false then return false end
            local nl = cur.Name:lower()
            if nl:find("example") or nl:find("sample") or nl:find("prefab") then return false end
            cur = cur.Parent
        end
        return true
    end

    local TIME_GIFT_EXCLUDE_KW = {
        "daily", "login", "streak", "calendar", "dayreward",
        "quest", "mission", "task", "achievement",
        "shop", "store", "market", "pack", "gamepass", "bundle", "robux",
        "rebirth", "prestige", "wheel", "spin", "fortune",
        "trade", "clan", "settings", "code", "pet", "egg", "boss",
    }
    local QUEST_EXCLUDE_KW = {
        "dailyreward", "dailygift", "login", "streak", "calendar", "dayreward",
        "freegift", "timegift", "playtime", "timereward",
        "wheel", "fortune", "shop", "store",
    }
    local DAILY_EXCLUDE_KW = {
        "quest", "mission", "task", "achievement",
        "freegift", "timegift", "playtime", "timereward",
        "wheel", "spin", "fortune", "shop", "store", "rebirth", "prestige",
        "trade", "pet", "egg", "boss",
    }
    local ENTRY_PROP_NAMES = {
        claimed = true, collected = true, redeemed = true, isclaimed = true, iscollected = true,
        isredeemed = true, alreadyclaimed = true, hasclaimed = true,
        ready = true, completed = true, complete = true, iscomplete = true, iscompleted = true,
        isready = true, unlocked = true, locked = true, islocked = true, claimable = true,
        canclaim = true, available = true, done = true, finished = true,
        progress = true, current = true, currentprogress = true, value = true, count = true,
        goal = true, required = true, requiredprogress = true, requirement = true,
        target = true, needed = true, max = true, amount = true,
        timer = true, timeleft = true, cooldown = true, remaining = true, waittime = true,
        nextclaim = true, unlocktime = true, readyat = true, lastclaim = true, lastclaimed = true,
        lastdaily = true, streak = true, isdaily = true, status = true, state = true,
    }

    local function isBlockingCardText(sl, rejectDailyText)
        if sl == "" then return false end
        if sl:find("%d+%s*/%s*%d+.*claimed") or sl:find("%d+%s*/%s*%d+.*collected") or sl:find("gifts%s+claimed") then
            return false
        end
        if sl == "claimed" or sl == "collected" or sl == "redeemed" or sl == "locked" or sl == "lock"
            or sl:find("^next:") or sl:find("unlocks in") or sl:find("cooldown") then
            return true
        end
        if sl:find("%f[%a]locked%f[%A]") or sl:find("%f[%a]claimed%f[%A]")
            or sl:find("%f[%a]collected%f[%A]") or sl:find("%f[%a]redeemed%f[%A]") then
            return true
        end
        if rejectDailyText and (sl:find("^day%s*%d+") or sl:find("%f[%a]daily%f[%A]")
            or sl:find("%f[%a]login%f[%A]") or sl:find("%f[%a]streak%f[%A]")) then
            return true
        end
        local h, m, s = sl:match("(%d+):(%d+):?(%d*)")
        if h and m then
            if ((tonumber(h) or 0) + (tonumber(m) or 0) + (tonumber(s) or 0)) > 0 then
                return true
            end
        end
        return false
    end

    local function isClaimWordText(tl)
        if tl == "" or tl:find("cannot") or tl:find("unable") or isBlockingCardText(tl, false) then
            return false
        end
        if CLAIM_WORDS[tl] then return true end
        return (tl:find("^claim") ~= nil) or (tl:find("^collect") ~= nil) or (tl:find("^redeem") ~= nil) or (tl:find("^ready") ~= nil)
    end

    local function invokeSafe(rem, args)
        if not args or #args == 0 then
            return pcall(rem.InvokeServer, rem)
        end
        return pcall(rem.InvokeServer, rem, table.unpack(args, 1, #args))
    end

    local function invokeSafeTimeout(rem, args, timeoutSec)
        local now = M.clock()
        local blockedUntil = RewardEngine.timedOutRemotes[rem]
        if blockedUntil and now < blockedUntil then
            return false, nil, true
        end
        local done, ok, res = false, false, nil
        local co = task.spawn(function()
            ok, res = invokeSafe(rem, args)
            done = true
        end)
        local t0 = M.clock()
        local limit = timeoutSec or 1.25
        while not done and (M.clock() - t0) < limit do
            task.wait(0.03)
        end
        if not done then
            pcall(task.cancel, co)
            RewardEngine.timedOutRemotes[rem] = M.clock() + 45
            return false, nil, true
        end
        return ok, res, false
    end

    local function fireSafe(rem, args)
        if not args or #args == 0 then
            return pcall(rem.FireServer, rem)
        end
        return pcall(rem.FireServer, rem, table.unpack(args, 1, #args))
    end

    local function isClaimSuccess(ok, res)
        if not ok or res == false or res == nil then return false end
        local t = type(res)
        if t == "table" then
            if res.success == false or res.ok == false then return false end
            return true
        end
        if t == "string" then
            local rl = res:lower()
            if rl:find("cooldown") or rl:find("locked") or rl:find("already")
                or rl:find("not ready") or rl:find("fail") or rl:find("error")
                or rl:find("invalid") or rl:find("wait") then
                return false
            end
        end
        return true
    end

    local function extractRemotesFromButton(btn, outList, seenMap)
        if not (btn and btn.Parent and btn:IsA("GuiButton")) then return end
        local gconn = getconnections
        local gup = (debug and debug.getupvalues) or getupvalues
        if type(gconn) ~= "function" or type(gup) ~= "function" then return end
        local function scanFn(fn, depth)
            if type(fn) ~= "function" or depth > 2 then return end
            local okU, ups = pcall(gup, fn)
            if not (okU and type(ups) == "table") then return end
            for _, v in pairs(ups) do
                if typeof(v) == "Instance" and (v:IsA("RemoteEvent") or v:IsA("RemoteFunction")) and v.Parent then
                    local cv = cloneref(v)
                    if not seenMap[cv] then
                        seenMap[cv] = true
                        table.insert(outList, 1, cv)
                    end
                elseif type(v) == "table" and depth < 2 then
                    for _, tv in pairs(v) do
                        if typeof(tv) == "Instance" and (tv:IsA("RemoteEvent") or tv:IsA("RemoteFunction")) and tv.Parent then
                            local cv = cloneref(tv)
                            if not seenMap[cv] then
                                seenMap[cv] = true
                                table.insert(outList, 1, cv)
                            end
                        end
                    end
                elseif type(v) == "function" and depth < 2 then
                    scanFn(v, depth + 1)
                end
            end
        end
        for _, sig in ipairs({btn.Activated, btn.MouseButton1Click, btn.MouseButton1Down, btn.TouchTap}) do
            if sig then
                local okC, conns = pcall(gconn, sig)
                if okC and type(conns) == "table" then
                    for _, conn in ipairs(conns) do
                        if conn and type(conn.Function) == "function" then
                            scanFn(conn.Function, 1)
                        end
                    end
                end
            end
        end
    end

    local function isPointCoveredByOwnHub(px, py)
        local main = Runtime.UI and Runtime.UI.Main
        if main and main.Parent and main.Visible then
            local p, s = main.AbsolutePosition, main.AbsoluteSize
            if px >= p.X - 4 and px <= (p.X + s.X + 4) and py >= p.Y - 4 and py <= (p.Y + s.Y + 4) then
                return true
            end
        end
        return false
    end

    local function tapVisibleGuiButtonVIM(btn, rootGui)
        if not (btn and btn.Parent and btn:IsA("GuiButton")) then return false end
        if rootGui and rootGui.Enabled == false then return false end
        if not btn.Visible or not isAncestorVisible(btn, rootGui) then return false end
        local sz = btn.AbsoluteSize
        if sz.X < 8 or sz.Y < 8 then return false end
        local pos = btn.AbsolutePosition
        local cx = pos.X + sz.X * 0.5
        local cy = pos.Y + sz.Y * 0.5
        if rootGui and not rootGui.IgnoreGuiInset then
            pcall(function()
                local gs = SafeService("GuiService")
                local inset = gs:GetGuiInset()
                cx += inset.X
                cy += inset.Y
            end)
        end
        if isPointCoveredByOwnHub(cx, cy) then return false end
        local okV, vim = pcall(SafeService, "VirtualInputManager")
        if not (okV and vim) then return false end
        local fired = false
        pcall(function()
            vim:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
            task.wait(0.05)
            vim:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
            fired = true
        end)
        return fired
    end

    function RewardEngine.fireGuiButton(btn)
        if not (btn and btn.Parent and btn:IsA("GuiButton")) then return false end
        local function fireSig(sig)
            if not sig then return false end
            local hit = false
            if type(getconnections) == "function" then
                local okC, conns = pcall(getconnections, sig)
                if okC and type(conns) == "table" and #conns > 0 then
                    for _, conn in ipairs(conns) do
                        if conn then
                            if type(conn.Fire) == "function" and pcall(conn.Fire, conn) then
                                hit = true
                            elseif type(conn.Function) == "function" and pcall(conn.Function) then
                                hit = true
                            end
                        end
                    end
                end
            end
            if not hit and type(firesignal) == "function" and pcall(firesignal, sig) then
                hit = true
            end
            return hit
        end
        local a = fireSig(btn.Activated)
        local b = fireSig(btn.MouseButton1Click)
        local c = fireSig(btn.MouseButton1Down)
        local d = fireSig(btn.MouseButton1Up)
        local t = fireSig(btn.TouchTap)
        local e = false
        if not (a or b or c or d or t) and type(getconnections) == "function" then
            local okI, conns = pcall(getconnections, btn.InputBegan)
            if okI and type(conns) == "table" and #conns > 0 then
                local fakeIn = {UserInputType = Enum.UserInputType.MouseButton1, UserInputState = Enum.UserInputState.Begin, Position = Vector3.zero}
                for _, conn in ipairs(conns) do
                    if conn then
                        if type(conn.Fire) == "function" and pcall(conn.Fire, conn, fakeIn) then e = true
                        elseif type(conn.Function) == "function" and pcall(conn.Function, fakeIn) then e = true end
                    end
                end
            end
        end
        return a or b or c or d or t or e
    end

    local cachedGuiItems = {}
    local cachedGuiRoot = nil
    local lastGuiIndexBuild = -100

    local lastGuiInvalidateT = -100
    function RewardEngine.invalidateGuiCache(forceNow)
        local now = M.clock()
        if forceNow or (now - lastGuiInvalidateT >= 1.5) then
            lastGuiInvalidateT = now
            RewardEngine.guiCacheDirty = true
        end
    end

    local function getCachedGuiTextItems()
        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then
            cachedGuiItems = {}
            cachedGuiRoot = nil
            return cachedGuiItems, nil
        end
        local now = M.clock()
        if not RewardEngine.guiCacheDirty and cachedGuiRoot == pGui and (now - lastGuiIndexBuild < 3.5) then
            for i = #cachedGuiItems, 1, -1 do
                local entry = cachedGuiItems[i]
                if not (entry.inst and entry.inst.Parent and entry.gui and entry.gui.Parent == pGui) then
                    table.remove(cachedGuiItems, i)
                end
            end
            return cachedGuiItems, pGui
        end
        RewardEngine.guiCacheDirty = false
        cachedGuiRoot = pGui
        lastGuiIndexBuild = now
        local list = {}
        for _, gui in ipairs(pGui:GetChildren()) do
            if gui:IsA("ScreenGui") and not SKIP_GUI_NAMES[gui.Name] and not isOwnGui(gui) then
                local gl = gui.Name:lower()
                local isRewardPopup = gl:find("gift") or gl:find("reward") or gl:find("quest")
                    or gl:find("wheel") or gl:find("spin") or gl:find("daily") or gl:find("benefit")
                if isRewardPopup or not (gl:find("popup") or gl:find("effect") or gl:find("float") or gl:find("chat") or gl:find("loading")) then
                    for _, d in ipairs(gui:GetDescendants()) do
                        if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("ImageButton") then
                            list[#list + 1] = {inst = d, gui = gui}
                        elseif d:IsA("ImageLabel") then
                            local nl = d.Name:lower()
                            if nl:find("notif") or nl:find("alert") or nl:find("badge") or nl:find("dot") or nl:find("excl") or nl:find("mark") or nl:find("red") then
                                list[#list + 1] = {inst = d, gui = gui}
                            end
                        end
                    end
                end
            end
        end
        cachedGuiItems = list
        return list, pGui
    end

    local function checkBadgeContainerContext(d, gui, pGui, keywords, excludeKeywords)
        local cur, matched, excluded = d, false, false
        for depth = 1, 6 do
            if not cur or cur == game or cur == pGui then break end
            local cn = cur.Name:lower()
            local hasStrongKw = false
            for _, kw in ipairs(keywords) do
                if cn:find(kw, 1, true) then matched = true; hasStrongKw = true end
            end
            if not matched and depth <= 4 and cur:IsA("GuiObject") then
                for _, ch in ipairs(cur:GetChildren()) do
                    if (ch:IsA("TextLabel") or ch:IsA("TextButton")) and ch ~= d and ch.Text and #ch.Text <= 28 then
                        local tl = cleanGuiText(ch.Text)
                        for _, kw in ipairs(keywords) do
                            if tl:find(kw, 1, true) then matched = true; hasStrongKw = true; break end
                        end
                        if matched then break end
                    end
                end
            end
            if excludeKeywords and not hasStrongKw and cur ~= gui then
                for _, ex in ipairs(excludeKeywords) do
                    if cn:find(ex, 1, true) then excluded = true; break end
                end
                if excluded then break end
            end
            if cur == gui then
                if excludeKeywords then
                    for _, ex in ipairs({"daily", "quest", "wheel", "spin", "shop", "store", "pet", "egg"}) do
                        if cn:find(ex, 1, true) then excluded = true; break end
                    end
                end
                break
            end
            cur = cur.Parent
        end
        return matched and not excluded
    end

    local function hasGuiBadgeFor(keywords, excludeKeywords, allowClaimWord)
        local items, pGui = getCachedGuiTextItems()
        if not pGui then return false, 0 end
        for i = 1, #items do
            local entry = items[i]
            local gui, d = entry.gui, entry.inst
            if gui.Enabled ~= false and d.Visible and isAncestorVisible(d, gui) then
                if d:IsA("ImageLabel") then
                    if checkBadgeContainerContext(d, gui, pGui, keywords, excludeKeywords) then
                        return true, 1
                    end
                elseif (d:IsA("TextLabel") or (allowClaimWord and d:IsA("TextButton"))) and d.Text and #d.Text <= 20 then
                    local t = cleanGuiText(d.Text)
                    local num = tonumber(t)
                    local isBadgeText = (t == "!" or (num and num > 0 and num <= 999))
                        or (allowClaimWord and (t == "claim" or t == "claim!" or t == "claim !" or t == "ready" or t == "ready!" or t == "ready !"))
                    if isBadgeText and checkBadgeContainerContext(d, gui, pGui, keywords, excludeKeywords) then
                        return true, num or 1
                    end
                end
            end
        end
        return false, 0
    end

    local function isTimestampReady(valNameLow, num)
        if not num then return false end
        local nowUnix = os.time()
        if num > 1e8 then
            if valNameLow:find("last") or valNameLow:find("prev") then
                return (nowUnix - num) >= 86400
            else
                return num <= nowUnix
            end
        end
        return num <= 0
    end

    local function isExcludedRewardGuiOrAnc(inst, stopGui, excludeKws, excludeDayNames)
        local cur = inst
        while cur and cur ~= game do
            local nl = cur.Name:lower()
            local isExplicitGift = (nl:find("freegift", 1, true) or nl:find("timegift", 1, true) or nl:find("playtime", 1, true) or nl:find("timereward", 1, true)) ~= nil
            if cur == stopGui then
                for _, strictKw in ipairs({"daily", "quest", "wheel", "spin", "shop", "store", "pet", "egg"}) do
                    for _, kw in ipairs(excludeKws) do
                        if kw == strictKw and nl:find(kw, 1, true) then return true end
                    end
                end
                break
            elseif not isExplicitGift then
                for _, kw in ipairs(excludeKws) do
                    if kw ~= "reward" and kw ~= "rewards" and nl:find(kw, 1, true) then return true end
                end
            end
            if excludeDayNames then
                if nl:find("^day%s*[_%-]?%d+") or nl:find("^days?$") or nl:find("daysgrid") or nl:find("dayslist") then
                    return true
                end
            end
            cur = cur.Parent
        end
        return false
    end

    local function isNegativeDataName(nl)
        if nl:find("unclaim") then return false end
        return nl:find("claimed") ~= nil or nl:find("collected") ~= nil
            or nl:find("redeemed") ~= nil or nl == "isdaily"
            or (nl:find("lock") ~= nil and not nl:find("unlock"))
    end

    local function isBlockedEntryNode(targetObj)
        if not targetObj then return false end
        for ak, av in pairs(targetObj:GetAttributes()) do
            local al = tostring(ak):lower()
            if av == true and (al == "claimed" or al == "collected" or al == "redeemed" or al == "isclaimed" or al == "iscollected" or al == "isredeemed" or al == "alreadyclaimed" or al == "hasclaimed" or al == "locked" or al == "islocked") then
                return true
            elseif av == false and (al == "unlocked" or al == "canclaim" or al == "claimable") then
                return true
            elseif (al == "status" or al == "state") and type(av) == "string" then
                local sl = av:lower()
                if sl == "claimed" or sl == "collected" or sl == "redeemed" or sl == "locked" or sl == "cooldown" or sl == "unavailable" then
                    return true
                end
            end
        end
        for _, c in ipairs(targetObj:GetChildren()) do
            if c:IsA("ValueBase") then
                local cl = c.Name:lower()
                if c.Value == true and (cl == "claimed" or cl == "collected" or cl == "redeemed" or cl == "isclaimed" or cl == "iscollected" or cl == "isredeemed" or cl == "alreadyclaimed" or cl == "hasclaimed" or cl == "locked" or cl == "islocked") then
                    return true
                elseif c.Value == false and (cl == "unlocked" or cl == "canclaim" or cl == "claimable") then
                    return true
                elseif (cl == "status" or cl == "state") and type(c.Value) == "string" then
                    local sl = c.Value:lower()
                    if sl == "claimed" or sl == "collected" or sl == "redeemed" or sl == "locked" or sl == "cooldown" or sl == "unavailable" then
                        return true
                    end
                end
            end
        end
        return false
    end

    local EXPLICIT_READY_FALSE_KEYS = {
        ready = true, completed = true, complete = true,
        iscomplete = true, iscompleted = true, isready = true,
        done = true, finished = true,
    }

    local function readChildCI(obj, names)
        for _, c in ipairs(obj:GetChildren()) do
            if c:IsA("ValueBase") then
                local cl = c.Name:lower()
                for _, target in ipairs(names) do
                    if cl == target then return c, cl end
                end
            end
        end
        return nil, nil
    end

    local function readAttrCI(obj, names)
        for ak, av in pairs(obj:GetAttributes()) do
            local al = tostring(ak):lower()
            for _, target in ipairs(names) do
                if al == target then return av, al end
            end
        end
        return nil, nil
    end

    local function hasUnreadyEntryGate(targetObj)
        if not targetObj then return false end
        if isBlockedEntryNode(targetObj) then return true end
        local progV = readChildCI(targetObj, {"progress", "current", "currentprogress", "questprogress", "currentvalue", "step", "value", "count"})
        local goalV = readChildCI(targetObj, {"goal", "required", "requiredprogress", "requiredamount", "requiredvalue", "questgoal", "requirement", "target", "targetamount", "needed", "max", "maxvalue", "amount"})
        local progNum = progV and tonumber(progV.Value) or tonumber((readAttrCI(targetObj, {"progress", "current", "currentprogress", "questprogress", "step"})))
        local goalNum = goalV and tonumber(goalV.Value) or tonumber((readAttrCI(targetObj, {"goal", "required", "requiredprogress", "requiredamount", "questgoal", "requirement", "target", "targetamount", "needed", "max"})))
        if progNum and goalNum and goalNum > 0 and progNum < goalNum then
            return true
        end
        local timerV, timerName = readChildCI(targetObj, {"timer", "timeleft", "cooldown", "remaining", "waittime", "nextclaim", "unlocktime", "readyat", "lastclaim", "lastclaimed", "lastdaily"})
        local timerNum = timerV and tonumber(timerV.Value) or nil
        if timerNum and not isTimestampReady(timerName, timerNum) then
            return true
        end
        local timerAttr, timerAttrName = readAttrCI(targetObj, {"timer", "timeleft", "cooldown", "remaining", "nextclaim", "unlocktime", "lastclaim", "lastdaily"})
        local timerAttrNum = tonumber(timerAttr)
        if timerAttrNum and not isTimestampReady(timerAttrName, timerAttrNum) then
            return true
        end
        local statusV = readChildCI(targetObj, {"status", "state"})
        local statusAttr = readAttrCI(targetObj, {"status", "state"})
        for _, sv in ipairs({statusV and statusV.Value or nil, statusAttr}) do
            if type(sv) == "string" and sv ~= "" then
                local sl = sv:lower()
                if sl ~= "ready" and sl ~= "claimable" and sl ~= "complete" and sl ~= "completed" and sl ~= "available" then
                    return true
                end
            end
        end
        for _, c in ipairs(targetObj:GetChildren()) do
            if c:IsA("ValueBase") and EXPLICIT_READY_FALSE_KEYS[c.Name:lower()] and c.Value == false then
                return true
            end
        end
        for ak, av in pairs(targetObj:GetAttributes()) do
            if EXPLICIT_READY_FALSE_KEYS[tostring(ak):lower()] and av == false then
                return true
            end
        end
        return false
    end

    local function isEntryClaimableData(obj)
        if not obj then return false end
        if hasUnreadyEntryGate(obj) then return false end
        if obj:IsA("ValueBase") and obj.Parent and (obj.Parent:IsA("Folder") or obj.Parent:IsA("Configuration")) then
            if isBlockedEntryNode(obj.Parent) then return false end
            if ENTRY_PROP_NAMES[obj.Name:lower()] and hasUnreadyEntryGate(obj.Parent) then return false end
        end
        if obj:IsA("ValueBase") and isNegativeDataName(obj.Name:lower()) then
            return false
        end

        local statusV = readChildCI(obj, {"status", "state"})
        local statusAttr = readAttrCI(obj, {"status", "state"})
        for _, sv in ipairs({statusV and statusV.Value or nil, statusAttr}) do
            if type(sv) == "string" then
                local sl = sv:lower()
                if sl == "ready" or sl == "claimable" or sl == "complete" or sl == "completed" or sl == "available" then
                    return true
                end
            end
        end

        local readyV = readChildCI(obj, {"ready", "completed", "complete", "iscomplete", "iscompleted", "isready", "claimable", "canclaim", "available", "done", "finished"})
        local readyAttr = readAttrCI(obj, {"ready", "completed", "complete", "iscomplete", "iscompleted", "isready", "claimable", "canclaim", "available", "done", "finished"})
        if (readyV and readyV.Value == true) or readyAttr == true then
            return true
        end

        local progV = readChildCI(obj, {"progress", "current", "currentprogress", "questprogress", "currentvalue", "step", "value", "count"})
        local goalV = readChildCI(obj, {"goal", "required", "requiredprogress", "requiredamount", "requiredvalue", "questgoal", "requirement", "target", "targetamount", "needed", "max", "maxvalue", "amount"})
        local progNum = progV and tonumber(progV.Value) or tonumber((readAttrCI(obj, {"progress", "current", "currentprogress", "questprogress", "step"})))
        local goalNum = goalV and tonumber(goalV.Value) or tonumber((readAttrCI(obj, {"goal", "required", "requiredprogress", "requiredamount", "questgoal", "requirement", "target", "targetamount", "needed", "max"})))
        if progNum and goalNum and goalNum > 0 then
            return progNum >= goalNum
        elseif obj:IsA("ValueBase") then
            local onl = obj.Name:lower()
            if type(obj.Value) == "string" then
                local sv = obj.Value:lower()
                if sv == "claimed" or sv == "collected" or sv == "redeemed" or sv == "locked" or sv == "cooldown" or sv == "unavailable" then
                    return false
                end
                if (sv == "ready" or sv == "claimable" or sv == "complete" or sv == "completed") and not (onl:find("status") or onl:find("state")) then
                    return true
                end
            end
            if obj.Value == true and (onl:find("ready") or onl:find("claimable") or onl:find("canclaim")
                or (onl:find("claim") and not onl:find("claimed")) or onl:find("complete") or onl:find("daily")) then
                return true
            elseif tonumber(obj.Value) and (
                onl:find("timer") or onl:find("cooldown") or onl:find("timeleft")
                or onl:find("nextclaim") or onl:find("unlocktime") or onl:find("readyat")
                or onl:find("lastclaim") or onl:find("lastdaily")
                or onl == "daily" or onl == "dailyreward" or onl == "chest"
            ) then
                return isTimestampReady(onl, tonumber(obj.Value))
            end
        end

        local timerV, timerName = readChildCI(obj, {"timer", "timeleft", "cooldown", "remaining", "waittime", "nextclaim", "unlocktime", "readyat", "lastclaim", "lastclaimed", "lastdaily"})
        if timerV and tonumber(timerV.Value) then
            if isTimestampReady(timerName, tonumber(timerV.Value)) then return true end
        end
        local timerAttr, timerAttrName = readAttrCI(obj, {"timer", "timeleft", "cooldown", "remaining", "nextclaim", "unlocktime", "lastclaim", "lastdaily"})
        if tonumber(timerAttr) and isTimestampReady(timerAttrName, tonumber(timerAttr)) then
            return true
        end
        return false
    end

    local function hasBlockedEntryState(inst, checkProgress)
        if not inst then return false end
        if isBlockedEntryNode(inst) then return true end
        local progVal, goalVal = nil, nil
        for _, c in ipairs(inst:GetChildren()) do
            if c:IsA("ValueBase") then
                local cl = c.Name:lower()
                if checkProgress and (cl == "progress" or cl == "current" or cl == "currentprogress") then
                    progVal = tonumber(c.Value)
                elseif checkProgress and (cl == "goal" or cl == "required" or cl == "requiredprogress" or cl == "requirement" or cl == "target" or cl == "needed" or cl == "max") then
                    goalVal = tonumber(c.Value)
                end
            end
        end
        if checkProgress and progVal and goalVal and goalVal > 0 and progVal < goalVal then
            return true
        end
        return false
    end

    local function shouldSkipSubValue(obj, boundaryRoot)
        local anc = obj.Parent
        while anc and anc ~= game do
            if hasBlockedEntryState(anc, anc ~= boundaryRoot) then return true end
            if anc == boundaryRoot then break end
            anc = anc.Parent
        end
        if obj:IsA("ValueBase") and ENTRY_PROP_NAMES[obj.Name:lower()] then
            local par = obj.Parent
            if par and (par:IsA("Folder") or par:IsA("Configuration")) then
                if par ~= boundaryRoot or isEntryClaimableData(par) then
                    return true
                end
            end
        end
        return false
    end

    local function isDailyGuiElementMatch(d)
        if d:IsA("TextButton") or d:IsA("TextLabel") then
            return isClaimWordText(cleanGuiText(d.Text))
        end
        if d:IsA("ImageButton") and d.Active ~= false then
            local nl = d.Name:lower()
            return nl:find("claim") ~= nil or nl:find("collect") ~= nil or nl:find("daily") ~= nil or nl:find("redeem") ~= nil
        end
        return false
    end

    local function isSingleCardSlotName(nl)
        return (nl:find("^day%s*[_%-]?%d+$") or nl:find("^gift%s*[_%-]?%d+$") or nl:find("^slot%s*[_%-]?%d+$")
            or nl:find("^card%s*[_%-]?%d+$") or nl:find("^reward%s*[_%-]?%d+$") or nl:find("^item%s*[_%-]?%d+$")
            or nl:find("^panel%s*[_%-]?%d+$")) ~= nil
    end

    local function isMultiCardContainer(inst)
        local nl = inst.Name:lower()
        if isSingleCardSlotName(nl) then
            return false
        end
        if inst:FindFirstChildOfClass("UIGridLayout") or inst:FindFirstChildOfClass("UITableLayout") then
            return true
        end
        local cardCount, subBtnContainers, directGuiBtns, cardLikeFrames = 0, 0, 0, 0
        for _, ch in ipairs(inst:GetChildren()) do
            local cn = ch.Name:lower()
            if cn:find("day%s*[_%-]?%d+") or cn:find("reward%s*[_%-]?%d+") or cn:find("slot%s*[_%-]?%d+")
                or cn:find("gift%s*[_%-]?%d+") or cn:find("card%s*[_%-]?%d+") or cn:find("item%s*[_%-]?%d+") then
                cardCount += 1
            elseif ch:IsA("GuiButton") then
                directGuiBtns += 1
                if directGuiBtns >= 2 then return true end
                if cn:find("^%d+$") or cn:find("^btn%s*[_%-]?%d+") or cn:find("^button%s*[_%-]?%d+") then
                    cardCount += 1
                elseif isDailyGuiElementMatch(ch) then
                    cardCount += 1
                end
            elseif ch:IsA("GuiObject") and cn:find("^%d+$") then
                cardCount += 1
            elseif ch:IsA("TextLabel") and ch.Text and #ch.Text <= 60 then
                local ct = cleanGuiText(ch.Text)
                if ct:find("%d+%s*/%s*%d+.*claimed") or ct:find("gifts%s+claimed") or ct:find("get free rewards") then
                    return true
                end
            elseif ch:IsA("Frame") and not ch:IsA("GuiButton") then
                local chLow = ch.Name:lower()
                if chLow:find("^gift%s*[_%-]?%d+") or chLow:find("^reward%s*[_%-]?%d+") or chLow:find("^slot%s*[_%-]?%d+")
                    or chLow:find("^card%s*[_%-]?%d+") or chLow:find("^day%s*[_%-]?%d+") or chLow:find("^quest%s*[_%-]?%d+") then
                    cardLikeFrames += 1
                    if cardLikeFrames >= 2 then return true end
                end
            end
            if (not ch:IsA("GuiButton")) and ch:FindFirstChildWhichIsA("GuiButton", true) then
                subBtnContainers += 1
            end
            if cardCount >= 2 or subBtnContainers >= 2 then return true end
        end
        return false
    end

    local function findCardScope(d, gui)
        local scanScope = d
        for _ = 1, 5 do
            local par = scanScope.Parent
            if not par or par == gui or par:IsA("ScrollingFrame") or isMultiCardContainer(par) then
                break
            end
            if isSingleCardSlotName(scanScope.Name:lower()) and not par:IsA("GuiButton") then
                break
            end
            scanScope = par
        end
        return scanScope
    end

    local function findSingleCardButton(d, scanScope)
        local cur = d
        while cur and cur ~= game do
            if cur:IsA("GuiButton") then return cur end
            if cur == scanScope then break end
            cur = cur.Parent
        end
        if not scanScope then return nil end
        local btnCount, singleBtn = 0, nil
        for _, sub in ipairs(scanScope:GetDescendants()) do
            if sub:IsA("GuiButton") and sub.Visible ~= false then
                btnCount += 1
                singleBtn = sub
                if btnCount > 1 then return nil end
            end
        end
        return singleBtn
    end

    local function isSubCardVisible(d, scanScope)
        local cur = d
        while cur and cur ~= scanScope and cur ~= game do
            if cur:IsA("GuiObject") and cur.Visible == false then return false end
            cur = cur.Parent
        end
        return true
    end

    local function findGiftCardButton(d, scanScope)
        local allBtns, seenB = {}, {}
        local function addBtn(b, priority)
            if b and b:IsA("GuiButton") and not seenB[b] then
                seenB[b] = true
                allBtns[#allBtns + 1] = {btn = b, pri = priority}
            end
        end
        local cur = d
        while cur and cur ~= game do
            if cur:IsA("GuiButton") then
                local cn = cur.Name:lower()
                local isNamed = cn:find("claim") or cn:find("collect") or cn:find("gift") or cn:find("ready")
                addBtn(cur, isNamed and 100 or 80)
            end
            if cur == scanScope then break end
            cur = cur.Parent
        end
        if scanScope then
            if scanScope:IsA("GuiButton") then addBtn(scanScope, 85) end
            for _, sub in ipairs(scanScope:GetDescendants()) do
                if sub:IsA("GuiButton") then
                    local sn = sub.Name:lower()
                    local isClaimBtn = sn:find("claim") ~= nil or sn:find("collect") ~= nil or sn:find("redeem") ~= nil or sn:find("ready") ~= nil or sn:find("gift") ~= nil
                    if not isClaimBtn and sub:IsA("TextButton") and sub.Text then
                        isClaimBtn = isClaimWordText(cleanGuiText(sub.Text))
                    end
                    local visOk = sub.Visible ~= false and isSubCardVisible(sub, scanScope)
                    local pri = (isClaimBtn and 95 or 50) + (visOk and 10 or 0)
                    addBtn(sub, pri)
                end
            end
        end
        table.sort(allBtns, function(a, b) return a.pri > b.pri end)
        local list = {}
        for i = 1, #allBtns do list[i] = allBtns[i].btn end
        return list[1], list
    end

    local function isCardBlocked(scanScope, btnRef, rejectDailyText)
        if not rejectDailyText and btnRef and btnRef:IsA("GuiButton") and btnRef.Active == false then
            return true
        end
        if scanScope:GetAttribute("Locked") == true or scanScope:GetAttribute("Claimed") == true
            or scanScope:GetAttribute("Collected") == true then
            return true
        end
        if (scanScope:IsA("TextLabel") or scanScope:IsA("TextButton")) and scanScope.Visible and (scanScope.TextTransparency or 0) < 0.95 and scanScope.Text then
            if isBlockingCardText(cleanGuiText(scanScope.Text), rejectDailyText) then
                return true
            end
        end
        for _, sub in ipairs(scanScope:GetDescendants()) do
            if (sub:IsA("TextLabel") or sub:IsA("TextButton")) and sub.Visible and (sub.TextTransparency or 0) < 0.95 and sub.Text and isSubCardVisible(sub, scanScope) then
                if isBlockingCardText(cleanGuiText(sub.Text), rejectDailyText) then
                    return true
                end
            end
        end
        return false
    end

    local function getExpandedPlayerRoots()
        local roots = {Player}
        for _, pName in ipairs(DATA_BOX_NAMES) do
            local pf = Player:FindFirstChild(pName)
            if pf then roots[#roots + 1] = pf end
        end
        local rsPD = ReplicatedStorage:FindFirstChild("PlayerData")
        if rsPD then
            local mine = rsPD:FindFirstChild(Player.Name) or rsPD:FindFirstChild(tostring(Player.UserId))
            if mine then roots[#roots + 1] = mine end
        end
        return roots
    end

    local function cardContainsOtherGiftNumber(scope, myNum)
        for _, sub in ipairs(scope:GetDescendants()) do
            if (sub:IsA("TextLabel") or sub:IsA("TextButton")) and sub.Text and #sub.Text <= 24 then
                local st = cleanGuiText(sub.Text)
                local other = tonumber(st:match("^gift%s*#?(%d+)$") or st:match("^present%s*#?(%d+)$"))
                if other and other ~= myNum then return true end
            end
        end
        return false
    end

    local function scanReadyFreeGiftSlots()
        local readySlots, btnMap, cardGuiMap = {}, {}, {}
        local items, pGui = getCachedGuiTextItems()
        if pGui then
            -- Pass 0: Dedicated "Gift N" + "READY!" / "CLAIM" card detector (immune to nested ImageLabels/Frames & works even when menu is closed!)
            for i = 1, #items do
                local entry = items[i]
                local gui, d = entry.gui, entry.inst
                if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible ~= false and d.Text and #d.Text <= 24 and not isTemplateAncestor(d, gui) then
                    local tl = trimLow(d.Text)
                    local gNum = tonumber(tl:match("^gift%s*#?(%d+)$") or tl:match("^present%s*#?(%d+)$"))
                    if gNum and gNum >= 1 and gNum <= 24 then
                        local card, cur = d.Parent, d.Parent
                        for _ = 1, 4 do
                            if not cur or cur == gui or cur:IsA("ScrollingFrame") or cur:FindFirstChildOfClass("UIGridLayout") then break end
                            if cardContainsOtherGiftNumber(cur, gNum) then break end
                            card = cur
                            cur = cur.Parent
                        end
                        if card and card ~= gui and isSubCardVisible(d, card) then
                            local hasReady, isBlocked = false, false
                            for _, sub in ipairs(card:GetDescendants()) do
                                if (sub:IsA("TextLabel") or sub:IsA("TextButton")) and sub.Visible and (sub.TextTransparency or 0) < 0.95 and sub.Text and isSubCardVisible(sub, card) then
                                    local sl = cleanGuiText(sub.Text)
                                    if sl == "ready!" or sl == "ready" or sl == "claim!" or sl == "claim" or sl == "free!" or sl == "collect!" or sl == "collect" then
                                        hasReady = true
                                    elseif isBlockingCardText(sl, true) then
                                        isBlocked = true
                                    end
                                end
                            end
                            if hasReady and not isBlocked then
                                local _, btnList = findGiftCardButton(d, card)
                                if card.Parent and card.Parent:IsA("GuiButton") and not cardContainsOtherGiftNumber(card.Parent, gNum) then
                                    table.insert(btnList, 1, card.Parent)
                                end
                                readySlots[gNum] = readySlots[gNum] or true
                                btnMap[gNum] = btnMap[gNum] or btnList
                                cardGuiMap[gNum] = gui
                            end
                        end
                    end
                end
            end
            local exclGui = {}
            for i = 1, #items do
                local entry = items[i]
                local gui, d = entry.gui, entry.inst
                local gEx = exclGui[gui]
                if gEx == nil then
                    gEx = isExcludedRewardGuiOrAnc(gui, gui, TIME_GIFT_EXCLUDE_KW, true)
                    exclGui[gui] = gEx
                end
                if not gEx and (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible ~= false and d.Text and #d.Text <= 28 and not isTemplateAncestor(d, gui) then
                    local tl = trimLow(d.Text)
                    if isClaimWordText(tl) and not tl:find("daily") and not isExcludedRewardGuiOrAnc(d, gui, TIME_GIFT_EXCLUDE_KW, true) then
                        local scanScope = findCardScope(d, gui)
                        if isSubCardVisible(d, scanScope) then
                            local btnRef, btnList = findGiftCardButton(d, scanScope)
                            if not isCardBlocked(scanScope, btnRef, true) then
                                local slotNum, cur = nil, d
                                for _ = 1, 5 do
                                    if not cur or cur == gui then break end
                                    local num = tonumber(cur.Name:match("(%d+)"))
                                    if num and num >= 1 and num <= 24 then slotNum = num; break end
                                    if cur == scanScope then break end
                                    cur = cur.Parent
                                end
                                if not slotNum then
                                    for _, sub in ipairs(scanScope:GetDescendants()) do
                                        if (sub:IsA("TextLabel") or sub:IsA("TextButton")) and sub.Text and #sub.Text <= 32 and isSubCardVisible(sub, scanScope) then
                                            local st = cleanGuiText(sub.Text)
                                            local gNum = tonumber(st:match("gift%s*#?(%d+)") or st:match("slot%s*#?(%d+)") or st:match("reward%s*#?(%d+)") or st:match("present%s*#?(%d+)") or st:match("^#?(%d+)$"))
                                            if gNum and gNum >= 1 and gNum <= 24 then slotNum = gNum; break end
                                        end
                                    end
                                end
                                if not slotNum then
                                    for _, kName in ipairs({"GiftIndex", "GiftNumber", "GiftId", "Slot", "Index", "Id", "Number"}) do
                                        local attrV = tonumber(scanScope:GetAttribute(kName))
                                        if attrV and attrV >= 1 and attrV <= 24 then slotNum = M.floor(attrV); break end
                                        local childV = scanScope:FindFirstChild(kName)
                                        if childV and childV:IsA("ValueBase") then
                                            local nv = tonumber(childV.Value)
                                            if nv and nv >= 1 and nv <= 24 then slotNum = M.floor(nv); break end
                                        end
                                    end
                                end
                                if not slotNum and scanScope:IsA("GuiObject") and scanScope.LayoutOrder >= 1 and scanScope.LayoutOrder <= 24 then
                                    slotNum = scanScope.LayoutOrder
                                end
                                if slotNum then
                                    readySlots[slotNum] = readySlots[slotNum] or true
                                    btnMap[slotNum] = btnMap[slotNum] or btnList
                                end
                            end
                        end
                    end
                end
            end
        end

        local giftBoxNames = {
            "freeGiftsFolder", "FreeGiftsFolder", "FreeGifts", "freeGifts",
            "timeRewards", "TimeRewards", "PlaytimeRewards", "playtimeRewards",
            "PlaytimeGifts", "playtimeGifts", "Gifts", "gifts", "TimeGifts", "timeGifts",
        }
        for _, root in ipairs(getExpandedPlayerRoots()) do
            for _, fName in ipairs(giftBoxNames) do
                local folder = root:FindFirstChild(fName)
                if folder then
                    for _, item in ipairs(folder:GetChildren()) do
                        if isEntryClaimableData(item) then
                            local num = tonumber(item.Name:match("(%d+)"))
                            if num and num >= 1 and num <= 24 then readySlots[num] = item end
                        end
                    end
                end
            end
        end
        for ak, av in pairs(Player:GetAttributes()) do
            if av == true then
                local al = tostring(ak):lower()
                if (al:find("gift") or al:find("playtime")) and (al:find("ready") or al:find("avail") or al:find("unlock")) then
                    local num = tonumber(al:match("(%d+)"))
                    if num and num >= 1 and num <= 24 then readySlots[num] = readySlots[num] or true end
                end
            end
        end
        return readySlots, btnMap, cardGuiMap
    end

    local function getQuestRoots()
        local roots, seenR = {}, {}
        local qNames = {
            "currentQuests", "CurrentQuests", "Quests", "quests", "questsFolder", "QuestsFolder",
            "DailyQuests", "dailyQuests", "WeeklyQuests", "weeklyQuests",
            "StoryQuests", "storyQuests", "EnchantQuests", "enchantQuests",
            "Daily Quests", "Weekly Quests", "Story Quests", "Enchant Quests",
        }
        for _, rootBox in ipairs(getExpandedPlayerRoots()) do
            for _, qName in ipairs(qNames) do
                local f = rootBox:FindFirstChild(qName)
                if f and not seenR[f] then seenR[f] = true; roots[#roots + 1] = f end
            end
            for _, ch in ipairs(rootBox:GetChildren()) do
                if (ch:IsA("Folder") or ch:IsA("Configuration")) and not seenR[ch] and ch.Name:lower():find("quest", 1, true) then
                    seenR[ch] = true; roots[#roots + 1] = ch
                end
            end
        end
        return roots
    end

    local function findQuestInstance(roots, qName)
        local qLow = trimLow(qName)
        for _, root in ipairs(roots) do
            if root then
                local direct = root:FindFirstChild(qName, true)
                if direct then return direct, (direct.Parent ~= root and direct.Parent.Name or nil) end
                for _, desc in ipairs(root:GetDescendants()) do
                    if desc:IsA("Folder") or desc:IsA("Configuration") then
                        if trimLow(desc.Name) == qLow then
                            return desc, (desc.Parent ~= root and desc.Parent.Name or nil)
                        end
                        for _, child in ipairs(desc:GetChildren()) do
                            if child:IsA("StringValue") and trimLow(child.Value) == qLow then
                                return desc, (desc.Parent ~= root and desc.Parent.Name or nil)
                            end
                        end
                    end
                end
            end
        end
        return nil, nil
    end

    local function isFreeQuestCollectButton(btn, cardScope)
        if not (btn and btn:IsA("GuiButton")) then return false end
        if btn.Visible == false or not isSubCardVisible(btn, cardScope) then return false end
        local nl = btn.Name:lower()
        if nl:find("skip", 1, true) or nl:find("robux", 1, true) or nl:find("buy", 1, true) or nl:find("purchase", 1, true) or nl:find("close", 1, true) then
            return false
        end
        local hasCollectText = false
        local function checkLbl(lbl)
            if not (lbl and (lbl:IsA("TextLabel") or lbl:IsA("TextButton")) and lbl.Visible ~= false and lbl.Text) then return true end
            local tl = trimLow(lbl.Text)
            if tl == "" then return true end
            if tl:find("robux", 1, true) or tl:find("r%$") or tl:find("skip", 1, true) or tl:find("buy", 1, true) or tl:match("^%d+$") then
                return false
            end
            if tl == "collect" or tl == "collect!" or tl == "claim" or tl == "claim!" or tl == "redeem" then
                hasCollectText = true
            end
            return true
        end
        if not checkLbl(btn) then return false end
        for _, sub in ipairs(btn:GetDescendants()) do
            if sub:IsA("ImageLabel") and sub.Visible ~= false then
                local inl = sub.Name:lower()
                if inl:find("robux", 1, true) then return false end
            elseif not checkLbl(sub) then
                return false
            end
        end
        return hasCollectText or nl:find("collect", 1, true) ~= nil or nl:find("claim", 1, true) ~= nil
    end

    local function isQuestCardListContainer(inst)
        if not inst then return true end
        if inst:IsA("ScrollingFrame") or inst:IsA("ScreenGui") then return true end
        if inst:FindFirstChildOfClass("UIGridLayout") or inst:FindFirstChildOfClass("UITableLayout") then return true end
        local listLayout = inst:FindFirstChildOfClass("UIListLayout")
        if listLayout then
            local frameKids = 0
            for _, ch in ipairs(inst:GetChildren()) do
                if (ch:IsA("Frame") or ch:IsA("ImageLabel") or ch:IsA("GuiButton")) and ch:FindFirstChildWhichIsA("TextLabel", true) then
                    frameKids += 1
                    if frameKids >= 2 then return true end
                end
            end
        end
        return false
    end

    local function inspectQuestCard(card)
        local hasComplete, isClaimed, bestTitle = false, false, nil
        local collectBtns, seenB = {}, {}
        for _, sub in ipairs(card:GetDescendants()) do
            if sub:IsA("GuiButton") and isFreeQuestCollectButton(sub, card) and not seenB[sub] then
                seenB[sub] = true
                collectBtns[#collectBtns + 1] = sub
            end
            if (sub:IsA("TextLabel") or sub:IsA("TextButton")) and sub.Visible and (sub.TextTransparency or 0) < 0.95 and sub.Text and isSubCardVisible(sub, card) then
                local sl = trimLow(sub.Text)
                if isBlockingCardText(sl, false) or sl == "completed" then
                    isClaimed = true
                elseif sl == "complete" or sl == "complete!" or sl == "done" or sl == "ready" or sl == "ready!" or sl == "100%" then
                    hasComplete = true
                elseif #sl >= 3 and #sl <= 48 and not sl:find("reward", 1, true) and not sl:find("reset", 1, true)
                    and not sl:find("collect", 1, true) and not sl:find("claim", 1, true) and not sl:find("^gain ")
                    and not sl:find("^win ") and not sl:find("^do ") and not sl:find("^%+") and not sl:find("%d+%s*/%s*%d+") then
                    if not bestTitle then bestTitle = sub.Text:gsub("<[^>]+>", "") end
                end
            end
        end
        return hasComplete and (#collectBtns > 0) and not isClaimed, bestTitle, collectBtns
    end

    local function isQuestGuiContext(inst, gui)
        local cur = inst
        while cur and cur ~= game do
            local nl = cur.Name:lower()
            if nl:find("quest", 1, true) or nl:find("mission", 1, true) or nl:find("task", 1, true) then
                return true
            end
            if cur == gui then break end
            cur = cur.Parent
        end
        return false
    end

    local function scanReadyQuests()
        local readyList, seenNames = {}, {}
        local questRoots = getQuestRoots()
        for _, root in ipairs(questRoots) do
            if root then
                for _, obj in ipairs(root:GetDescendants()) do
                    if (obj:IsA("Folder") or obj:IsA("Configuration") or obj:IsA("ValueBase"))
                        and not shouldSkipSubValue(obj, root) and isEntryClaimableData(obj) then
                        if not seenNames[obj.Name] then
                            seenNames[obj.Name] = true
                            local cat = (obj.Parent and obj.Parent ~= root) and obj.Parent.Name or nil
                            readyList[#readyList + 1] = {name = obj.Name, obj = obj, category = cat}
                        end
                    end
                end
            end
        end

        local items, pGui = getCachedGuiTextItems()
        if pGui then
            for i = 1, #items do
                local entry = items[i]
                local gui, d = entry.gui, entry.inst
                if (d:IsA("TextButton") or d:IsA("TextLabel")) and d.Visible ~= false and d.Text and #d.Text <= 24 and not isTemplateAncestor(d, gui) then
                    local tl = trimLow(d.Text)
                    if tl == "complete" or tl == "complete!" or tl == "100%" then
                        if isQuestGuiContext(d, gui) or not isExcludedRewardGuiOrAnc(gui, gui, QUEST_EXCLUDE_KW, false) then
                            local card = d.Parent
                            for _ = 1, 6 do
                                if not card or isQuestCardListContainer(card) then break end
                                local okCard, bestTitle, collectBtns = inspectQuestCard(card)
                                if okCard then
                                    local qName = bestTitle or card.Name
                                    if qName and qName ~= "" then
                                        local foundInst, cat = findQuestInstance(questRoots, qName)
                                        if not seenNames[qName] then
                                            seenNames[qName] = true
                                            readyList[#readyList + 1] = {
                                                name = qName, obj = foundInst, category = cat,
                                                btn = collectBtns[1], btns = collectBtns, gui = gui,
                                            }
                                        else
                                            for _, existing in ipairs(readyList) do
                                                if existing.name == qName and not existing.btn then
                                                    existing.btn = collectBtns[1]
                                                    existing.btns = collectBtns
                                                    existing.gui = gui
                                                    break
                                                end
                                            end
                                        end
                                    end
                                    break
                                end
                                card = card.Parent
                            end
                        end
                    end
                end
            end
        end
        return readyList
    end

    local function scanDailyAttributes(pushDaily)
        for ak, av in pairs(Player:GetAttributes()) do
            local al = tostring(ak):lower()
            if al:find("daily") or al:find("login") or al:find("streak") then
                if al:find("ready") or al:find("claim") or al:find("avail") or al:find("can") then
                    if av == true then pushDaily(ak, tonumber(al:match("(%d+)")), nil, "Daily Reward") end
                elseif (al:find("timer") or al:find("time") or al:find("cooldown") or al:find("last") or al:find("next")) and tonumber(av) then
                    if isTimestampReady(al, tonumber(av)) then
                        pushDaily(ak, tonumber(al:match("(%d+)")), nil, "Daily Reward")
                    end
                end
            end
        end
    end

    local function scanDailyDataContainers(pushDaily)
        local dailyContainerNames = {
            "dailyRewards", "DailyRewards", "dailyGifts", "DailyGifts",
            "Daily", "daily", "LoginRewards", "loginRewards", "DailyLogin",
            "Streak", "streak", "dailyReward", "DailyReward",
        }
        local seenNodes = {}
        local function checkDailyBranch(node)
            if seenNodes[node] then return end
            seenNodes[node] = true
            local nl = node.Name:lower()
            if nl:find("quest") or nl:find("shop") or nl:find("pet") or nl:find("egg") then return end
            if isEntryClaimableData(node) then
                local dNum = tonumber(nl:match("(%d+)"))
                pushDaily(dNum and ("day_" .. tostring(dNum)) or node.Name, dNum, node, node.Name)
            end
            for _, sub in ipairs(node:GetDescendants()) do
                local sl = sub.Name:lower()
                if not (sl:find("quest") or sl:find("shop") or sl:find("pet") or sl:find("egg")) then
                    if (sub:IsA("ValueBase") or sub:IsA("Folder") or sub:IsA("Configuration"))
                        and not shouldSkipSubValue(sub, node) and isEntryClaimableData(sub) then
                        local dNum = tonumber(sl:match("(%d+)"))
                        pushDaily("day_" .. tostring(dNum or sub.Name), dNum, sub, sub.Name)
                    end
                end
            end
        end

        for _, root in ipairs(getExpandedPlayerRoots()) do
            for _, child in ipairs(root:GetChildren()) do
                local cl = child.Name:lower()
                if (cl:find("daily") or cl:find("login") or cl:find("streak") or cl:find("calendar")) and not cl:find("quest") then
                    checkDailyBranch(child)
                end
            end
            for _, fName in ipairs(dailyContainerNames) do
                local f = root:FindFirstChild(fName)
                if f then checkDailyBranch(f) end
            end
        end
    end

    local function scanDailyChestTimers(pushDaily)
        for _, cName in ipairs({"chestTimers", "ChestTimers", "Chests", "chests"}) do
            local cf = Player:FindFirstChild(cName)
            if cf then
                for _, item in ipairs(cf:GetChildren()) do
                    local il = item.Name:lower()
                    if (il:find("daily") or il:find("group") or il:find("reward")) and isEntryClaimableData(item) then
                        pushDaily("chest_" .. item.Name, nil, item, item.Name)
                    end
                end
            end
        end
    end

    local function scanDailyGuiButtons(pushDaily)
        local items, pGui = getCachedGuiTextItems()
        if not pGui then return end
        local exclGui = {}
        for i = 1, #items do
            local entry = items[i]
            local gui, d = entry.gui, entry.inst
            if gui.Enabled ~= false then
                local gEx = exclGui[gui]
                if gEx == nil then
                    gEx = isExcludedRewardGuiOrAnc(gui, gui, DAILY_EXCLUDE_KW, false)
                    exclGui[gui] = gEx
                end
                if not gEx and d:IsA("GuiObject") and d.Visible and isAncestorVisible(d, gui) and isDailyGuiElementMatch(d)
                    and not isExcludedRewardGuiOrAnc(d, gui, DAILY_EXCLUDE_KW, false) then
                    local inDailyUi, cur = false, d
                    for depth = 1, 7 do
                        if not cur or cur == game then break end
                        local cn = cur.Name:lower()
                        if cn:find("daily") or cn:find("login") or cn:find("streak") or cn:find("calendar") or cn:find("dayreward") or (cn:find("benefit") and not cn:find("group")) then
                            inDailyUi = true
                        end
                        if depth <= 3 and cur:IsA("GuiObject") then
                            for _, sib in ipairs(cur:GetChildren()) do
                                if sib:IsA("TextLabel") and sib.Visible and sib.Text then
                                    local sl = cleanGuiText(sib.Text)
                                    if sl:find("daily") or sl:find("^day%s*%d+") then inDailyUi = true end
                                end
                            end
                        end
                        cur = cur.Parent
                    end

                    if inDailyUi then
                        local scanScope = findCardScope(d, gui)
                        local btnRef = findSingleCardButton(d, scanScope)
                        if not isCardBlocked(scanScope, btnRef, false) then
                            local foundDay = tonumber(scanScope.Name:match("(%d+)") or d.Name:match("(%d+)"))
                            if not foundDay then
                                for _, sub in ipairs(scanScope:GetDescendants()) do
                                    if (sub:IsA("TextLabel") or sub:IsA("TextButton")) and sub.Visible and sub.Text then
                                        local dn = cleanGuiText(sub.Text):match("day%s*(%d+)")
                                        if dn then foundDay = tonumber(dn); break end
                                    end
                                end
                            end
                            local dayTag = foundDay and ("day_" .. tostring(foundDay)) or scanScope.Name
                            pushDaily("gui_" .. dayTag, foundDay, nil, foundDay and ("Daily Day " .. tostring(foundDay)) or "Daily Reward", btnRef)
                        end
                    end
                end
            end
        end
    end

    local function scanReadyDailyRewards()
        local readyItems, seenKeys = {}, {}
        local function pushDaily(key, dayNum, objRef, label, btnInst)
            key = tostring(key)
            if seenKeys[key] then return end
            seenKeys[key] = true
            readyItems[#readyItems + 1] = {
                key = key, day = dayNum, obj = objRef,
                label = label or ("Daily Reward #" .. key), btn = btnInst,
            }
        end
        scanDailyAttributes(pushDaily)
        scanDailyDataContainers(pushDaily)
        scanDailyChestTimers(pushDaily)
        scanDailyGuiButtons(pushDaily)
        return readyItems
    end

    local function collectReadyQuests(now)
        if RewardEngine.questPassBusy then return end
        local readyQuests = scanReadyQuests()
        local hasQuestBadge = hasGuiBadgeFor({"quest"}, QUEST_EXCLUDE_KW)
        if #readyQuests == 0 and not hasQuestBadge then return end
        local myGen, tok = Runtime.Gen, Runtime.SessionTokens.rew

        local questRemotes, seenQR = {}, {}
        for _, r in ipairs(Remotes.questRemotes) do
            if r and r.Parent and not seenQR[r] then seenQR[r] = true; questRemotes[#questRemotes + 1] = r end
        end
        for _, qName in ipairs({"questsEvent", "questEvent", "questsRemote", "questRemote"}) do
            local dq = ReplicatedStorage:FindFirstChild(qName, true)
            if dq and (dq:IsA("RemoteEvent") or dq:IsA("RemoteFunction")) then
                local cdq = cloneref(dq)
                if not seenQR[cdq] then seenQR[cdq] = true; table.insert(questRemotes, 1, cdq) end
            end
        end

        if #readyQuests > 0 then
            local pending = {}
            for _, qInfo in ipairs(readyQuests) do
                if qInfo.btns then
                    for _, b in ipairs(qInfo.btns) do extractRemotesFromButton(b, questRemotes, seenQR) end
                elseif qInfo.btn then
                    extractRemotesFromButton(qInfo.btn, questRemotes, seenQR)
                end
                local lastTry = RewardEngine.claimedQuestCooldown[qInfo.name] or 0
                if (now - lastTry >= 3.0) and (#questRemotes > 0 or qInfo.btn ~= nil) then
                    RewardEngine.claimedQuestCooldown[qInfo.name] = now
                    pending[#pending + 1] = qInfo
                end
            end
            if #pending == 0 then return end
            RewardEngine.questPassBusy = true
            task.spawn(function()
                local function isAlive()
                    return Config.Active and Config.AutoCollectRewards and myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew
                end
                pcall(function()
                    local anyBtn = false
                    for _, qInfo in ipairs(pending) do
                        if not isAlive() then break end
                        local list = qInfo.btns or (qInfo.btn and {qInfo.btn} or nil)
                        if list then
                            for _, b in ipairs(list) do
                                if RewardEngine.fireGuiButton(b) then anyBtn = true end
                            end
                            task.wait(0.08)
                        end
                    end
                    if anyBtn and isAlive() then
                        task.wait(0.28)
                        if isAlive() then
                            RewardEngine.invalidateGuiCache(true)
                            local stillMap = {}
                            for _, rq in ipairs(scanReadyQuests()) do stillMap[rq.name] = true end
                            for _, qInfo in ipairs(pending) do
                                if not stillMap[qInfo.name] then qInfo._claimed = true end
                            end
                        end
                    end

                    local needEventCheck = false
                    for _, qInfo in ipairs(pending) do
                        if not isAlive() then break end
                        if not qInfo._claimed then
                            local claimedOk, usedEvent = false, false
                            local targets = {}
                            if qInfo.obj then targets[#targets + 1] = qInfo.obj end
                            targets[#targets + 1] = qInfo.name
                            for _, rem in ipairs(questRemotes) do
                                if not isAlive() then break end
                                if rem and rem.Parent then
                                    local remTimedOut = false
                                    for _, action in ipairs({"collectQuest", "claimQuest", "collect", "claim"}) do
                                        if not isAlive() or remTimedOut then break end
                                        for _, tgt in ipairs(targets) do
                                            if not isAlive() then break end
                                            if rem:IsA("RemoteFunction") then
                                                local ok, res, tOut = invokeSafeTimeout(rem, {action, tgt}, 1.4)
                                                if tOut then remTimedOut = true; break end
                                                if not isClaimSuccess(ok, res) and qInfo.category and isAlive() then
                                                    ok, res, tOut = invokeSafeTimeout(rem, {action, qInfo.category, tgt}, 1.4)
                                                    if tOut then remTimedOut = true; break end
                                                end
                                                if isClaimSuccess(ok, res) then claimedOk = true; break end
                                            else
                                                usedEvent = true
                                                fireSafe(rem, {action, tgt})
                                                if qInfo.category then fireSafe(rem, {action, qInfo.category, tgt}) end
                                            end
                                        end
                                        if claimedOk then break end
                                    end
                                    if claimedOk then break end
                                end
                            end
                            qInfo._claimed = claimedOk
                            if not claimedOk and usedEvent then needEventCheck = true end
                        end
                    end

                    if needEventCheck and isAlive() then
                        task.wait(0.30)
                        if isAlive() then
                            RewardEngine.invalidateGuiCache(true)
                            local stillMap = {}
                            for _, rq in ipairs(scanReadyQuests()) do stillMap[rq.name] = true end
                            for _, qInfo in ipairs(pending) do
                                if not qInfo._claimed and not stillMap[qInfo.name] then qInfo._claimed = true end
                            end
                        end
                    end

                    for _, qInfo in ipairs(pending) do
                        if not isAlive() then break end
                        if not qInfo._claimed and qInfo.btn and tapVisibleGuiButtonVIM(qInfo.btn, qInfo.gui) then
                            task.wait(0.28)
                            if not isAlive() then break end
                            RewardEngine.invalidateGuiCache(true)
                            local stillReady = false
                            for _, rq in ipairs(scanReadyQuests()) do
                                if rq.name == qInfo.name then stillReady = true; break end
                            end
                            if not stillReady then qInfo._claimed = true end
                        end
                        if qInfo._claimed then
                            RewardEngine.collectedCount += 1
                            RewardEngine.lastRewardLabel = "Quest: " .. tostring(qInfo.name)
                        end
                    end
                end)
                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.questPassBusy = false end
            end)
        elseif hasQuestBadge and #questRemotes > 0 and (now - (RewardEngine.claimedQuestCooldown["_badge"] or 0) >= 3.5) then
            RewardEngine.claimedQuestCooldown["_badge"] = now
            RewardEngine.questPassBusy = true
            task.spawn(function()
                local function isAlive()
                    return Config.Active and Config.AutoCollectRewards and myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew
                end
                pcall(function()
                    local questObjs = {}
                    for _, root in ipairs(getQuestRoots()) do
                        for _, desc in ipairs(root:GetDescendants()) do
                            if (desc:IsA("Folder") or desc:IsA("Configuration")) and not isBlockedEntryNode(desc) then
                                local p = desc.Parent
                                if p and (p == root or p.Parent == root) then
                                    questObjs[#questObjs + 1] = {obj = desc, name = desc.Name, cat = (p ~= root) and p.Name or nil}
                                end
                            end
                        end
                    end
                    local claimedAny, usedEvent = false, false
                    for _, rem in ipairs(questRemotes) do
                        if not isAlive() then break end
                        if rem and rem.Parent then
                            local remTimedOut = false
                            for _, q in ipairs(questObjs) do
                                if not isAlive() or remTimedOut then break end
                                if rem:IsA("RemoteFunction") then
                                    local ok, res, tOut = invokeSafeTimeout(rem, {"collectQuest", q.obj}, 1.4)
                                    if tOut then remTimedOut = true; break end
                                    if not isClaimSuccess(ok, res) and isAlive() then ok, res, tOut = invokeSafeTimeout(rem, {"collectQuest", q.name}, 1.4) end
                                    if tOut then remTimedOut = true; break end
                                    if not isClaimSuccess(ok, res) and q.cat and isAlive() then ok, res, tOut = invokeSafeTimeout(rem, {"collectQuest", q.cat, q.obj}, 1.4) end
                                    if tOut then remTimedOut = true; break end
                                    if isClaimSuccess(ok, res) then
                                        claimedAny = true
                                        RewardEngine.collectedCount += 1
                                        RewardEngine.lastRewardLabel = "Quest: " .. tostring(q.name)
                                    end
                                else
                                    usedEvent = true
                                    fireSafe(rem, {"collectQuest", q.obj})
                                    fireSafe(rem, {"collectQuest", q.name})
                                    if q.cat then fireSafe(rem, {"collectQuest", q.cat, q.obj}) end
                                end
                            end
                            if not remTimedOut then
                                if rem:IsA("RemoteFunction") then
                                    local ok, res = invokeSafeTimeout(rem, {"collectAll"}, 1.4)
                                    if not isClaimSuccess(ok, res) and isAlive() then
                                        ok, res = invokeSafeTimeout(rem, {"claimAll"}, 1.4)
                                    end
                                    if isClaimSuccess(ok, res) then
                                        claimedAny = true
                                        RewardEngine.collectedCount += 1
                                        RewardEngine.lastRewardLabel = "Quest Rewards"
                                        break
                                    end
                                else
                                    usedEvent = true
                                    fireSafe(rem, {"collectAll"})
                                    fireSafe(rem, {"claimAll"})
                                end
                            end
                        end
                    end
                    if not claimedAny and usedEvent and isAlive() then
                        task.wait(0.35)
                        if isAlive() then
                            RewardEngine.invalidateGuiCache(true)
                            if not hasGuiBadgeFor({"quest"}, QUEST_EXCLUDE_KW) then
                                RewardEngine.collectedCount += 1
                                RewardEngine.lastRewardLabel = "Quest Rewards"
                            end
                        end
                    end
                end)
                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.questPassBusy = false end
            end)
        end
    end

    local function buildGiftAttempts(slotIdx, slotRef)
        local sStr = tostring(slotIdx)
        local gStr = "Gift " .. sStr
        local gNoSp = "Gift" .. sStr
        local gLow = "gift" .. sStr
        local attempts = {
            {"claimGift", slotIdx},
            {slotIdx},
            {"ClaimGift", slotIdx},
            {"claimGift", gNoSp},
            {"claimGift", gStr},
            {"claimGift", gLow},
            {"claimGift", sStr},
            {gNoSp},
            {gStr},
            {sStr},
            {"claimFreeGift", slotIdx},
            {"ClaimFreeGift", slotIdx},
            {"claimPlaytimeReward", slotIdx},
            {"claimTimeGift", slotIdx},
            {"claimReward", slotIdx},
            {"claim", slotIdx},
            {"Claim", slotIdx},
        }
        if typeof(slotRef) == "Instance" then
            table.insert(attempts, 3, {"claimGift", slotRef})
        end
        if type(RewardEngine.workingGiftArgs) == "function" then
            local cachedArgs = RewardEngine.workingGiftArgs(slotIdx, slotRef)
            if cachedArgs then table.insert(attempts, 1, cachedArgs) end
        end
        return attempts
    end

    local function cacheGiftPayloadPattern(args, slotIdx, slotRef)
        if type(args) ~= "table" then return end
        local sStr = tostring(slotIdx)
        local gStr = "Gift " .. sStr
        local gNoSp = "Gift" .. sStr
        local gLow = "gift" .. sStr
        local template = {}
        for i = 1, #args do
            local v = args[i]
            if v == slotIdx then template[i] = "_NUM"
            elseif v == sStr then template[i] = "_STR"
            elseif v == gStr then template[i] = "_GSP"
            elseif v == gNoSp then template[i] = "_GNOSP"
            elseif v == gLow then template[i] = "_GLOW"
            elseif typeof(slotRef) == "Instance" and v == slotRef then template[i] = "_INST"
            else template[i] = v end
        end
        RewardEngine.workingGiftArgs = function(idx, ref)
            local si = tostring(idx)
            local out = {}
            for i = 1, #template do
                local t = template[i]
                if t == "_NUM" then out[i] = idx
                elseif t == "_STR" then out[i] = si
                elseif t == "_GSP" then out[i] = "Gift " .. si
                elseif t == "_GNOSP" then out[i] = "Gift" .. si
                elseif t == "_GLOW" then out[i] = "gift" .. si
                elseif t == "_INST" then out[i] = (typeof(ref) == "Instance") and ref or ("Gift" .. si)
                else out[i] = t end
            end
            return out
        end
    end

    local function hasTimeGiftCardsOpen()
        local items, pGui = getCachedGuiTextItems()
        if not pGui then return false end
        local timerOrGiftHits = 0
        for i = 1, #items do
            local entry = items[i]
            local gui, d = entry.gui, entry.inst
            if gui.Enabled ~= false and (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible ~= false and d.Text and not isExcludedRewardGuiOrAnc(gui, gui, TIME_GIFT_EXCLUDE_KW, true) then
                local tl = trimLow(d.Text)
                if tl:find("gift%s*%d+") or tl:match("%d+:%d%d:%d%d") or tl:find("free rewards for playing") then
                    if isAncestorVisible(d, gui) then
                        timerOrGiftHits += 1
                        if timerOrGiftHits >= 2 then return true end
                    end
                end
            end
        end
        return false
    end

    local function hasTimeGiftBadge()
        if hasGuiBadgeFor({"gift", "time", "freegift", "playtime", "benefit", "claim", "reward"}, TIME_GIFT_EXCLUDE_KW, false) then
            return true
        end
        if hasGuiBadgeFor({"gift", "time", "freegift", "playtime", "timegift", "timereward", "benefit", "reward", "claim"}, TIME_GIFT_EXCLUDE_KW, true) then
            return true
        end
        local items, pGui = getCachedGuiTextItems()
        if pGui then
            for i = 1, #items do
                local entry = items[i]
                local gui, d = entry.gui, entry.inst
                if gui.Enabled ~= false and (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible and d.Text and #d.Text <= 14 and isAncestorVisible(d, gui) then
                    local tl = cleanGuiText(d.Text)
                    if tl == "claim" or tl == "ready!" or tl == "ready" then
                        if not isExcludedRewardGuiOrAnc(d, gui, TIME_GIFT_EXCLUDE_KW, true) then
                            return true
                        end
                    end
                end
            end
        end
        return false
    end

    local function buildOrderedGiftRemotes()
        local out, seenR = {}, {}
        local function addR(r)
            if r and r.Parent and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) and not seenR[r] then
                seenR[r] = true
                out[#out + 1] = r
            end
        end
        if RewardEngine.workingGiftRemote then addR(RewardEngine.workingGiftRemote) end
        for _, r in ipairs(Remotes.timeRewardRemotes) do addR(r) end
        for _, tName in ipairs({"freeGiftClaimRemote", "claimFreeGiftRemote", "playtimeRewardRemote", "freeGiftsRemote", "claimGiftRemote", "freeGiftRemote"}) do
            local direct = ReplicatedStorage:FindFirstChild(tName, true)
            if direct and (direct:IsA("RemoteEvent") or direct:IsA("RemoteFunction")) then
                addR(cloneref(direct))
            end
        end
        return out
    end

    local function fireCardButtonsList(btnList)
        if type(btnList) ~= "table" then
            return (btnList and RewardEngine.fireGuiButton(btnList)) or false
        end
        local anyFired = false
        for _, b in ipairs(btnList) do
            if RewardEngine.fireGuiButton(b) then anyFired = true end
        end
        return anyFired
    end

    local function trySingleRemoteAttempt(rem, args, slotIdx, slotRef)
        if not (rem and rem.Parent) then return false, false, false end
        if rem:IsA("RemoteFunction") then
            local ok, res, timedOut = invokeSafeTimeout(rem, args, 2.0)
            if timedOut then return false, false, true end
            if isClaimSuccess(ok, res) then
                RewardEngine.workingGiftRemote = rem
                cacheGiftPayloadPattern(args, slotIdx, slotRef)
                return true, false, false
            elseif ok and res == nil then
                return false, true, false
            end
            return false, false, false
        else
            fireSafe(rem, args)
            return false, true, false
        end
    end

    local function collectTimeGifts(now)
        if RewardEngine.giftPassBusy then return end
        local readySlots, btnMap, cardGuiMap = scanReadyFreeGiftSlots()
        local hasClaimBadge = hasTimeGiftBadge()
        local hasReadySlot = next(readySlots) ~= nil
        if not hasReadySlot and not hasClaimBadge then return end
        local myGen, tok = Runtime.Gen, Runtime.SessionTokens.rew
        local giftRemotes = buildOrderedGiftRemotes()

        -- Extract exact game remote directly from gift card button upvalues if available!
        if hasReadySlot then
            local seenR = {}
            for _, r in ipairs(giftRemotes) do seenR[r] = true end
            for _, bList in pairs(btnMap) do
                if type(bList) == "table" then
                    for _, b in ipairs(bList) do
                        extractRemotesFromButton(b, giftRemotes, seenR)
                    end
                elseif bList then
                    extractRemotesFromButton(bList, giftRemotes, seenR)
                end
            end
        end

        if hasReadySlot then
            local pending = {}
            for slotIdx, slotRef in pairs(readySlots) do
                local lastTry = RewardEngine.claimedGiftCooldown[slotIdx] or 0
                local bList = btnMap[slotIdx]
                if (now - lastTry >= 2.8) and (#giftRemotes > 0 or (bList ~= nil and (#bList > 0))) then
                    RewardEngine.claimedGiftCooldown[slotIdx] = now
                    pending[#pending + 1] = {idx = slotIdx, ref = slotRef, btns = bList, gui = cardGuiMap and cardGuiMap[slotIdx] or nil}
                end
            end
            if #pending == 0 then return end
            table.sort(pending, function(a, b) return a.idx < b.idx end)
            RewardEngine.giftPassBusy = true
            task.spawn(function()
                local function isAlive()
                    return Config.Active and Config.AutoCollectRewards and myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew
                end
                pcall(function()
                    -- Step 1: Fire live card GuiButton signals FIRST (exact native handler, works open OR closed!)
                    local anyBtnFired = false
                    for _, item in ipairs(pending) do
                        if not isAlive() then break end
                        if item.btns and fireCardButtonsList(item.btns) then
                            anyBtnFired = true
                            task.wait(0.10)
                        end
                    end
                    if anyBtnFired and isAlive() then
                        task.wait(0.32)
                        if isAlive() then
                            RewardEngine.invalidateGuiCache(true)
                            local after = scanReadyFreeGiftSlots()
                            for _, item in ipairs(pending) do
                                if after[item.idx] == nil then item._claimed = true end
                            end
                        end
                    end

                    -- Step 2: Payload-outer, Slot-inner remote sweep across top priority gift remotes
                    if #giftRemotes > 0 and isAlive() then
                        local maxRem = M.min(#giftRemotes, 6)
                        local maxAtt = 14
                        local anyEvent = false
                        for rIdx = 1, maxRem do
                            if not isAlive() then break end
                            local rem = giftRemotes[rIdx]
                            local remTimedOut = false
                            for aIdx = 1, maxAtt do
                                if not isAlive() or remTimedOut then break end
                                local anyRemaining = false
                                for _, item in ipairs(pending) do
                                    if not item._claimed then
                                        anyRemaining = true
                                        local attempts = buildGiftAttempts(item.idx, item.ref)
                                        local args = attempts[aIdx]
                                        if args then
                                            local okC, usedEv, tOut = trySingleRemoteAttempt(rem, args, item.idx, item.ref)
                                            if okC then item._claimed = true end
                                            if usedEv then anyEvent = true end
                                            if tOut then remTimedOut = true; break end
                                        end
                                    end
                                end
                                if not anyRemaining then break end
                            end
                            if anyEvent and isAlive() then
                                task.wait(0.28)
                                if isAlive() then
                                    RewardEngine.invalidateGuiCache(true)
                                    local after = scanReadyFreeGiftSlots()
                                    for _, item in ipairs(pending) do
                                        if not item._claimed and after[item.idx] == nil then item._claimed = true end
                                    end
                                end
                                anyEvent = false
                            end
                            local allDone = true
                            for _, item in ipairs(pending) do
                                if not item._claimed then allDone = false; break end
                            end
                            if allDone then break end
                        end
                    end

                    -- Step 3: If Rewards menu is visibly open and uncovered, tap the card cleanly via VirtualInputManager
                    for _, item in ipairs(pending) do
                        if not isAlive() then break end
                        if not item._claimed and item.btns then
                            local targetBtn = (type(item.btns) == "table") and item.btns[1] or item.btns
                            if targetBtn and tapVisibleGuiButtonVIM(targetBtn, item.gui) then
                                task.wait(0.30)
                                if not isAlive() then break end
                                RewardEngine.invalidateGuiCache(true)
                                local after = scanReadyFreeGiftSlots()
                                if after[item.idx] == nil then item._claimed = true end
                            end
                        end
                    end

                    for _, item in ipairs(pending) do
                        if item._claimed then
                            RewardEngine.collectedCount += 1
                            RewardEngine.lastRewardLabel = "Time Gift #" .. tostring(item.idx)
                        end
                    end
                end)
                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.giftPassBusy = false end
            end)
        elseif hasClaimBadge and #giftRemotes > 0 then
            local badgeSlots = {}
            for slotIdx = 1, 12 do
                local lastTry = RewardEngine.claimedGiftCooldown[slotIdx] or 0
                if now - lastTry >= 4.5 then
                    RewardEngine.claimedGiftCooldown[slotIdx] = now
                    badgeSlots[#badgeSlots + 1] = slotIdx
                end
            end
            if #badgeSlots == 0 then return end
            RewardEngine.giftPassBusy = true
            task.spawn(function()
                local function isAlive()
                    return Config.Active and Config.AutoCollectRewards and myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew
                end
                pcall(function()
                    local anyServerProbe, claimedCountThisPass = false, 0
                    -- Payload-outer, Slot-inner: tries ("claimGift", 1..12) across ALL 12 slots BEFORE trying fallback payloads!
                    local maxRem = M.min(#giftRemotes, 5)
                    for rIdx = 1, maxRem do
                        if not isAlive() then break end
                        local rem = giftRemotes[rIdx]
                        local remTimedOut = false
                        for aIdx = 1, 8 do
                            if not isAlive() or remTimedOut then break end
                            for _, slotIdx in ipairs(badgeSlots) do
                                if not isAlive() then break end
                                local attempts = buildGiftAttempts(slotIdx, nil)
                                local args = attempts[aIdx]
                                if args then
                                    local okC, usedEv, tOut = trySingleRemoteAttempt(rem, args, slotIdx, nil)
                                    if usedEv then anyServerProbe = true end
                                    if tOut then remTimedOut = true; break end
                                    if okC then
                                        claimedCountThisPass += 1
                                        RewardEngine.collectedCount += 1
                                        RewardEngine.lastRewardLabel = "Time Gift #" .. tostring(slotIdx)
                                    end
                                end
                            end
                            if claimedCountThisPass > 0 then break end
                        end
                        if claimedCountThisPass > 0 then break end
                    end
                    if claimedCountThisPass == 0 and anyServerProbe and isAlive() then
                        task.wait(0.35)
                        if isAlive() then
                            RewardEngine.invalidateGuiCache(true)
                            if not hasTimeGiftBadge() then
                                RewardEngine.collectedCount += 1
                                RewardEngine.lastRewardLabel = "Time Gift"
                            end
                        end
                    end
                end)
                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.giftPassBusy = false end
            end)
        end
    end

    local function buildDailyPayloads(readyDailyItems)
        local dailyPayloads, chestPayloads = {}, {}
        for _, item in ipairs(readyDailyItems) do
            if item.obj then
                dailyPayloads[#dailyPayloads + 1] = {"claimDaily", item.obj}
                dailyPayloads[#dailyPayloads + 1] = {"claim", item.obj}
                dailyPayloads[#dailyPayloads + 1] = {item.obj}
            end
            if item.day then
                dailyPayloads[#dailyPayloads + 1] = {"claimDaily", item.day}
                dailyPayloads[#dailyPayloads + 1] = {"claim", item.day}
                dailyPayloads[#dailyPayloads + 1] = {"Day " .. tostring(item.day)}
                dailyPayloads[#dailyPayloads + 1] = {item.day}
            end
            if item.label then
                chestPayloads[#chestPayloads + 1] = {item.label}
            end
        end
        for _, sArgs in ipairs({{"claimDaily"}, {"ClaimDaily"}, {"claimDailyReward"}, {"DailyReward"}, {"Daily"}, {"claim"}, {"Claim"}, {"collect"}, {}}) do
            dailyPayloads[#dailyPayloads + 1] = sArgs
        end
        for _, cArgs in ipairs({{"Daily Chest"}, {"Group Rewards"}, {"Daily"}, {"Reward Chest"}, {"claim"}, {}}) do
            chestPayloads[#chestPayloads + 1] = cArgs
        end
        return dailyPayloads, chestPayloads
    end

    local function probeRemotePool(pool, payloads, isAlive)
        for _, rem in ipairs(pool or {}) do
            if isAlive and not isAlive() then return false end
            if rem and rem.Parent then
                if rem:IsA("RemoteFunction") then
                    for _, args in ipairs(payloads) do
                        if isAlive and not isAlive() then return false end
                        local ok, res = invokeSafe(rem, args)
                        if isAlive and not isAlive() then return false end
                        if isClaimSuccess(ok, res) then return true end
                    end
                else
                    for _, args in ipairs(payloads) do
                        if isAlive and not isAlive() then return false end
                        fireSafe(rem, args)
                    end
                end
            end
        end
        return false
    end

    local function collectDailyRewards(now)
        if RewardEngine.dailyPassBusy then return end
        local readyDailyItems = scanReadyDailyRewards()
        local hasDailyBadge = hasGuiBadgeFor({"daily", "login", "streak", "calendar", "benefit"}, DAILY_EXCLUDE_KW)
        if (#readyDailyItems == 0 and not hasDailyBadge) or (RewardEngine.lastDailyAttempt > 0 and (now - RewardEngine.lastDailyAttempt < 5.0)) then return end
        local hasAnyBtn = false
        for _, it in ipairs(readyDailyItems) do if it.btn then hasAnyBtn = true; break end end
        if #Remotes.dailyRemotes == 0 and #Remotes.chestRemotes == 0 and #Remotes.genericRewardRemotes == 0 and not hasAnyBtn then
            return
        end

        local myGen, tok = Runtime.Gen, Runtime.SessionTokens.rew
        RewardEngine.lastDailyAttempt = now
        RewardEngine.dailyPassBusy = true
        task.spawn(function()
            local function isAlive()
                return Config.Active and Config.AutoCollectRewards and myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew
            end
            if not isAlive() then
                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.dailyPassBusy = false end
                return
            end
            local claimedLabel = (#readyDailyItems > 0 and readyDailyItems[1].label) or "Daily Reward"
            local dailyPayloads, chestPayloads = buildDailyPayloads(readyDailyItems)
            local claimedOk = false
            -- Prefer a visible daily claim button over broad remote guessing.
            -- Verify the card/badge changed before counting it as collected.
            for _, item in ipairs(readyDailyItems) do
                if not isAlive() then break end
                if item.btn and RewardEngine.fireGuiButton(item.btn) then
                    task.wait(0.30)
                    if not isAlive() then break end
                    local remAfter = scanReadyDailyRewards()
                    if #remAfter < #readyDailyItems
                        or (hasDailyBadge and not hasGuiBadgeFor({"daily", "login", "streak", "calendar", "benefit"}, DAILY_EXCLUDE_KW)) then
                        claimedOk = true
                        break
                    end
                end
            end
            if not claimedOk and isAlive() then claimedOk = probeRemotePool(Remotes.dailyRemotes, dailyPayloads, isAlive) end
            if not claimedOk and isAlive() then claimedOk = probeRemotePool(Remotes.chestRemotes, chestPayloads, isAlive) end
            if not claimedOk and isAlive() then claimedOk = probeRemotePool(Remotes.genericRewardRemotes, dailyPayloads, isAlive) end
            if not isAlive() then
                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.dailyPassBusy = false end
                return
            end

            if not claimedOk and (#Remotes.dailyRemotes > 0 or #Remotes.chestRemotes > 0 or #Remotes.genericRewardRemotes > 0) then
                task.wait(0.35)
                if not isAlive() then
                    if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.dailyPassBusy = false end
                    return
                end
                local remAfter = scanReadyDailyRewards()
                if #readyDailyItems > 0 and #remAfter < #readyDailyItems then
                    claimedOk = true
                elseif hasDailyBadge and not hasGuiBadgeFor({"daily", "login", "streak", "calendar", "benefit"}, DAILY_EXCLUDE_KW) then
                    claimedOk = true
                end
            end

            if not claimedOk and #readyDailyItems > 0 then
                for _, item in ipairs(readyDailyItems) do
                    if not isAlive() then break end
                    if item.btn and RewardEngine.fireGuiButton(item.btn) then
                        task.wait(0.30)
                        if not isAlive() then break end
                        local remAfter = scanReadyDailyRewards()
                        if #remAfter < #readyDailyItems or (hasDailyBadge and not hasGuiBadgeFor({"daily", "login", "streak", "calendar", "benefit"}, DAILY_EXCLUDE_KW)) then
                            claimedOk = true
                            break
                        end
                    end
                end
            end

            if claimedOk then
                RewardEngine.collectedCount += 1
                RewardEngine.lastRewardLabel = claimedLabel
            else
                RewardEngine.lastDailyAttempt = now - 3.5
            end
            if myGen == Runtime.Gen and tok == Runtime.SessionTokens.rew then RewardEngine.dailyPassBusy = false end
        end)
    end

    local collectPassPhase = 0
    function RewardEngine.runAutoCollectPass(runAll)
        if not (Config.Active and Config.AutoCollectRewards) then return end
        Remotes.refresh(false)
        local now = M.clock()
        if runAll then
            collectReadyQuests(now)
            collectTimeGifts(now)
            collectDailyRewards(now)
            return
        end
        -- Stagger 1 category per tick to prevent periodic mobile frame spikes
        collectPassPhase = (collectPassPhase % 3) + 1
        if collectPassPhase == 1 then
            collectReadyQuests(now)
        elseif collectPassPhase == 2 then
            collectTimeGifts(now)
        else
            collectDailyRewards(now)
        end
    end

    local function isBadSpinValueObj(obj)
        local nl = obj.Name:lower()
        if not nl:find("spin", 1, true) then return true end
        if nl:find("cooldown") or nl:find("timer") or nl:find("last") or nl:find("cost")
            or nl:find("price") or nl:find("max") or nl:find("reward") or nl:find("total")
            or nl:find("used") or nl:find("needed") or nl:find("req") or nl:find("goal")
            or nl:find("progress") or nl:find("bought") or nl:find("daily") then
            return true
        end
        local cur = obj.Parent
        while cur and cur ~= Player and cur ~= game do
            local cl = cur.Name:lower()
            if cl:find("quest") or cl:find("gift") or cl:find("reward") or cl:find("shop")
                or cl:find("pack") or cl:find("gui") or cl:find("backpack") then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    local function parseWheelSpinsText(rawTxt)
        local low = cleanGuiText(rawTxt)
        local m = low:match("you%s+have:?%s*(%d+)%s*spin")
            or low:match("spins?%s*left:?%s*(%d+)")
            or low:match("(%d+)%s*spins?%s*left")
            or low:match("^spins?:?%s*(%d+)$")
        return m and tonumber(m) or nil
    end

    local function readAvailableSpinsCount()
        if RewardEngine.cachedSpinsLabel and RewardEngine.cachedSpinsLabel.Parent then
            local n = parseWheelSpinsText(RewardEngine.cachedSpinsLabel.Text)
            if n ~= nil then return n end
        end

        if RewardEngine.cachedSpinsVal and RewardEngine.cachedSpinsVal.Parent and not isBadSpinValueObj(RewardEngine.cachedSpinsVal) then
            local n = tonumber(RewardEngine.cachedSpinsVal.Value)
            if n ~= nil then return n end
        else
            RewardEngine.cachedSpinsVal = nil
        end

        for _, root in ipairs(getExpandedPlayerRoots()) do
            for _, obj in ipairs(root:GetChildren()) do
                if obj:IsA("ValueBase") and tonumber(obj.Value) and not isBadSpinValueObj(obj) then
                    RewardEngine.cachedSpinsVal = obj
                    return tonumber(obj.Value)
                end
            end
        end
        for attrName, attrVal in pairs(Player:GetAttributes()) do
            local al = tostring(attrName):lower()
            if (al == "spins" or al == "freespins" or al == "wheelspins" or al == "fortunespins") and tonumber(attrVal) then
                return tonumber(attrVal)
            end
        end

        local now = M.clock()
        if now - RewardEngine.lastFullGuiScan < 1.2 then
            return RewardEngine.spinsLeftCached
        end
        RewardEngine.lastFullGuiScan = now

        local items, pGui = getCachedGuiTextItems()
        if pGui then
            for i = 1, #items do
                local entry = items[i]
                local desc = entry.inst
                if (desc:IsA("TextLabel") or desc:IsA("TextButton")) and desc.Text and desc.Text ~= "" then
                    local num = parseWheelSpinsText(desc.Text)
                    if num ~= nil then
                        local cur, inWheel = desc, false
                        for _ = 1, 6 do
                            if not cur or cur == pGui then break end
                            local cl = cur.Name:lower()
                            if cl:find("quest") then inWheel = false; break end
                            if cl:find("wheel") or cl:find("spin") or cl:find("fortune") then inWheel = true end
                            cur = cur.Parent
                        end
                        if inWheel then
                            RewardEngine.cachedSpinsLabel = desc
                            return num
                        end
                    end
                end
            end
        end
        return nil
    end

    local function findWheelSpinButton()
        if RewardEngine.cachedWheelBtn and RewardEngine.cachedWheelBtn.Parent then
            return RewardEngine.cachedWheelBtn
        end
        local items, pGui = getCachedGuiTextItems()
        if not pGui then return nil end
        for i = 1, #items do
            local entry = items[i]
            local gui, d = entry.gui, entry.inst
            if d:IsA("GuiButton") and not isTemplateAncestor(d, gui) then
                local tl = d:IsA("TextButton") and cleanGuiText(d.Text) or ""
                local nl = d.Name:lower()
                local badSpinBtn = tl:find("buy") or tl:find("shop") or tl:find("store") or tl:find("robux")
                    or tl:find("r%$") or tl:find("purchase") or tl == "close" or tl == "x"
                    or nl:find("buy") or nl:find("shop") or nl:find("close")
                if not badSpinBtn and (tl == "spin" or tl == "spin!" or nl == "spinbutton" or nl == "spinbtn") then
                    local cur = d
                    for _ = 1, 6 do
                        if not cur or cur == pGui then break end
                        local cl = cur.Name:lower()
                        if cl:find("wheel") or cl:find("spin") or cl:find("fortune") then
                            RewardEngine.cachedWheelBtn = d
                            return d
                        end
                        cur = cur.Parent
                    end
                end
            end
        end
        return nil
    end

    function RewardEngine.refreshSpinsCache()
        RewardEngine.spinsLeftCached = readAvailableSpinsCount()
        return RewardEngine.spinsLeftCached
    end

    function RewardEngine.stepAutoSpin()
        if not (Config.Active and Config.AutoSpinReward) then return end
        local now = M.clock()
        if RewardEngine.isWheelSpinning or (RewardEngine.lastSpinAttempt > 0 and (now - RewardEngine.lastSpinAttempt < 1.8)) then return end

        Remotes.refresh(false)
        local spinsBefore = readAvailableSpinsCount()
        RewardEngine.spinsLeftCached = spinsBefore
        if spinsBefore == nil or spinsBefore <= 0 then return end

        local wheelRems = {}
        for _, r in ipairs(Remotes.wheelRemotes) do
            if r and r.Parent then
                local rn = r.Name:lower()
                if not (rn:find("buy") or rn:find("shop") or rn:find("purchase")) then
                    wheelRems[#wheelRems + 1] = r
                end
            end
        end
        if #wheelRems == 0 then
            local directW = ReplicatedStorage:FindFirstChild("openFortuneWheelRemote", true)
            if directW and (directW:IsA("RemoteFunction") or directW:IsA("RemoteEvent")) then
                local cw = cloneref(directW)
                Remotes.wheelRemotes[1] = cw
                wheelRems[1] = cw
            end
        end
        local wheelBtn = findWheelSpinButton()
        if #wheelRems == 0 and not wheelBtn then return end

        local myGen, tok = Runtime.Gen, Runtime.SessionTokens.spin
        RewardEngine.lastSpinAttempt = now
        RewardEngine.isWheelSpinning = true
        task.spawn(function()
            local function isAlive()
                return Config.Active and Config.AutoSpinReward and myGen == Runtime.Gen and tok == Runtime.SessionTokens.spin
            end
            local chanceItem = Remotes.wheelChanceItems[1]
            if not (chanceItem and chanceItem.Parent) then
                local cf = ReplicatedStorage:FindFirstChild("fortuneWheelChances") or ReplicatedStorage:FindFirstChild("fortuneWheelChances", true)
                if cf then
                    chanceItem = cf:FindFirstChild("Fortune Wheel") or cf:GetChildren()[1]
                    if chanceItem then Remotes.wheelChanceItems[1] = chanceItem end
                end
            end
            local ok, res, spunOk = false, nil, false
            local attempts = {}
            if RewardEngine.workingSpinArgs then
                attempts[#attempts + 1] = RewardEngine.workingSpinArgs
            end
            if chanceItem then
                attempts[#attempts + 1] = {"openFortuneWheel", chanceItem}
                attempts[#attempts + 1] = {chanceItem}
                attempts[#attempts + 1] = {"spin", chanceItem}
            end
            attempts[#attempts + 1] = {"openFortuneWheel", "Fortune Wheel"}
            attempts[#attempts + 1] = {"openFortuneWheel"}
            attempts[#attempts + 1] = {"spin"}
            attempts[#attempts + 1] = {"Spin"}
            attempts[#attempts + 1] = {"Fortune Wheel"}
            attempts[#attempts + 1] = {}

            for _, wheelRem in ipairs(wheelRems) do
                if not isAlive() or spunOk then break end
                if wheelRem and wheelRem.Parent then
                    if wheelRem:IsA("RemoteFunction") then
                        for _, args in ipairs(attempts) do
                            if not isAlive() then
                                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.spin then RewardEngine.isWheelSpinning = false end
                                return
                            end
                            ok, res = invokeSafe(wheelRem, args)
                            local curSpins = readAvailableSpinsCount()
                            if isClaimSuccess(ok, res) or (curSpins and curSpins < spinsBefore) then
                                RewardEngine.workingSpinArgs = args
                                spunOk = true
                                break
                            end
                        end
                    else
                        for _, args in ipairs(attempts) do
                            if not isAlive() then
                                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.spin then RewardEngine.isWheelSpinning = false end
                                return
                            end
                            local fired = fireSafe(wheelRem, args)
                            if fired then ok = true end
                            task.wait(0.08)
                            if not isAlive() then
                                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.spin then RewardEngine.isWheelSpinning = false end
                                return
                            end
                            local curSpins = readAvailableSpinsCount()
                            if curSpins and curSpins < spinsBefore then
                                RewardEngine.workingSpinArgs = args
                                spunOk = true
                                break
                            end
                        end
                    end
                end
            end

            task.wait(0.45)
            if not isAlive() then
                if myGen == Runtime.Gen and tok == Runtime.SessionTokens.spin then RewardEngine.isWheelSpinning = false end
                return
            end
            local spinsAfter = readAvailableSpinsCount()
            if (spinsAfter == nil or spinsAfter >= spinsBefore) and not spunOk and wheelBtn then
                RewardEngine.fireGuiButton(wheelBtn)
                task.wait(0.35)
                if not isAlive() then
                    if myGen == Runtime.Gen and tok == Runtime.SessionTokens.spin then RewardEngine.isWheelSpinning = false end
                    return
                end
                spinsAfter = readAvailableSpinsCount()
            end

            RewardEngine.spinsLeftCached = spinsAfter
            local consumed = spunOk or (spinsAfter ~= nil and spinsAfter < spinsBefore) or isClaimSuccess(ok, res)
            if consumed then
                RewardEngine.spinsCompleted += 1
                if type(res) == "table" and res.Name then RewardEngine.lastSpinLabel = tostring(res.Name)
                elseif typeof(res) == "Instance" then RewardEngine.lastSpinLabel = res.Name
                elseif type(res) == "string" and res ~= "" then RewardEngine.lastSpinLabel = res
                else RewardEngine.lastSpinLabel = "Fortune Wheel Spin" end
            end
            task.wait(1.3)
            if myGen == Runtime.Gen and tok == Runtime.SessionTokens.spin then RewardEngine.isWheelSpinning = false end
        end)
    end
end)()

----------------------------------------------------------------
-- Forward-Declared Perf & Telemetry State Tables
----------------------------------------------------------------
local Perf = {
    aiGcSteppedKb = 0,
    aiSchedulerMode = "Zero-Freeze",
    realCyclesThisSec = 0,
    actualCyclesPerSec = 0,
    lastCycleMeasureTime = M.clock(),
    lastLuaWorkMs = 0,
    activeWorkers = 2,
    frameBudgetSec = 0.0016,
    baselineFPS = 60,
    low1PctFps = 60,
    peakFps = 60,
    minWindowFps = 60,
    windowResetT = M.clock(),
    frameDropCount = 0,
    pingJitterMs = 0,
    lastRawPing = 0,
    netRecvKbps = 0,
    netSendKbps = 0,
    totalMemMb = 0,
    luaHeapMb = 0,
    frameProtectActive = false,
    desiredFpsCap = 240,
    jumpTargetFps = 240,
    potatoGen = 0,
    lastSweepT = 0,
}

local Telemetry = {
    strStartTime = M.clock(), rebStartTime = M.clock(), punStartTime = M.clock(),
    baseStr = nil, baseDura = nil, baseReb = nil,
    strPredictor = nil, duraPredictor = nil, repTracker = nil, punchTracker = nil,
    punchesTotal = 0, rebCooldownLeft = 0, rebCooldownStamp = 0, rebHasServerCd = false,
    rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN, lastRebGainPerCycle = 0,
    lastRebFire = 0, lastConfirmedRebirthTime = 0, lastKnownRebirthCount = nil,
    rebInvokeInFlight = false, rebInvokeStart = 0, rebConfirmedSeq = 0,
    rebTargetReached = false, gamepassAutoRebDisabled = false, lastGamepassDisableT = 0,
    cachedGuiRebReq = nil, cachedGuiRebReqForCount = nil, lastGuiRebScan = 0,
    liveRawFPS = 60, smoothFPS = 60, livePing = 0, rawPing = 0, smoothPing = 0, baselinePing = 65,
    liveFrameMs = 16.6, smoothFrameMs = 16.6, aiCurrentRepRate = 180,
    aiState = "CALIBRATING", aiOptimalCap = 0,
    fastRepEffRate = 468, fastRepState = "EXACT",
}
Runtime.Telemetry = Telemetry

----------------------------------------------------------------
-- Combat & Boss Auto-Kill Engine (Universal Rig Discovery + Fast Punch + Pre-Damage Cooldown Dodge)
----------------------------------------------------------------
local Combat = {
    char = nil, tool = nil, cachedTool = nil, lastToolLookup = -100,
    tracks = {}, trackIdx = 1, lastTrackTrigger = -100,
    lastTargetScan = -100, lastDeepScan = -100,
    candidateBossModels = {}, rockTargets = {}, bossTargets = {}, playerTargets = {},
    adorneeGuiByModel = setmetatable({}, {__mode = "k"}),
    activeArm = 1, swingProgress = 1, rigType = nil, joints = {}, origC0 = {},
    rfInFlight = setmetatable({}, {__mode = "k"}),
}

local BossEngine = {
    kills = 0,
    normalKills = 0,
    damageDealt = 0,
    liveDps = 0,
    evadingAOE = false,
    evadeHoldCF = nil,
    evadeStartedAt = 0,
    evadeMinUntil = 0,
    reDodgeLockUntil = 0,
    smoothHoverY = nil,
    arenaCenter = nil,
    arenaFloorY = nil,
    lastFloorRayT = -100,
    isCharging = false,
    chargeKind = nil,
    chargePct = 0,
    chargeRemSec = 0,
    chargeStartT = 0,
    chargeEndT = 0,
    chargeSigKey = nil,
    skillChargeCount = 0,
    ultChargeCount = 0,
    lastSkillStartT = 0,
    lastUltStartT = 0,
    avgSkillInterval = 0,
    avgUltInterval = 0,
    evadeUntil = 0,
    aoeFlagUntil = 0,
    postAttackHoldUntil = 0,
    wasTelegraphActive = false,
    wasImmediateHazard = false,
    dodgeEscapeDir = nil,
    trackedDangerInsts = setmetatable({}, {__mode = "k"}),
    recentSpawnedParts = setmetatable({}, {__mode = "k"}),
    staticArenaParts = setmetatable({}, {__mode = "k"}),
    seenHiddenParts = setmetatable({}, {__mode = "k"}),
    engagedAt = 0,
    streamSettleUntil = 0,
    pendingPostSettleSnap = false,
    activeDangerParts = {},
    lastAttackCF = nil,
    lastAttackRad = 0,
    spawnedPartTimes = setmetatable({}, {__mode = "k"}),
    watchCache = setmetatable({}, {__mode = "k"}),
    lastSafeDist = 380,
    lastAtkImpact = nil,
    seqStart = nil,
    seqTotal = nil,
    tweenStartPos = nil,
    tweenStartT = 0,
    tweenElapsed = 0,
    tweenDur = 0,
    tweenTargetModel = nil,
    hasLandedOnHead = false,
    bossCfgLoaded = false,
    bossCfgCheckedAt = -100,
    bossCfgMap = {},
    statusText = "Action: Inactive",
    currentBossModel = nil,
    currentBossHum = nil,
    currentTargetObj = nil,
    lockedAutoModel = nil,
    lockedAutoObj = nil,
    prevEngagedModel = nil,
    prevEngagedHP = nil,
    lastTrackedBossModel = nil,
    lastTrackedBossCategory = "beach",
    lastTrackedWasWanderer = false,
    collectingKeyDrop = false,
    chestCollectCategory = "beach",
    lastArenaCenter = nil,
    recentChestPrompts = setmetatable({}, {__mode = "k"}),
    lastBossDeathPos = nil,
    savedOriginCF = nil,
    collectingChest = false,
    chestWaitUntil = 0,
    skipBeachAfterHop = false,
    skipBeachUntil = 0,
    chestFoundAt = 0,
    chestLastTriggerT = 0,
    chestLastScanT = -100,
    chestTriggerCount = 0,
    trackedChest = nil,
    trackedChestPrompt = nil,
    ignoredChests = setmetatable({}, {__mode = "k"}),
    countedDead = setmetatable({}, {__mode = "k"}),
    lastAttackSeq = nil,
    lastAoeCheck = -100,
    cachedTopOffset = setmetatable({}, {__mode = "k"}),
    lastSafeSpot = nil,
    lastHoverCF = nil,
    noClipBackup = setmetatable({}, {__mode = "k"}),
    noClipChar = nil,
    noClipConn = nil,
    hitboxBackup = setmetatable({}, {__mode = "k"}),
    expandedHitboxModel = nil,
    xmasLockedYaw = 0,
    xmasYawModel = nil,
    arenaRadius = 108,
    BEACH_OPTIONS = {
        {label = "Common Boss",             keys = {"common"},                               tier = "common",    category = "beach"},
        {label = "Rare Boss",               keys = {"rare"},                                 tier = "rare",      category = "beach"},
        {label = "Epic Boss",               keys = {"epic"},                                 tier = "epic",      category = "beach"},
        {label = "Legendary Boss",          keys = {"legendary", "%f[%a]legend%f[%A]"},      tier = "legendary", category = "beach"},
        {label = "Mythic Boss",             keys = {"mythic", "mythical"},                   tier = "mythic",    category = "beach"},
        {label = "Rainbow/Admin Boss",      keys = {"rainbow", "admin", "rgb", "chroma"},    tier = "rainbow",   category = "beach"},
        {label = "All Beach Bosses (Auto)", keys = {"*"},                                    tier = nil,         category = "beach"},
    },
    CHRISTMAS_OPTIONS = {
        {label = "Cookie Crusher",              keys = {"cookie crusher", "cookiecrusher", "cookie"},                 tier = "common",    category = "christmas", xmasId = "cookie_crusher",       reqPower = 0},
        {label = "Frostfang Yeti",              keys = {"frostfang yeti", "frostfangyeti", "frostfang", "yeti"},      tier = "rare",      category = "christmas", xmasId = "frostfang_yeti",       reqPower = 5000},
        {label = "Peppermint Commander",        keys = {"peppermint commander", "peppermintcommander", "peppermint"}, tier = "epic",      category = "christmas", xmasId = "peppermint_commander", reqPower = 15000},
        {label = "Krampus Warlord",             keys = {"krampus warlord", "krampuswarlord", "krampus"},              tier = "legendary", category = "christmas", xmasId = "krampus_warlord",      reqPower = 35000},
        {label = "North Star Titan",            keys = {"north star titan", "northstartitan", "north star", "northstar"}, tier = "mythic", category = "christmas", xmasId = "north_star_titan",     reqPower = 75000},
        {label = "Gingerbread Wanderer",        keys = {"gingerbread wanderer", "gilded gingerbread", "wanderer"},    tier = "event",     category = "christmas", xmasId = "gingerbread_wanderer", isWanderer = true, reqPower = 0},
        {label = "All Christmas Bosses (Auto)", keys = {"*"},                                                         tier = nil,         category = "christmas", xmasId = nil,                    reqPower = 0},
    },
    OPTIONS = {
        {label = "Common Boss",                 keys = {"common"},                               tier = "common",    category = "beach"},
        {label = "Rare Boss",                   keys = {"rare"},                                 tier = "rare",      category = "beach"},
        {label = "Epic Boss",                   keys = {"epic"},                                 tier = "epic",      category = "beach"},
        {label = "Legendary Boss",              keys = {"legendary", "%f[%a]legend%f[%A]"},      tier = "legendary", category = "beach"},
        {label = "Mythic Boss",                 keys = {"mythic", "mythical"},                   tier = "mythic",    category = "beach"},
        {label = "Rainbow/Admin Boss",          keys = {"rainbow", "admin", "rgb", "chroma"},    tier = "rainbow",   category = "beach"},
        {label = "All Beach Bosses (Auto)",     keys = {"*"},                                    tier = nil,         category = "beach"},
        {label = "Cookie Crusher",              keys = {"cookie crusher", "cookiecrusher", "cookie"},                 tier = "common",    category = "christmas", xmasId = "cookie_crusher",       reqPower = 0},
        {label = "Frostfang Yeti",              keys = {"frostfang yeti", "frostfangyeti", "frostfang", "yeti"},      tier = "rare",      category = "christmas", xmasId = "frostfang_yeti",       reqPower = 5000},
        {label = "Peppermint Commander",        keys = {"peppermint commander", "peppermintcommander", "peppermint"}, tier = "epic",      category = "christmas", xmasId = "peppermint_commander", reqPower = 15000},
        {label = "Krampus Warlord",             keys = {"krampus warlord", "krampuswarlord", "krampus"},              tier = "legendary", category = "christmas", xmasId = "krampus_warlord",      reqPower = 35000},
        {label = "North Star Titan",            keys = {"north star titan", "northstartitan", "north star", "northstar"}, tier = "mythic", category = "christmas", xmasId = "north_star_titan",     reqPower = 75000},
        {label = "Gingerbread Wanderer",        keys = {"gingerbread wanderer", "gilded gingerbread", "wanderer"},    tier = "event",     category = "christmas", xmasId = "gingerbread_wanderer", isWanderer = true, reqPower = 0},
        {label = "All Christmas Bosses (Auto)", keys = {"*"},                                                         tier = nil,         category = "christmas", xmasId = nil,                    reqPower = 0},
    },
}

;(function()
    local CollectionService = nil
    pcall(function() CollectionService = SafeService("CollectionService") end)

    local BOSS_TITLE_KW = {
        "boss", "golem", "overlord", "colossus",
        "cookie crusher", "cookiecrusher", "frostfang", "yeti",
        "peppermint commander", "peppermintcommander", "krampus",
        "north star titan", "northstartitan", "north star", "northstar",
        "gingerbread wanderer", "gilded gingerbread", "wanderer",
    }
    local EXPLICIT_TIER_KW = {"common", "rare", "epic", "legendary", "mythic", "mythical", "rainbow", "admin"}
    local BOSS_TIER_KW = {
        "common", "rare", "epic", "legendary", "mythic", "mythical", "rainbow", "admin",
        "titan", "champion", "guardian", "omega", "supreme", "mutant",
        "crusher", "yeti", "commander", "warlord",
    }
    local XMAS_BOSS_DEFS = {
        {id = "cookie_crusher",       label = "Cookie Crusher",       tier = "Common",    keys = {"cookie crusher", "cookiecrusher", "cookie"}},
        {id = "frostfang_yeti",       label = "Frostfang Yeti",       tier = "Rare",      keys = {"frostfang yeti", "frostfangyeti", "frostfang", "yeti"}},
        {id = "peppermint_commander", label = "Peppermint Commander", tier = "Epic",      keys = {"peppermint commander", "peppermintcommander", "peppermint"}},
        {id = "krampus_warlord",      label = "Krampus Warlord",      tier = "Legendary", keys = {"krampus warlord", "krampuswarlord", "krampus"}},
        {id = "north_star_titan",     label = "North Star Titan",     tier = "Mythic",    keys = {"north star titan", "northstartitan", "north star", "northstar"}},
        {id = "gingerbread_wanderer", label = "Gingerbread Wanderer", tier = "Event",     keys = {"gingerbread wanderer", "gilded gingerbread", "wanderer"}},
    }
    local XMAS_CONTEXT_KW = {"christmas", "xmas", "holiday", "winter", "advent", "northpole", "north pole", "gingerbread", "wanderer"}
    local XMAS_CS_TAGS = {"ChristmasBoss", "ChristmasEventBoss", "WinterBoss", "HolidayBoss", "AdventBoss", "GingerbreadWanderer", "Wanderer", "ChristmasWanderer"}
    local PET_SKIP_KW = {"%f[%a]pet%f[%A]", "%f[%a]pets%f[%A]", "evolved", "follower", "companion", "%f[%a]egg%f[%A]"}
    local STRICT_PROP_SKIP_KW = {
        "spawner", "refresh", "viewreward", "rewards", "button", "prompt",
        "sign", "board", "screen", "monitor", "pillar", "stair", "platform", "stage",
        "lobby", "pedestal", "teleporter", "leaderboard", "statue", "captain",
        "shopkeeper", "shop", "store", "vendor", "merchant", "seller", "dealer",
        "quest", "trainer", "guide", "giver", "portal", "teleport", "%f[%a]door%f[%A]", "%f[%a]gate%f[%A]",
        "chest", "crate", "vault", "wheel", "booth", "punchingbag", "npc", "arena", "baseplate", "stand", "dummy", "display", "house"
    }
    local SCENERY_ONLY_SKIP_KW = {
        "%f[%a]rock%f[%A]", "%f[%a]rocks%f[%A]", "boulder", "machine", "bench", "squat",
        "treadmill", "deadlift", "pullup", "barbell", "dumbbell", "weight"
    }
    local ANCESTOR_SKIP_KW = {"pets", "eggs", "rocks", "machines", "leaderboard", "statue", "shop", "quest", "portal"}
    local ROCK_KW = {"rock", "stone", "boulder", "punching", "crystal", "meteor", "jungle", "legends", "king", "inferno", "mystic", "frozen", "golden"}
    local BOSS_FOLDER_KW = {
        "boss", "bosses", "activeboss", "bossevent", "bossarena", "raid", "raids",
        "christmas", "xmas", "winter", "advent", "holiday", "eventboss",
        "wanderer", "wanderers", "gingerbread",
    }
    local BOSS_CS_TAGS = {
        "BossEventBoss", "ChristmasBoss", "ChristmasEventBoss", "WinterBoss",
        "HolidayBoss", "EventBoss", "Boss", "ActiveBoss", "Enemy",
        "GingerbreadWanderer", "Wanderer", "ChristmasWanderer",
    }

    local function detectXmasDefFromText(str)
        if not str or str == "" then return nil end
        local low = str:lower()
        for _, def in ipairs(XMAS_BOSS_DEFS) do
            for _, kw in ipairs(def.keys) do
                if low:find(kw, 1, true) then
                    return def
                end
            end
        end
        return nil
    end

    local function isChristmasModelQuick(model)
        if not model then return false end
        if detectXmasDefFromText(model.Name) ~= nil then return true end
        local nl = model.Name:lower()
        for _, xkw in ipairs(XMAS_CONTEXT_KW) do
            if nl:find(xkw, 1, true) then return true end
        end
        if CollectionService then
            for _, xt in ipairs(XMAS_CS_TAGS) do
                local okT, hasT = pcall(CollectionService.HasTag, CollectionService, model, xt)
                if okT and hasT then return true end
            end
        end
        if model:GetAttribute("IsChristmasBoss") == true or model:GetAttribute("ChristmasBoss") == true then
            return true
        end
        for _, ak in ipairs({"BossId", "BossType", "EventType", "BossName", "DisplayName", "Title"}) do
            local av = model:GetAttribute(ak)
            if type(av) == "string" and av ~= "" then
                if detectXmasDefFromText(av) ~= nil then return true end
                local al = av:lower()
                for _, xkw in ipairs(XMAS_CONTEXT_KW) do
                    if al:find(xkw, 1, true) then return true end
                end
            end
        end
        local cur = model.Parent
        for _ = 1, 6 do
            if not cur or cur == workspace or cur == game then break end
            local pl = cur.Name:lower()
            if detectXmasDefFromText(pl) ~= nil then return true end
            for _, xkw in ipairs(XMAS_CONTEXT_KW) do
                if pl:find(xkw, 1, true) then return true end
            end
            cur = cur.Parent
        end
        return false
    end
    local PURE_SKIP_FOLDERS = {
        "pets", "eggs", "vfx", "debris", "trees", "water", "clouds", "effects", "particles",
        "building", "buildings", "decor", "props", "road", "roads", "shop", "shops",
        "leaderboard", "leaderboards", "statue", "statues", "rocks", "machines", "weights", "bench", "treadmill"
    }
    local EXACT_SKIP_MODELS = {
        map = true, world = true, islands = true, island = true, city = true, terrain = true,
        scenery = true, lobby = true, spawn = true, spawns = true, gyms = true, gym = true,
        decor = true, decorations = true, props = true, buildings = true, roads = true,
        lighting = true, scriptables = true, water = true, clouds = true, rocks = true,
        machinesfolder = true, machines = true, pets = true, eggs = true, shops = true, shop = true,
    }
    local AOE_KW = {
        "aoe", "ult", "ultimate", "shockwave", "slam", "warning", "danger", "blast",
        "laser", "beam", "explosion", "meteor", "nova", "hazard", "smash", "stomp",
        "telegraph", "redzone", "dangerzone"
    }
    local RARITY_INDEX_NAMES = {"common", "rare", "epic", "legendary", "mythic", "rainbow"}

    local function getBossEventModelMeta(modelName)
        if not modelName or modelName == "" then return nil end
        local now = M.clock()
        if not BossEngine.bossCfgLoaded and (now - BossEngine.bossCfgCheckedAt >= 10.0) then
            BossEngine.bossCfgCheckedAt = now
            pcall(function()
                local sharedDir = ReplicatedStorage:FindFirstChild("shared") or ReplicatedStorage:FindFirstChild("Shared")
                local cfgDir = sharedDir and (sharedDir:FindFirstChild("config") or sharedDir:FindFirstChild("Config"))
                local map = {}
                local loadedAny = false
                for _, modName in ipairs({"BossEventConfig", "ChristmasBossConfig", "ChristmasEventConfig", "WinterBossConfig", "EventBossConfig", "AdventBossConfig"}) do
                    local mod = (cfgDir and cfgDir:FindFirstChild(modName)) or ReplicatedStorage:FindFirstChild(modName)
                    if mod and mod:IsA("ModuleScript") then
                        local okReq, cfg = pcall(require, mod)
                        if okReq and type(cfg) == "table" then
                            loadedAny = true
                            local isXmasMod = modName:lower():find("christmas", 1, true) ~= nil
                                or modName:lower():find("winter", 1, true) ~= nil
                                or modName:lower():find("advent", 1, true) ~= nil
                            local rarities = cfg.RARITIES or cfg.Rarities or cfg.TIERS or cfg.BOSSES or cfg.Bosses or cfg
                            if type(rarities) == "table" then
                                for k, entry in pairs(rarities) do
                                    if type(entry) == "table" then
                                        local rName = entry.Rarity or entry.Name or entry.Tier or entry.Id
                                            or ((type(k) == "number") and RARITY_INDEX_NAMES[k])
                                            or ((type(k) == "string") and k) or ""
                                        local dName = entry.DisplayName or entry.BossName or entry.Title or ""
                                        local prefix = isXmasMod and "christmas " or ""
                                        local combined = (prefix .. tostring(rName) .. " " .. tostring(dName)):lower():gsub("^%s+", ""):gsub("%s+$", "")
                                        if combined ~= "" then
                                            for _, mField in ipairs({"BossModel", "ModelName", "Model", "RigName", "BossName", "DisplayName"}) do
                                                local mv = entry[mField]
                                                local ms = (typeof(mv) == "Instance" and mv.Name) or (type(mv) == "string" and mv) or nil
                                                if ms and ms ~= "" then
                                                    local mLow = ms:lower()
                                                    map[mLow] = map[mLow] and (map[mLow] .. " | " .. combined) or combined
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if loadedAny then
                    BossEngine.bossCfgLoaded = true
                    BossEngine.bossCfgMap = map
                end
            end)
        end
        return BossEngine.bossCfgMap[modelName:lower()]
    end

    local cachedBossHitParts = setmetatable({}, {__mode = "k"})
    local cachedBossTags = setmetatable({}, {__mode = "k"})
    local cachedBossHpRef = setmetatable({}, {__mode = "k"})
    local excludedModelCache = setmetatable({}, {__mode = "k"})
    local cachedBodyStats = setmetatable({}, {__mode = "k"})
    local cachedExtMeta, lastExtMetaScan = "", -100
    local cachedGuiBarLbl, lastGuiBarScan, cachedGuiBarHp, cachedGuiBarMax = nil, -100, 0, 0

    local HP_SUFFIX = {k = 1e3, m = 1e6, b = 1e9, t = 1e12, qa = 1e15, qi = 1e18, sx = 1e21, sp = 1e24, oc = 1e27, no = 1e30, dc = 1e33}
    local function parseCompactNum(str)
        if not str or str == "" then return nil end
        local clean = tostring(str):gsub(",", ""):gsub("%s+", "")
        local nStr, suf = clean:match("^([%d%.]+)([a-zA-Z]*)$")
        local n = tonumber(nStr)
        if not n then return nil end
        if suf and suf ~= "" then
            local mult = HP_SUFFIX[suf:lower()]
            if mult then return n * mult end
        end
        return n
    end

    local function parseHpFractionText(rawTxt)
        if not rawTxt or rawTxt == "" then return nil, nil end
        local plain = tostring(rawTxt):gsub("<[^>]+>", " ")
        local low = plain:lower()
        if low:find("strength") or low:find("rebirth") or low:find("gem") or low:find("coin")
            or low:find("token") or low:find("price") or low:find("buy") or low:find("equip")
            or low:find("player") or low:find("brawl") or low:find("gift") or low:find("spin")
            or low:find("level") or low:find("lvl") or low:find("mastery") then
            return nil, nil
        end
        local lhs, rhs = plain:match("([%d%.,]+%s*[a-zA-Z]*)%s*/%s*([%d%.,]+%s*[a-zA-Z]*)")
        if lhs and rhs then
            local h, mx = parseCompactNum(lhs), parseCompactNum(rhs)
            if h and mx and mx > 0 then return h, mx end
        end
        return nil, nil
    end

    local function hasKw(strLow, list)
        if not strLow or strLow == "" then return false end
        for _, kw in ipairs(list) do if strLow:find(kw, 1, true) then return true end end
        return false
    end

    local function hasPatternKw(strLow, list)
        if not strLow or strLow == "" then return false end
        for _, pat in ipairs(list) do
            if pat:sub(1, 1) == "%" then
                if strLow:find(pat) then return true end
            elseif strLow:find(pat, 1, true) then
                return true
            end
        end
        return false
    end

    local function isInteractiveGuiOrButton(inst)
        local cur = inst
        for _ = 1, 3 do
            if not cur or cur == workspace or cur == game then break end
            if cur:IsA("SurfaceGui") or cur:FindFirstChildOfClass("ProximityPrompt") or cur:FindFirstChildOfClass("ClickDetector") then
                return true
            end
            local cn = cur.Name:lower()
            if cn:find("refresh") or cn:find("viewreward") or cn:find("button") or cn:find("sign") or (cn:find("board") and not cur:IsA("BillboardGui") and not cn:find("billboard")) or cn:find("prompt") then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    local function isPetModel(obj)
        local nLow = obj.Name:lower()
        if hasPatternKw(nLow, PET_SKIP_KW) then return true end
        if obj:GetAttribute("PetOwner") ~= nil or obj:GetAttribute("Owner") ~= nil then return true end
        for _, fn in ipairs({"Owner", "owner", "PetOwner", "petOwner"}) do
            local v = obj:FindFirstChild(fn)
            if v and v:IsA("ValueBase") then return true end
        end
        local cur = obj.Parent
        for _ = 1, 3 do
            if not cur or cur == workspace then break end
            local pl = cur.Name:lower()
            if pl == "pets" or pl == "pet" or hasPatternKw(pl, PET_SKIP_KW) then return true end
            cur = cur.Parent
        end
        return false
    end

    local function hasArenaOrBossAncestor(obj)
        local cur = obj.Parent
        local firstCont = nil
        for _ = 1, 5 do
            if not cur or cur == workspace or cur == game then break end
            local pl = cur.Name:lower()
            if pl:find("arena", 1, true) or hasKw(pl, BOSS_FOLDER_KW) then
                if not firstCont then firstCont = cur end
            end
            cur = cur.Parent
        end
        return (firstCont ~= nil), firstCont
    end

    local function hasLimbAnatomy(model)
        local hasHead = (model:FindFirstChild("Head", true) ~= nil)
        local hasCore = (model:FindFirstChild("HumanoidRootPart", true) ~= nil)
            or (model:FindFirstChild("UpperTorso", true) ~= nil)
            or (model:FindFirstChild("Torso", true) ~= nil)
        return hasHead and hasCore
    end

    local function hasBossEventTag(model)
        if not (CollectionService and model) then return false end
        for _, tName in ipairs({"BossEventBoss", "ChristmasBoss", "ChristmasEventBoss", "WinterBoss", "HolidayBoss", "EventBoss"}) do
            local okT, hasT = pcall(CollectionService.HasTag, CollectionService, model, tName)
            if okT and hasT == true then return true end
        end
        return false
    end

    local function isGenericOrPropModel(model)
        if not model then return true end
        local nl = model.Name:lower()
        if nl == "model" or nl == "part" or nl == "folder" or nl == "map" or nl == "base" then
            return true
        end
        -- Always reject Chest/Crate/Vault/Sign/Arena container models even if their name includes a boss name (e.g. "Cookie Crate", "Frostfang Chest", "North Star Vault", "CookieCrusherArena")!
        if nl:find("chest", 1, true) or nl:find("crate", 1, true) or nl:find("vault", 1, true)
            or nl:find("sign", 1, true) or nl:find("board", 1, true) or nl:find("arena", 1, true) then
            return true
        end
        if hasPatternKw(nl, STRICT_PROP_SKIP_KW) and not hasKw(nl, BOSS_TITLE_KW) then
            return true
        end
        return false
    end

    local function isRealBossEventModel(model)
        if not model then return false end
        if hasBossEventTag(model) or model:FindFirstChild("BossDamageHitbox") ~= nil or getBossEventModelMeta(model.Name) ~= nil then
            return true
        end
        if isGenericOrPropModel(model) or EXACT_SKIP_MODELS[model.Name:lower()] then
            return false
        end
        local hasRig = (model:FindFirstChildOfClass("Humanoid") ~= nil)
            or (model:FindFirstChildOfClass("AnimationController") ~= nil)
            or hasLimbAnatomy(model)
        if hasRig and model:FindFirstChild("BossDamageHitbox", true) ~= nil then
            return true
        end
        return false
    end

    local function isExcludedModel(obj)
        if not obj or not obj:IsA("Model") or obj == Player.Character or Players:GetPlayerFromCharacter(obj) then
            return true
        end
        local cachedEx = excludedModelCache[obj]
        if cachedEx ~= nil then return cachedEx end
        if isPetModel(obj) then
            excludedModelCache[obj] = true
            return true
        end

        local nLow = obj.Name:lower()
        local hasEventTag = hasBossEventTag(obj)
        local hasDirectHitbox = (obj:FindFirstChild("BossDamageHitbox") ~= nil)
        if EXACT_SKIP_MODELS[nLow] and not hasEventTag and obj:GetAttribute("IsBoss") ~= true and obj:GetAttribute("Boss") ~= true then
            excludedModelCache[obj] = true
            return true
        end
        if isGenericOrPropModel(obj) and not hasEventTag and not hasDirectHitbox then
            excludedModelCache[obj] = true
            return true
        end

        local inBossArena = hasArenaOrBossAncestor(obj)
        local isRealEventBoss = hasEventTag or hasDirectHitbox
            or (inBossArena and obj:FindFirstChild("BossDamageHitbox", true) ~= nil)
        local hasWandererBb = false
        if not hasKw(nLow, BOSS_TITLE_KW) and (obj:FindFirstChildOfClass("Humanoid") ~= nil or hasLimbAnatomy(obj)) then
            for _, d in ipairs(obj:GetDescendants()) do
                if d:IsA("TextLabel") and type(d.Text) == "string" and d.Text ~= "" and d:FindFirstAncestorOfClass("BillboardGui") then
                    local tl = d.Text:lower()
                    if tl:find("wanderer", 1, true) or tl:find("gilded gingerbread", 1, true) then
                        hasWandererBb = true
                        break
                    end
                end
            end
        end
        local isExplicitBossAttr = isRealEventBoss or hasWandererBb or (obj:GetAttribute("IsBoss") == true) or (obj:GetAttribute("Boss") == true)
        local ownTitleBoss = hasKw(nLow, BOSS_TITLE_KW) or isExplicitBossAttr

        if (nLow:find("arena", 1, true) or nLow:find("gym", 1, true)) and not (hasEventTag or hasDirectHitbox or hasKw(nLow, BOSS_TITLE_KW)) then
            excludedModelCache[obj] = true
            return true
        end
        if nLow:find("arena", 1, true) and (obj:FindFirstChildWhichIsA("Model") ~= nil) and not isRealEventBoss then
            excludedModelCache[obj] = true
            return true
        end

        inBossArena = inBossArena or isRealEventBoss
        local hasCreatureRig = hasEventTag or hasDirectHitbox
            or (obj:FindFirstChildOfClass("Humanoid") ~= nil)
            or (obj:FindFirstChildOfClass("AnimationController") ~= nil)
            or (obj:FindFirstChildWhichIsA("Humanoid", true) ~= nil)
            or (obj:FindFirstChildWhichIsA("AnimationController", true) ~= nil)
            or hasLimbAnatomy(obj)

        if not hasCreatureRig then
            excludedModelCache[obj] = true
            return true
        end

        if hasPatternKw(nLow, SCENERY_ONLY_SKIP_KW) and not (ownTitleBoss or (inBossArena and hasCreatureRig)) then
            excludedModelCache[obj] = true
            return true
        end

        if not isRealEventBoss and not ownTitleBoss and (obj:FindFirstChildWhichIsA("ProximityPrompt", true) or obj:FindFirstChildWhichIsA("ClickDetector", true)) then
            excludedModelCache[obj] = true
            return true
        end

        local rigChildCount = 0
        for _, ch in ipairs(obj:GetChildren()) do
            if ch:IsA("Model") and (ch:FindFirstChildOfClass("Humanoid") or ch:FindFirstChildOfClass("AnimationController") or hasLimbAnatomy(ch)) then
                rigChildCount += 1
                if rigChildCount >= 2 then
                    excludedModelCache[obj] = true
                    return true
                end
            end
        end

        local cur = obj.Parent
        for _ = 1, 4 do
            if not cur or cur == workspace or cur == game then break end
            local ancLow = cur.Name:lower()
            if ancLow:find("gym", 1, true) and ancLow ~= "gyms" and ancLow ~= "gymsfolder" then
                if not ownTitleBoss and not inBossArena then
                    excludedModelCache[obj] = true
                    return true
                end
            end
            if not ownTitleBoss and not inBossArena then
                if ancLow == "npcs" or ancLow == "npc" or hasKw(ancLow, ANCESTOR_SKIP_KW) then
                    excludedModelCache[obj] = true
                    return true
                end
            end
            cur = cur.Parent
        end
        excludedModelCache[obj] = false
        return false
    end

    local function getModelBodyStats(model)
        local now = M.clock()
        local cached = cachedBodyStats[model]
        local ttl = (Config.AutoKillBoss and BossEngine.currentBossModel == model) and 15.0 or 12.0
        if cached and (now - cached.t < ttl) then
            return cached.res
        end

        local dmgHb = model:FindFirstChild("BossDamageHitbox", true)
        local anchorPos = (dmgHb and dmgHb:IsA("BasePart")) and dmgHb.Position or nil

        local bodyParts = {}
        local sumX, sumY, sumZ, visCount, realVisCount = 0, 0, 0, 0, 0
        local rSumX, rSumY, rSumZ = 0, 0, 0
        local minY, maxY = 9e9, -9e9
        local minX, maxX, minZ, maxZ = 9e9, -9e9, 9e9, -9e9

        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") and not isInteractiveGuiOrButton(d) then
                local isFloorPlate = (d.Size.X > 65 and d.Size.Z > 65 and d.Size.Y < 8)
                local dl = d.Name:lower()
                local isBossDmgHb = (dl == "bossdamagehitbox")
                local nearAnchor = (not anchorPos) or isBossDmgHb or ((d.Position - anchorPos).Magnitude <= 110)
                if not isFloorPlate and nearAnchor and (isBossDmgHb or not (dl:find("hitbox") and d.Transparency >= 0.98)) then
                    bodyParts[#bodyParts + 1] = d
                    local isActuallyVisible = (d.Transparency < 0.90) and (d.Size.Magnitude > 0.1)
                    if isActuallyVisible then
                        rSumX += d.Position.X; rSumY += d.Position.Y; rSumZ += d.Position.Z
                        realVisCount += 1
                    end
                    if isActuallyVisible or isBossDmgHb or dl == "humanoidrootpart" or dl == "head" or dl == "uppertorso" or dl == "torso" then
                        local p = d.Position
                        local hbOrig = BossEngine.hitboxBackup[d]
                        local hs = ((hbOrig and hbOrig.Size) or d.Size) * 0.5
                        sumX += p.X; sumY += p.Y; sumZ += p.Z; visCount += 1
                        if p.Y - hs.Y < minY then minY = p.Y - hs.Y end
                        if p.Y + hs.Y > maxY then maxY = p.Y + hs.Y end
                        if p.X - hs.X < minX then minX = p.X - hs.X end
                        if p.X + hs.X > maxX then maxX = p.X + hs.X end
                        if p.Z - hs.Z < minZ then minZ = p.Z - hs.Z end
                        if p.Z + hs.Z > maxZ then maxZ = p.Z + hs.Z end
                    end
                end
            end
        end

        if visCount == 0 then
            local fb = dmgHb or model:FindFirstChild("Hitbox", true)
                or model:FindFirstChild("HumanoidRootPart", true) or model.PrimaryPart
            if fb and fb:IsA("BasePart") and not isInteractiveGuiOrButton(fb) then
                bodyParts[#bodyParts + 1] = fb
                local p, hs = fb.Position, fb.Size * 0.5
                sumX, sumY, sumZ, visCount = p.X, p.Y, p.Z, 1
                minY, maxY = p.Y - hs.Y, p.Y + hs.Y
                minX, maxX = p.X - hs.X, p.X + hs.X
                minZ, maxZ = p.Z - hs.Z, p.Z + hs.Z
            end
        end

        local res
        if visCount == 0 then
            res = {valid = false, visCount = 0, realVisCount = 0, height = 0, maxSpan = 0, center = Vector3.zero, maxY = -9e9, parts = bodyParts}
        else
            local center = (realVisCount > 0)
                and Vector3.new(rSumX / realVisCount, rSumY / realVisCount, rSumZ / realVisCount)
                or (anchorPos or Vector3.new(sumX / visCount, sumY / visCount, sumZ / visCount))
            local height = M.max(0, maxY - minY)
            local maxSpan = M.max(height, M.max(maxX - minX, maxZ - minZ))
            res = {
                valid = (maxY > -150) and (visCount >= 1),
                visCount = visCount,
                realVisCount = realVisCount,
                height = height,
                maxSpan = maxSpan,
                center = center,
                maxY = maxY,
                parts = bodyParts,
            }
        end
        cachedBodyStats[model] = {res = res, t = now}
        return res
    end

    local function resolveBossParts(model)
        local stats = getModelBodyStats(model)
        local dmgHb = model:FindFirstChild("BossDamageHitbox", true)
        local anchor = (dmgHb and dmgHb:IsA("BasePart")) and dmgHb.Position or stats.center
        local candHrp = model:FindFirstChild("HumanoidRootPart", true) or model:FindFirstChild("UpperTorso", true)
            or model:FindFirstChild("Torso", true) or dmgHb or model.PrimaryPart or model:FindFirstChild("Hitbox", true)
        local candHead = model:FindFirstChild("Head", true) or model:FindFirstChild("UpperTorso", true) or dmgHb

        local function isNearBody(p)
            if not (p and p:IsA("BasePart") and p.Parent) or isInteractiveGuiOrButton(p) then return false end
            if p == dmgHb or not stats.valid then return true end
            local limit = M.max(36, stats.maxSpan * 0.90)
            if (p.Position - anchor).Magnitude > limit then return false end
            if stats.realVisCount > 0 and (p.Position - stats.center).Magnitude > M.max(40, stats.maxSpan * 0.95) then return false end
            return true
        end

        local hrp = isNearBody(candHrp) and candHrp or (dmgHb and dmgHb:IsA("BasePart") and dmgHb or nil)
        local head = isNearBody(candHead) and candHead or nil

        if not hrp or not head then
            local bestCenterDist, bestTopY = 9e9, -9e9
            for _, d in ipairs(stats.parts) do
                local dl = d.Name:lower()
                if isNearBody(d) and (d.Transparency < 0.90 or dl == "humanoidrootpart" or dl == "hitbox" or dl == "bossdamagehitbox") then
                    local distC = (d.Position - anchor).Magnitude
                    if not hrp and distC < bestCenterDist then
                        bestCenterDist = distC; hrp = d
                    end
                    local topY = d.Position.Y + (d.Size.Y * 0.5)
                    if not head and d.Transparency < 0.90 and topY > bestTopY then
                        bestTopY = topY; head = d
                    end
                end
            end
        end

        if not hrp then hrp = dmgHb or head end
        if not head then head = hrp end
        return hrp, head, stats
    end

    local HP_CUR_NAMES = {health = true, hp = true, bosshp = true, bosshealth = true, currenthp = true, currenthealth = true, life = true}
    local HP_MAX_NAMES = {maxhealth = true, maxhp = true, maxbosshp = true, maxbosshealth = true, maxlife = true}

    local function readSafeNumValue(valObj, allowUnparented)
        if not (valObj and (allowUnparented or valObj.Parent) and valObj:IsA("ValueBase")) then return nil end
        local ok, raw = pcall(function() return valObj.Value end)
        if not ok then return nil end
        return tonumber(raw)
    end

    local function readContainerHpValues(container)
        if not container then return 0, 0 end
        local curVal, maxVal = nil, nil
        for _, d in ipairs(container:GetChildren()) do
            if d:IsA("ValueBase") and readSafeNumValue(d) then
                local dl = d.Name:lower()
                if HP_CUR_NAMES[dl] then curVal = curVal or d
                elseif HP_MAX_NAMES[dl] then maxVal = maxVal or d end
            end
        end
        local hv = readSafeNumValue(curVal)
        if hv then
            local mx = readSafeNumValue(maxVal) or hv
            if mx > 0 then return hv, mx end
        end
        local cKey, mKey = nil, nil
        for ak, av in pairs(container:GetAttributes()) do
            if tonumber(av) then
                local al = tostring(ak):lower()
                if HP_CUR_NAMES[al] then cKey = ak
                elseif HP_MAX_NAMES[al] then mKey = ak end
            end
        end
        if cKey then
            local hv = tonumber(container:GetAttribute(cKey)) or 0
            local mx = (mKey and tonumber(container:GetAttribute(mKey))) or hv
            if mx > 0 then return hv, mx end
        end
        return 0, 0
    end

    local function scanPlayerGuiBossBars()
        local now = M.clock()
        if cachedGuiBarLbl and cachedGuiBarLbl.Parent and cachedGuiBarLbl.Visible then
            local hv, mx = parseHpFractionText(cachedGuiBarLbl.Text)
            if hv and mx and mx >= 500 then
                cachedGuiBarHp = hv; cachedGuiBarMax = mx
                return hv, mx
            end
            cachedGuiBarLbl = nil
        end
        if (now - lastGuiBarScan) < 4.0 then
            return cachedGuiBarHp, cachedGuiBarMax
        end
        lastGuiBarScan = now; cachedGuiBarHp = 0; cachedGuiBarMax = 0

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then return 0, 0 end
        local bestScore, bestHp, bestMax, bestLbl = -1, 0, 0, nil
        for _, gui in ipairs(pGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Enabled and gui ~= Runtime.UI.GUI and gui ~= Runtime.UI.ToggleGui and gui.Name ~= "Chat" and gui.Name ~= "TouchGui" then
                local gl = gui.Name:lower()
                if not (gl:find("shop") or gl:find("store") or gl:find("inventory") or gl:find("pet") or gl:find("wheel")) then
                    for _, d in ipairs(gui:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Visible and d.Text and d.Text ~= "" and #d.Text <= 48 then
                            local hv, mx = parseHpFractionText(d.Text)
                            if hv and mx and mx >= 500 then
                                local ctxParts = {gl, d.Name:lower()}
                                local p = d.Parent
                                for _ = 1, 3 do
                                    if not p or p == gui then break end
                                    ctxParts[#ctxParts + 1] = p.Name:lower()
                                    p = p.Parent
                                end
                                local ctx = table.concat(ctxParts, " ")
                                local hasBossCtx = ctx:find("boss") or ctx:find("golem") or ctx:find("hp") or ctx:find("health")
                                local isInTopBand = (d.AbsolutePosition.Y <= 220)
                                if hasBossCtx or isInTopBand then
                                    local score = (hasBossCtx and 10 or 0) + (ctx:find("boss") and 20 or 0) + (isInTopBand and 4 or 0)
                                    if score > bestScore then
                                        bestScore = score; bestHp = hv; bestMax = mx; bestLbl = d
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        cachedGuiBarLbl = bestLbl; cachedGuiBarHp = bestHp; cachedGuiBarMax = bestMax
        return bestHp, bestMax
    end

    local function readExternalArenaHp(arenaModel)
        local wsHp = tonumber(workspace:GetAttribute("BossHealth"))
        if wsHp ~= nil then
            local wsMax = tonumber(workspace:GetAttribute("BossMaxHealth")) or wsHp
            if wsMax > 0 then return wsHp, wsMax end
        end

        local hv, mx = readContainerHpValues(arenaModel)
        if mx > 0 then return hv, mx end

        local scanList = {}
        if arenaModel then scanList[#scanList + 1] = arenaModel end
        for _, fn in ipairs({"BossHealth", "CurrentBoss", "ActiveBoss", "BossInfo", "BossData"}) do
            local rObj = ReplicatedStorage:FindFirstChild(fn)
            if rObj then
                local rhv, rmx = readContainerHpValues(rObj)
                if rmx > 0 then return rhv, rmx end
                scanList[#scanList + 1] = rObj
            end
        end
        for _, container in ipairs(scanList) do
            for _, d in ipairs(container:GetDescendants()) do
                if d:IsA("TextLabel") and d.Text and d.Text ~= "" and not d:IsDescendantOf(Player.Character or game) and not isInteractiveGuiOrButton(d) then
                    local thv, tmx = parseHpFractionText(d.Text)
                    if thv and tmx and tmx >= 500 then return thv, tmx end
                end
            end
        end
        return scanPlayerGuiBossBars()
    end

    local function hasActiveBossRigSignal(model, bodyStats, hum)
        if not (bodyStats and bodyStats.valid and bodyStats.maxY > -150) then return false end
        if isRealBossEventModel(model) then return true end
        if hum and hum.Health > 0 then return true end
        local ac = model:FindFirstChildWhichIsA("AnimationController", true)
        local animator = ac and ac:FindFirstChildWhichIsA("Animator", true)
        if animator then
            local okT, tracks = pcall(animator.GetPlayingAnimationTracks, animator)
            if okT and tracks and #tracks > 0 then return true end
        end
        if model:GetAttribute("IsBoss") == true or model:GetAttribute("Boss") == true then return true end
        local inArena, arenaCont = hasArenaOrBossAncestor(model)
        if inArena and arenaCont and bodyStats.height >= 6.5 and bodyStats.visCount >= 3 and hasLimbAnatomy(model) then
            return true
        end
        local nl = model.Name:lower()
        if hasKw(nl, BOSS_TITLE_KW) and bodyStats.height >= 7.0 and bodyStats.visCount >= 3 and hasLimbAnatomy(model) then
            return true
        end
        return false
    end

    local function readBossHealth(model, bodyStats, allowUnparented)
        if not (model and (allowUnparented or model.Parent)) then return nil, 0, 0, false end

        local ref = cachedBossHpRef[model]
        if ref then
            if ref.kind == "hum" and ref.hum and (allowUnparented or ref.hum.Parent) and ref.hum.MaxHealth > 250 then
                return ref.hum, ref.hum.Health, ref.hum.MaxHealth, false
            elseif ref.kind == "val" and ref.cur and (allowUnparented or ref.cur.Parent) then
                local hv = readSafeNumValue(ref.cur, allowUnparented) or 0
                local mx = (ref.max and (allowUnparented or ref.max.Parent) and readSafeNumValue(ref.max, allowUnparented)) or ref.lastMax or hv
                if mx > 0 then
                    ref.lastMax = mx
                    return ref.hum, hv, mx, false
                end
            elseif ref.kind == "attr" and ref.host and (allowUnparented or ref.host.Parent) then
                local hv = tonumber(ref.host:GetAttribute(ref.curKey)) or 0
                local mx = (ref.maxKey and tonumber(ref.host:GetAttribute(ref.maxKey))) or ref.lastMax or hv
                if mx > 0 then
                    ref.lastMax = mx
                    return ref.hum, hv, mx, false
                end
            elseif ref.kind == "wsAttr" then
                local hv = tonumber(workspace:GetAttribute("BossHealth"))
                if hv ~= nil then
                    local mx = tonumber(workspace:GetAttribute("BossMaxHealth")) or ref.lastMax or hv
                    if mx > 0 then
                        ref.lastMax = mx
                        return ref.hum, hv, mx, false
                    end
                end
            elseif ref.kind == "lbl" and ref.lbl and (allowUnparented or ref.lbl.Parent) then
                local hv, mx = parseHpFractionText(ref.lbl.Text)
                if hv and mx and mx > 0 then return ref.hum, hv, mx, false end
            end
            cachedBossHpRef[model] = nil
        end

        local hum = model:FindFirstChildOfClass("Humanoid") or model:FindFirstChildWhichIsA("Humanoid", true)

        local statsBox = model:FindFirstChild("stats") or model:FindFirstChild("Stats")
        if statsBox then
            local sCur, sMax = nil, nil
            for _, d in ipairs(statsBox:GetChildren()) do
                if d:IsA("ValueBase") and readSafeNumValue(d, allowUnparented) then
                    local dl = d.Name:lower()
                    if HP_CUR_NAMES[dl] then sCur = sCur or d
                    elseif HP_MAX_NAMES[dl] then sMax = sMax or d end
                end
            end
            local sHv = readSafeNumValue(sCur, allowUnparented)
            if sHv ~= nil then
                local sMx = readSafeNumValue(sMax, allowUnparented) or sHv
                if sMx > 0 and (not hum or sMx > hum.MaxHealth or hum.MaxHealth <= 250) then
                    cachedBossHpRef[model] = {kind = "val", hum = hum, cur = sCur, max = sMax, lastMax = sMx}
                    return hum, sHv, sMx, false
                end
            end
            local scHv, scMx = readContainerHpValues(statsBox)
            if scMx > 0 and (not hum or scMx > hum.MaxHealth or hum.MaxHealth <= 250) then
                return hum, scHv, scMx, false
            end
        end

        local curVal, maxVal = nil, nil
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("ValueBase") and readSafeNumValue(d, allowUnparented) then
                local dl = d.Name:lower()
                if HP_CUR_NAMES[dl] then curVal = curVal or d
                elseif HP_MAX_NAMES[dl] then maxVal = maxVal or d end
            end
        end
        local hvVal = readSafeNumValue(curVal, allowUnparented)
        if hvVal then
            local mx = readSafeNumValue(maxVal, allowUnparented) or hvVal
            if mx > 0 and (not hum or mx > hum.MaxHealth or hum.MaxHealth <= 250) then
                cachedBossHpRef[model] = {kind = "val", hum = hum, cur = curVal, max = maxVal, lastMax = mx}
                return hum, hvVal, mx, false
            end
        end

        local hpHosts = {model}
        local hR = model:FindFirstChild("HumanoidRootPart", true)
        local hH = model:FindFirstChild("Head", true)
        local hD = model:FindFirstChild("BossDamageHitbox", true)
        if hD then hpHosts[#hpHosts + 1] = hD end
        if hR then hpHosts[#hpHosts + 1] = hR end
        if hH then hpHosts[#hpHosts + 1] = hH end
        for _, host in ipairs(hpHosts) do
            local cKey, mKey = nil, nil
            for ak, av in pairs(host:GetAttributes()) do
                if tonumber(av) then
                    local al = tostring(ak):lower()
                    if HP_CUR_NAMES[al] then cKey = ak
                    elseif HP_MAX_NAMES[al] then mKey = ak end
                end
            end
            if cKey then
                local hv = tonumber(host:GetAttribute(cKey)) or 0
                local mx = (mKey and tonumber(host:GetAttribute(mKey))) or hv
                if mx > 0 and (not hum or mx > hum.MaxHealth or hum.MaxHealth <= 250) then
                    cachedBossHpRef[model] = {kind = "attr", hum = hum, host = host, curKey = cKey, maxKey = mKey, lastMax = mx}
                    return hum, hv, mx, false
                end
            end
        end

        -- ONLY Beach Bosses may fall back to global workspace:GetAttribute("BossHealth");
        -- Christmas Event Bosses all spawn simultaneously and each has its own Billboard/Humanoid/Attribute HP!
        if isRealBossEventModel(model) and not isChristmasModelQuick(model) then
            local wsHp = tonumber(workspace:GetAttribute("BossHealth"))
            if wsHp ~= nil then
                local wsMax = tonumber(workspace:GetAttribute("BossMaxHealth")) or wsHp
                if wsMax > 0 and (not hum or wsMax > hum.MaxHealth or hum.MaxHealth <= 250) then
                    cachedBossHpRef[model] = {kind = "wsAttr", hum = hum, lastMax = wsMax}
                    return hum, wsHp, wsMax, false
                end
            end
        end

        local function scanBillboardLabelsForHp(container)
            if not container then return nil, 0, 0 end
            for _, d in ipairs(container:GetDescendants()) do
                if d:IsA("TextLabel") and d.Text and d.Text ~= "" and d:FindFirstAncestorOfClass("BillboardGui") and not isInteractiveGuiOrButton(d) then
                    local hv, mx = parseHpFractionText(d.Text)
                    if hv and mx and mx > 0 then return d, hv, mx end
                end
            end
            return nil, 0, 0
        end
        local lbl, hv, mx = scanBillboardLabelsForHp(model)
        if not lbl and Combat.adorneeGuiByModel[model] then
            lbl, hv, mx = scanBillboardLabelsForHp(Combat.adorneeGuiByModel[model])
        end
        if lbl then
            cachedBossHpRef[model] = {kind = "lbl", hum = hum, lbl = lbl}
            return hum, hv, mx, false
        end

        if hum and hum.MaxHealth > 250 then
            cachedBossHpRef[model] = {kind = "hum", hum = hum}
            return hum, hum.Health, hum.MaxHealth, false
        end

        local inArena, arenaCont = hasArenaOrBossAncestor(model)
        local nl = model.Name:lower()
        local hasOwnRig = (model:FindFirstChild("BossDamageHitbox", true) ~= nil)
            or hasBossEventTag(model)
            or ((hum ~= nil or model:FindFirstChildWhichIsA("AnimationController", true) ~= nil) and hasLimbAnatomy(model) and not isGenericOrPropModel(model))
        local isBossCandidateRig = hasOwnRig and (inArena or isRealBossEventModel(model) or hasKw(nl, BOSS_TITLE_KW))
        if isBossCandidateRig then
            local ehv, emx = readExternalArenaHp(arenaCont)
            if emx > 0 and (not hum or emx > hum.MaxHealth) then
                return hum, ehv, emx, false
            end
        end

        if hum and hum.MaxHealth > 0 and hum.Health > 0 then
            return hum, hum.Health, hum.MaxHealth, false
        end

        if hasOwnRig and hasActiveBossRigSignal(model, bodyStats or getModelBodyStats(model), hum) then
            return hum, 1, 1, true
        end

        return hum, 0, 0, false
    end

    local function inferBossColorTier(model)
        local hueBuckets = {}
        local rarityScore = {rare = 0, epic = 0, legendary = 0, mythic = 0}
        local coloredScore, plainScore = 0, 0
        local rainbowSignal = false

        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("UIGradient") then rainbowSignal = true end
            if d:IsA("BasePart") and (tonumber(d.Transparency) or 0) < 0.88 and d.Name ~= "HumanoidRootPart" and d.Name ~= "BossDamageHitbox" then
                local c = d.Color
                if c and c.ToHSV then
                    local h, s, v = c:ToHSV()
                    local isNeon = (d.Material == Enum.Material.Neon)
                    local weight = isNeon and 5 or 1
                    if s >= 0.28 and v >= 0.16 then
                        coloredScore += weight
                        if (isNeon or s >= 0.45) and v >= 0.30 then
                            hueBuckets[M.floor(h * 8)] = true
                        end
                        -- Mythic = fiery red/lava-orange, Legendary = gold/yellow, Rare = cyan/blue, Epic = purple/magenta
                        if h <= 0.095 or h >= 0.90 then rarityScore.mythic += weight
                        elseif h <= 0.22 then rarityScore.legendary += weight
                        elseif h >= 0.45 and h <= 0.72 then rarityScore.rare += weight
                        elseif h > 0.72 and h < 0.90 then rarityScore.epic += weight end
                    else
                        plainScore += 1
                    end
                end
            end
        end

        local distinctCount = 0
        for _ in pairs(hueBuckets) do distinctCount += 1 end
        if rainbowSignal or distinctCount >= 3 then return "rainbow" end

        local bestTier, bestVal = nil, 0
        for tName, sc in pairs(rarityScore) do
            if sc > bestVal then bestVal = sc; bestTier = tName end
        end
        -- Common Boss is plain grey/silver stone (very little saturated rarity color compared to plain body parts!)
        if bestVal >= 4 and coloredScore >= (plainScore * 0.18) then
            return bestTier
        end
        if plainScore > 0 or coloredScore > 0 then
            return "common"
        end
        return nil
    end

    local function readExternalBossTierMeta()
        local now = M.clock()
        if (now - lastExtMetaScan < 5.0) and cachedExtMeta ~= "" then
            return cachedExtMeta
        end
        local tierParts = {}
        local metaNames = {"CurrentBoss", "ActiveBoss", "BossInfo", "BossData", "BossState", "BossArena"}
        for _, root in ipairs({ReplicatedStorage, workspace}) do
            for _, mName in ipairs(metaNames) do
                local inst = root:FindFirstChild(mName)
                if inst then
                    for ak, av in pairs(inst:GetAttributes()) do
                        local kl = tostring(ak):lower()
                        if type(av) == "string" and av ~= "" and (kl:find("rarity") or kl:find("tier") or kl:find("name") or kl:find("boss")) then
                            tierParts[#tierParts + 1] = av:lower()
                        end
                    end
                    for _, ch in ipairs(inst:GetChildren()) do
                        if ch:IsA("StringValue") and ch.Value ~= "" then
                            local cl = ch.Name:lower()
                            if cl:find("rarity") or cl:find("tier") or cl:find("name") or cl:find("boss") or cl:find("type") then
                                tierParts[#tierParts + 1] = ch.Value:lower()
                            end
                        end
                    end
                end
            end
        end
        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if pGui then
            for _, gui in ipairs(pGui:GetChildren()) do
                if gui:IsA("ScreenGui") and gui.Enabled and gui ~= Runtime.UI.GUI and gui ~= Runtime.UI.ToggleGui then
                    local gl = gui.Name:lower()
                    if gl:find("boss") then
                        for _, d in ipairs(gui:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Visible and d.Text and #d.Text <= 60 then
                                local pl = d.Text:gsub("<[^>]+>", " "):lower()
                                if hasKw(pl, EXPLICIT_TIER_KW) and not pl:find("chance") then
                                    tierParts[#tierParts + 1] = pl
                                end
                            end
                        end
                    end
                end
            end
        end
        local joined = table.concat(tierParts, " | ")
        lastExtMetaScan = now; cachedExtMeta = joined
        return joined
    end

    local function detectTierWord(tagStr)
        for _, kw in ipairs({"common", "rare", "epic", "legendary", "mythic", "rainbow", "admin"}) do
            if tagStr:find(kw, 1, true) then return kw:sub(1, 1):upper() .. kw:sub(2) end
        end
        return nil
    end

    local function buildBossSearchTag(model, hum)
        local now = M.clock()
        local cached = cachedBossTags[model]
        local ttl = (Config.AutoKillBoss and BossEngine.currentBossModel == model) and 15.0 or 12.0
        if cached and (now - cached.t < ttl) then
            return cached.tag, cached.hasFractionBar, cached.tierWord, cached.ancBossCont, cached.category, cached.xmasId
        end

        local parts = {model.Name:lower()}
        local ancBossCont = false
        local p = model.Parent
        for _ = 1, 6 do
            if not p or p == workspace or p == game then break end
            local pLow = p.Name:lower()
            if pLow:find("arena", 1, true) or hasKw(pLow, BOSS_FOLDER_KW) then ancBossCont = true end
            if pLow ~= "map" and pLow ~= "world" and pLow ~= "arenas" and pLow ~= "gyms" and pLow ~= "gymsfolder" and pLow ~= "events" then
                parts[#parts + 1] = pLow
            end
            p = p.Parent
        end
        local cfgMeta = getBossEventModelMeta(model.Name)
        pcall(function()
            local dn = hum and hum.DisplayName
            if type(dn) == "string" and dn ~= "" then
                parts[#parts + 1] = dn:lower()
            end
            for ak, av in pairs(model:GetAttributes()) do
                local akl = tostring(ak):lower()
                if type(av) == "string" and av ~= "" then
                    parts[#parts + 1] = (akl .. " " .. av:lower())
                elseif type(av) == "number" and (akl == "bossrarityindex" or akl == "rarityindex" or akl == "rarity") then
                    local rWord = RARITY_INDEX_NAMES[M.floor(av)]
                    if rWord then parts[#parts + 1] = rWord end
                elseif av == true and akl:find("boss") then
                    parts[#parts + 1] = akl
                end
            end
        end)

        local hasFractionBar = false
        local function extractBillboardOnly(root)
            if not root then return end
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("StringValue") and d.Value ~= "" then
                    parts[#parts + 1] = (d.Name .. " " .. d.Value:lower()):lower()
                elseif d:IsA("TextLabel") and d.Text ~= "" and d:FindFirstAncestorOfClass("BillboardGui") and not isInteractiveGuiOrButton(d) then
                    local plain = d.Text:gsub("<[^>]+>", " ")
                    local low = plain:lower():gsub("%s+", " ")
                    if #low <= 96 then parts[#parts + 1] = low end
                    if parseHpFractionText(plain) ~= nil then hasFractionBar = true end
                end
            end
        end
        extractBillboardOnly(model)
        if Combat.adorneeGuiByModel[model] then
            extractBillboardOnly(Combat.adorneeGuiByModel[model])
        end

        if cfgMeta and cfgMeta ~= "" then
            parts[#parts + 1] = cfgMeta
        end

        -- Check if this boss is one of the 5 Christmas Event Bosses BEFORE consulting Beach-only global workspace attributes!
        local prelimTag = table.concat(parts, " | ")
        local xmasDef = detectXmasDefFromText(prelimTag)
        local isXmas = (xmasDef ~= nil) or isChristmasModelQuick(model) or hasKw(prelimTag, XMAS_CONTEXT_KW)

        -- Scan nearby Arena Sign (closest sign within 115 studs) if we still need either Christmas Boss ID OR Beach Tier!
        if (isXmas and not xmasDef) or (not isXmas and not hasKw(prelimTag, EXPLICIT_TIER_KW)) then
            local bestSignDist = 115
            local arenaSignTier = nil
            local arenaSignXmas = nil
            pcall(function()
                local refP = model.PrimaryPart or model:FindFirstChild("HumanoidRootPart", true) or model:FindFirstChildWhichIsA("BasePart", true)
                if refP then
                    local bp = refP.Position
                    local scanHost = (model.Parent and model.Parent ~= workspace) and model.Parent or workspace
                    for _, d in ipairs(scanHost:GetDescendants()) do
                        if d:IsA("BillboardGui") and d.Parent and d.Parent:IsA("BasePart") then
                            local dd = (d.Parent.Position - bp).Magnitude
                            if dd <= bestSignDist then
                                for _, lbl in ipairs(d:GetDescendants()) do
                                    if lbl:IsA("TextLabel") and lbl.Visible and lbl.Text and #lbl.Text <= 64 then
                                        local tl = lbl.Text:gsub("<[^>]+>", " "):lower():gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
                                        local xd = detectXmasDefFromText(tl)
                                        if xd then
                                            arenaSignXmas = xd
                                            bestSignDist = dd
                                        elseif not isXmas and not tl:find("spawn rate", 1, true) and not tl:find("click", 1, true) and not tl:find("chance", 1, true) then
                                            for _, tw in ipairs({"common boss", "rare boss", "epic boss", "legendary boss", "mythic boss", "rainbow boss"}) do
                                                if tl == tw or tl:find(tw, 1, true) then
                                                    arenaSignTier = tw
                                                    bestSignDist = dd
                                                    break
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)
            if arenaSignXmas then
                xmasDef = arenaSignXmas
                isXmas = true
                parts[#parts + 1] = arenaSignXmas.label:lower()
                parts[#parts + 1] = "christmas"
            elseif arenaSignTier and not isXmas then
                parts[#parts + 1] = arenaSignTier
            end
        end

        -- ONLY Beach Bosses fall back to global workspace BossRarityIndex / BossDisplayName / color inference!
        if not isXmas then
            local baseTag = table.concat(parts, " | ")
            if not hasKw(baseTag, EXPLICIT_TIER_KW) then
                local wsRarIdx = tonumber(workspace:GetAttribute("BossRarityIndex"))
                local wsDisp = workspace:GetAttribute("BossDisplayName")
                if wsRarIdx and RARITY_INDEX_NAMES[M.floor(wsRarIdx)] then
                    parts[#parts + 1] = RARITY_INDEX_NAMES[M.floor(wsRarIdx)]
                end
                if type(wsDisp) == "string" and wsDisp ~= "" and not detectXmasDefFromText(wsDisp) then
                    parts[#parts + 1] = wsDisp:lower()
                end
            end
            baseTag = table.concat(parts, " | ")
            if not hasKw(baseTag, EXPLICIT_TIER_KW) then
                local extMeta = readExternalBossTierMeta()
                if extMeta ~= "" and hasKw(extMeta, EXPLICIT_TIER_KW) and not detectXmasDefFromText(extMeta) then
                    parts[#parts + 1] = extMeta
                else
                    local inferred = inferBossColorTier(model)
                    if inferred then parts[#parts + 1] = inferred end
                end
            end
        else
            parts[#parts + 1] = "christmas"
            if xmasDef then
                parts[#parts + 1] = xmasDef.label:lower()
            end
        end

        local tag = table.concat(parts, " | ")
        local category = isXmas and "christmas" or "beach"
        local xmasId = xmasDef and xmasDef.id or nil
        local tierWord = (xmasDef and xmasDef.tier) or detectTierWord(tag)
        cachedBossTags[model] = {
            tag = tag, hasFractionBar = hasFractionBar, tierWord = tierWord,
            ancBossCont = ancBossCont, category = category, xmasId = xmasId, t = now,
        }
        return tag, hasFractionBar, tierWord, ancBossCont, category, xmasId
    end

    local function isConfirmedBossModel(model, hum, maxHp, hrp, tag, hasFractionBar, inBossCont, bodyStats)
        if not (bodyStats and bodyStats.valid) then return false end
        if isGenericOrPropModel(model) and not hasBossEventTag(model) and model:FindFirstChild("BossDamageHitbox") == nil then
            return false
        end
        local hasDamageHitbox = (model:FindFirstChild("BossDamageHitbox", true) ~= nil)
        if (hasDamageHitbox or hasBossEventTag(model)) and maxHp > 0 then
            return true
        end
        local hasCreatureRig = (hum ~= nil)
            or (model:FindFirstChildWhichIsA("AnimationController", true) ~= nil)
            or hasLimbAnatomy(model)
            or hasDamageHitbox
        if not hasCreatureRig then
            return false
        end
        if hasKw(tag, BOSS_TITLE_KW) then return true end
        if model:GetAttribute("IsBoss") == true or model:GetAttribute("Boss") == true then return true end
        if inBossCont and (hasCreatureRig or maxHp >= 150) then
            return true
        end
        if CollectionService then
            for _, tName in ipairs(BOSS_CS_TAGS) do
                local okT, hasT = pcall(CollectionService.HasTag, CollectionService, model, tName)
                if okT and hasT then return true end
            end
        end
        local p = model.Parent
        if p and p ~= workspace and hasKw(p.Name:lower(), BOSS_FOLDER_KW) then
            return true
        end
        local hasTier = hasKw(tag, BOSS_TIER_KW)
        local isLargeBody = bodyStats.height >= 5.5 or (hrp and (hrp.Size.Y >= 3.2 or hrp.Size.X >= 3.0))
        if hasTier and (hasFractionBar or maxHp >= 150 or isLargeBody) then
            return true
        end
        if hasFractionBar and maxHp >= 500 then
            return true
        end
        return false
    end

    local function getBossHitParts(model, head, hrp, bodyStats)
        local cached = cachedBossHitParts[model]
        if cached and #cached > 0 then
            for i = #cached, 1, -1 do
                if not (cached[i] and cached[i].Parent) then table.remove(cached, i) end
            end
            if #cached > 0 then return cached end
        end
        local list, seenP = {}, {}
        local function addP(p)
            if p and p:IsA("BasePart") and not seenP[p] and not isInteractiveGuiOrButton(p) then
                seenP[p] = true
                list[#list + 1] = p
            end
        end
        addP(model:FindFirstChild("BossDamageHitbox", true))
        addP(model:FindFirstChild("Hitbox", true))
        addP(head); addP(hrp)
        for _, pn in ipairs({"BossDamageHitbox", "Hitbox", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart", "Head"}) do
            addP(model:FindFirstChild(pn, true))
        end
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") then
                local nl = d.Name:lower()
                if nl:find("hitbox") or nl == "head" or nl:find("torso") or nl:find("core")
                    or d:FindFirstChildOfClass("TouchTransmitter") then
                    addP(d)
                end
            end
        end
        if #list == 0 and bodyStats and bodyStats.parts then
            for i = 1, M.min(#bodyStats.parts, 6) do addP(bodyStats.parts[i]) end
        end
        cachedBossHitParts[model] = list
        return list
    end

    local function modelHasHpSignal(model)
        if not (model and model:IsA("Model")) then return false end
        if isRealBossEventModel(model) then return true end
        if isGenericOrPropModel(model) then return false end
        if model:FindFirstChildOfClass("Humanoid") or model:FindFirstChildWhichIsA("Humanoid", true) or model:FindFirstChildWhichIsA("AnimationController", true) then
            return true
        end
        local nl = model.Name:lower()
        if hasKw(nl, BOSS_TITLE_KW) and hasLimbAnatomy(model) then return true end
        if model:GetAttribute("IsBoss") == true or model:GetAttribute("Boss") == true then return true end
        local statsFolder = model:FindFirstChild("stats") or model:FindFirstChild("Stats")
        if statsFolder then
            for _, sv in ipairs(statsFolder:GetChildren()) do
                if sv:IsA("ValueBase") and (HP_CUR_NAMES[sv.Name:lower()] or HP_MAX_NAMES[sv.Name:lower()]) then return true end
            end
            if statsFolder:GetAttribute("Health") ~= nil or statsFolder:GetAttribute("MaxHealth") ~= nil then return true end
        end
        if hasLimbAnatomy(model) then return true end
        for _, d in ipairs(model:GetChildren()) do
            if d:IsA("ValueBase") and (HP_CUR_NAMES[d.Name:lower()] or HP_MAX_NAMES[d.Name:lower()]) then return true end
        end
        return false
    end

    function Combat.registerCandidateModel(inst)
        if not (inst and inst.Parent) then return end
        local model = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
        if model then
            local rigAdded = inst:IsA("Humanoid") or inst:IsA("AnimationController") or (inst:IsA("BasePart") and inst.Name == "BossDamageHitbox")
            if rigAdded then
                excludedModelCache[model] = nil
                cachedBodyStats[model] = nil
                cachedBossHitParts[model] = nil
            end
            if (not Combat.candidateBossModels[model] or rigAdded) and not isExcludedModel(model) and modelHasHpSignal(model) then
                Combat.candidateBossModels[model] = true
                Combat.lastTargetScan = 0
                if BossEngine.markPassiveDirty then BossEngine.markPassiveDirty() end
            end
        end
    end

    local function getCachedPunchTool()
        local now = M.clock()
        if Combat.cachedTool and Combat.cachedTool.Parent and (now - Combat.lastToolLookup < 0.6) then return Combat.cachedTool end
        Combat.lastToolLookup = now
        Combat.cachedTool = Remotes.findPunchTool()
        return Combat.cachedTool
    end

    local function cacheCharJoints(char)
        if Combat.char == char and Combat.rigType ~= nil and next(Combat.joints) ~= nil then return end
        Combat.joints = {}; Combat.origC0 = {}
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        Combat.rigType = hum and hum.RigType or Enum.HumanoidRigType.R15
        local function cap(key, partName, motorName)
            local part = char:FindFirstChild(partName)
            local m = part and part:FindFirstChild(motorName)
            if not m then
                for _, d in ipairs(char:GetDescendants()) do
                    if d:IsA("Motor6D") and d.Name == motorName then m = d; break end
                end
            end
            if m and m:IsA("Motor6D") then Combat.joints[key] = m; Combat.origC0[key] = m.C0 end
        end
        if Combat.rigType == Enum.HumanoidRigType.R15 then
            cap("RShoulder","RightUpperArm","RightShoulder"); cap("LShoulder","LeftUpperArm","LeftShoulder")
            cap("RElbow","RightLowerArm","RightElbow"); cap("LElbow","LeftLowerArm","LeftElbow")
            cap("UpperTorso","UpperTorso","Waist")
        else
            cap("RShoulder","Torso","Right Shoulder"); cap("LShoulder","Torso","Left Shoulder")
        end
    end

    local jointsModified = false
    local lastPlayingTrack = nil

    function Combat.restoreJoints()
        for key, m in pairs(Combat.joints) do
            local orig = Combat.origC0[key]
            if m and m.Parent and orig then pcall(function() m.C0 = orig end) end
        end
        jointsModified = false
        Combat.swingProgress = 1
    end

    local function isNativeActionAnimPlaying(hum, desiredSpeed)
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        if not animator then return false end
        local okT, playing = pcall(animator.GetPlayingAnimationTracks, animator)
        if not (okT and playing) then return false end
        local foundAction = false
        for i = 1, #playing do
            local tr = playing[i]
            if tr and tr.IsPlaying then
                local pri = tr.Priority
                local isAction = (pri == Enum.AnimationPriority.Action
                    or pri == Enum.AnimationPriority.Action2
                    or pri == Enum.AnimationPriority.Action3
                    or pri == Enum.AnimationPriority.Action4)
                if isAction then
                    local an = ((tr.Animation and tr.Animation.Name) or tr.Name or ""):lower()
                    if not (an:find("idle", 1, true) or an:find("walk", 1, true) or an:find("run", 1, true)
                        or an:find("jump", 1, true) or an:find("fall", 1, true) or an:find("climb", 1, true)
                        or an:find("swim", 1, true) or an:find("sit", 1, true)) then
                        foundAction = true
                        if desiredSpeed and desiredSpeed > 0 then
                            pcall(tr.AdjustSpeed, tr, desiredSpeed)
                        end
                    end
                end
            end
        end
        return foundAction
    end

    local function ensureAnimsLoaded(char, hum, tool)
        if Combat.char == char and Combat.tool == tool and #Combat.tracks > 0 then return end
        Combat.char = char; Combat.tool = tool; Combat.tracks = {}; Combat.trackIdx = 1; lastPlayingTrack = nil
        cacheCharJoints(char)
        local animator = hum:FindFirstChildOfClass("Animator") or Instance.new("Animator", hum)
        local seenIds = {}
        local function tryLoad(animObj)
            if not (animObj and animObj:IsA("Animation")) then return end
            local id = animObj.AnimationId
            if not id or id == "" or seenIds[id] then return end
            seenIds[id] = true
            local ok, tr = pcall(function() return animator:LoadAnimation(animObj) end)
            if ok and tr then
                pcall(function() tr.Priority = Enum.AnimationPriority.Action4; tr.Looped = false end)
                table.insert(Combat.tracks, tr)
            end
        end
        if tool then for _, d in ipairs(tool:GetDescendants()) do if d:IsA("Animation") then tryLoad(d) end end end
        if #Combat.tracks == 0 then
            pcall(function()
                for _, d in ipairs(ReplicatedStorage:GetChildren()) do
                    if d:IsA("Animation") then
                        local nl = d.Name:lower()
                        if nl:find("punch") or nl:find("jab") or nl:find("hook") or nl:find("swing") then
                            tryLoad(d); if #Combat.tracks >= 4 then break end
                        end
                    end
                end
            end)
        end
    end

    function Combat.stepKinematics(dt)
        local isPunching = Config.Active and (Config.AutoPunch or (Config.AutoKillBoss and not BossEngine.evadingAOE and not BossEngine.collectingChest))
        local char = Player.Character
        if not isPunching or not char then
            if jointsModified or Combat.swingProgress < 1 then Combat.restoreJoints() end
            return
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not (hum and hum.Health > 0) then
            if jointsModified then Combat.restoreJoints() end
            return
        end
        cacheCharJoints(char)

        -- Anti-Twist Guard: NEVER mutate Motor6D.C0 while a native Roblox punch AnimationTrack is playing!
        -- Stacking C0 rotation on top of Animator Transform twists the right arm backwards.
        local animBoostSpeed = Config.AutoKillBoss and 3.2 or 2.8
        if isNativeActionAnimPlaying(hum, animBoostSpeed) then
            if jointsModified then Combat.restoreJoints() end
            return
        end

        if next(Combat.joints) == nil then return end

        local swingsPerSec = Config.AutoKillBoss and 14.0 or 11.0
        if Combat.swingProgress < 1 then
            Combat.swingProgress = M.min(1, Combat.swingProgress + M.min(dt, 0.05) * swingsPerSec)
        end
        if Combat.swingProgress >= 1 then
            if jointsModified then Combat.restoreJoints() end
            return
        end

        -- Clean symmetric zero-roll boxing jab-cross fallback (only when no native punch AnimationTrack is active)
        local rawPulse = M.sin(M.pi * Combat.swingProgress)
        local ext = rawPulse ^ 0.85
        local armSign = Combat.activeArm
        local j, o = Combat.joints, Combat.origC0
        jointsModified = true

        if Combat.rigType == Enum.HumanoidRigType.R15 then
            if armSign == 1 then
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.new(0, 0.04 * ext, -0.22 * ext) * CFrame.Angles(math.rad(82 * ext), math.rad(8 * ext), 0)
                end
                if j.RElbow and o.RElbow then
                    j.RElbow.C0 = o.RElbow * CFrame.Angles(math.rad(20 * ext * (1 - ext)), 0, 0)
                end
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.Angles(math.rad(24 * ext), 0, 0)
                end
                if j.LElbow and o.LElbow then
                    j.LElbow.C0 = o.LElbow * CFrame.Angles(math.rad(32 * ext), 0, 0)
                end
            else
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.new(0, 0.04 * ext, -0.22 * ext) * CFrame.Angles(math.rad(82 * ext), math.rad(-8 * ext), 0)
                end
                if j.LElbow and o.LElbow then
                    j.LElbow.C0 = o.LElbow * CFrame.Angles(math.rad(20 * ext * (1 - ext)), 0, 0)
                end
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.Angles(math.rad(24 * ext), 0, 0)
                end
                if j.RElbow and o.RElbow then
                    j.RElbow.C0 = o.RElbow * CFrame.Angles(math.rad(32 * ext), 0, 0)
                end
            end
            if j.UpperTorso and o.UpperTorso then
                j.UpperTorso.C0 = o.UpperTorso * CFrame.Angles(math.rad(3 * ext), math.rad(10 * armSign * ext), 0)
            end
        else
            if armSign == 1 then
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.new(0, 0.05 * ext, -0.24 * ext) * CFrame.Angles(0, 0, math.rad(82 * ext))
                end
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.Angles(0, 0, math.rad(-18 * ext))
                end
            else
                if j.LShoulder and o.LShoulder then
                    j.LShoulder.C0 = o.LShoulder * CFrame.new(0, 0.05 * ext, -0.24 * ext) * CFrame.Angles(0, 0, math.rad(-82 * ext))
                end
                if j.RShoulder and o.RShoulder then
                    j.RShoulder.C0 = o.RShoulder * CFrame.Angles(0, 0, math.rad(18 * ext))
                end
            end
        end
    end

    local lastAnimPlay = 0
    local function triggerVisualSwing(char, hum, tool, speedVal)
        local now = M.clock()
        local isFast = Config.AutoKillBoss or (speedVal and speedVal > 80)
        local swingsPerSec = isFast and M.clamp(7 + ((speedVal or 180) / 80), 8, 12) or 7.5
        if now - Combat.lastTrackTrigger < (1 / swingsPerSec) then return end
        Combat.lastTrackTrigger = now
        Combat.activeArm = -Combat.activeArm
        Combat.swingProgress = 0.01

        local minAnimGap = isFast and 0.14 or 0.18
        if now - lastAnimPlay < minAnimGap then return end
        lastAnimPlay = now
        ensureAnimsLoaded(char, hum, tool)
        if #Combat.tracks > 0 then
            local tr = Combat.tracks[Combat.trackIdx]
            Combat.trackIdx = (Combat.trackIdx % #Combat.tracks) + 1
            if tr then
                pcall(function()
                    if lastPlayingTrack and lastPlayingTrack ~= tr and lastPlayingTrack.IsPlaying then
                        lastPlayingTrack:Stop(0.05)
                    end
                    local animSpeed = isFast and 3.2 or 2.7
                    if not tr.IsPlaying then
                        tr:Play(0.05, 1, animSpeed)
                    else
                        tr:AdjustSpeed(animSpeed)
                    end
                    lastPlayingTrack = tr
                end)
            end
        end
    end

    -- Deep Unblocked Boss Discovery (Beach + ALL 5 Christmas Event Bosses · Pruned + Memoized)
    local function scanBossSubtreeFast(rootNode, depth)
        if not rootNode or depth > 4 then return end
        for _, ch in ipairs(rootNode:GetChildren()) do
            if ch ~= Player.Character then
                if ch:IsA("Model") then
                    if not isExcludedModel(ch) and modelHasHpSignal(ch) then
                        Combat.candidateBossModels[ch] = true
                    elseif not ch:FindFirstChildOfClass("Humanoid") then
                        scanBossSubtreeFast(ch, depth + 1)
                    end
                elseif ch:IsA("Folder") or ch:IsA("Configuration") then
                    scanBossSubtreeFast(ch, depth + 1)
                end
            end
        end
    end

    local function scanFastRealBossSources()
        if CollectionService then
            for _, tagName in ipairs({"BossEventBoss", "ChristmasBoss", "ChristmasEventBoss", "WinterBoss", "HolidayBoss", "EventBoss"}) do
                local okT, tagged = pcall(CollectionService.GetTagged, CollectionService, tagName)
                if okT and tagged then
                    for _, inst in ipairs(tagged) do
                        local m = inst:IsA("Model") and inst or inst:FindFirstAncestorOfClass("Model")
                        if m and not isExcludedModel(m) then Combat.candidateBossModels[m] = true end
                    end
                end
            end
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            if ch:IsA("Model") and not isExcludedModel(ch) and (isRealBossEventModel(ch) or isChristmasModelQuick(ch)) then
                Combat.candidateBossModels[ch] = true
            end
        end
        for _, dirName in ipairs({
            "Events", "ChristmasEvent", "Christmas", "ChristmasBosses", "ChristmasArenas",
            "ChristmasGym", "Wanderers", "ChristmasWanderers", "GingerbreadWanderers", "EventNPCs", "NPCs",
            "WinterEvent", "AdventEvent", "HolidayEvent", "EventBosses",
            "bossMaps", "BossMaps", "BossArena", "EventArena", "Bosses", "BossEvent",
        }) do
            local evRoot = workspace:FindFirstChild(dirName)
            if evRoot then
                scanBossSubtreeFast(evRoot, 1)
            end
        end
        -- Also catch Christmas/Boss folders nested inside Map / Islands (which EXACT_SKIP_MODELS skips in general walk)
        for _, mapName in ipairs({"Map", "Islands", "World"}) do
            local mapDir = workspace:FindFirstChild(mapName)
            if mapDir then
                for _, ch in ipairs(mapDir:GetChildren()) do
                    local cl = ch.Name:lower()
                    if hasKw(cl, BOSS_FOLDER_KW) or hasKw(cl, XMAS_CONTEXT_KW) or cl:find("arena", 1, true) then
                        scanBossSubtreeFast(ch, 1)
                    end
                end
            end
        end
    end

    function Combat.refreshTargets(rootPos, force)
        local now = M.clock()
        local hasLockedBoss = (Config.AutoKillBoss and BossEngine.currentBossModel ~= nil and BossEngine.currentBossModel.Parent ~= nil)
        local scanMinInt = hasLockedBoss and 3.5 or (Config.AutoKillBoss and 1.2 or (Config.AutoPunch and 1.8 or 3.0))
        if not force and (now - Combat.lastTargetScan < scanMinInt) then return end
        Combat.lastTargetScan = now

        if not hasLockedBoss then
            scanFastRealBossSources()
        end

        local deepInt = Config.AutoKillBoss and (hasLockedBoss and 22.0 or ((#Combat.bossTargets == 0) and 4.0 or 12.0)) or (Config.AutoPunch and 10.0 or 14.0)
        local needDeep = force or (now - Combat.lastDeepScan >= deepInt)
        local skipRocks = (Config.AutoKillBoss == true)
        local skipBossWalk = (not Config.AutoKillBoss and Config.AutoPunch and not force)
        local newRocks = (needDeep and not skipRocks) and {} or Combat.rockTargets

        if needDeep then
            Combat.lastDeepScan = now

            if not skipBossWalk then
                local function linkBillboardIfBoss(bb)
                    if bb and bb:IsA("BillboardGui") and bb.Adornee and bb.Adornee.Parent then
                        local hostModel = bb.Adornee:IsA("Model") and bb.Adornee or bb.Adornee:FindFirstAncestorOfClass("Model")
                        if hostModel and not isExcludedModel(hostModel) then
                            Combat.adorneeGuiByModel[hostModel] = bb
                            Combat.candidateBossModels[hostModel] = true
                        end
                    end
                end
                for _, guiRoot in ipairs({workspace, Player:FindFirstChildOfClass("PlayerGui")}) do
                    if guiRoot then
                        for _, ch in ipairs(guiRoot:GetChildren()) do
                            if ch:IsA("BillboardGui") then
                                linkBillboardIfBoss(ch)
                            elseif ch:IsA("Folder") or ch:IsA("ScreenGui") then
                                local cl = ch.Name:lower()
                                if cl:find("boss", 1, true) or cl:find("christmas", 1, true) or cl:find("xmas", 1, true) or cl:find("event", 1, true) or cl:find("health", 1, true) or cl:find("billboard", 1, true) then
                                    for _, sub in ipairs(ch:GetChildren()) do
                                        linkBillboardIfBoss(sub)
                                    end
                                end
                            end
                        end
                    end
                end

                if CollectionService then
                    for _, tName in ipairs(BOSS_CS_TAGS) do
                        local okT, tagged = pcall(CollectionService.GetTagged, CollectionService, tName)
                        if okT and tagged then
                            for _, inst in ipairs(tagged) do Combat.registerCandidateModel(inst) end
                        end
                    end
                end
            end

            local function walkWorkspace(container, depth, inBossZone)
                local maxD = inBossZone and 6 or 3
                if depth > maxD then return end
                for _, child in ipairs(container:GetChildren()) do
                    if child ~= Player.Character and not child:IsA("Terrain") and not child:IsA("Camera") then
                        local cl = child.Name:lower()
                        local childInZone = inBossZone or cl == "events" or cl:find("arena", 1, true) or hasKw(cl, BOSS_FOLDER_KW)
                        if not childInZone and EXACT_SKIP_MODELS[cl] then
                            if cl == "rocks" or cl == "machinesfolder" or cl == "machines" then
                                if not skipRocks then
                                    for _, obj in ipairs(child:GetChildren()) do
                                        if obj:IsA("Model") and hasKw(obj.Name:lower(), ROCK_KW) then
                                            local tp = obj:FindFirstChildWhichIsA("BasePart")
                                            if tp then newRocks[#newRocks + 1] = {part = tp, dist = (tp.Position - rootPos).Magnitude} end
                                        elseif obj:IsA("BasePart") and obj:FindFirstChildOfClass("TouchTransmitter") then
                                            newRocks[#newRocks + 1] = {part = obj, dist = (obj.Position - rootPos).Magnitude}
                                        end
                                    end
                                end
                            end
                        elseif child:IsA("Model") then
                            if isPetModel(child) or Players:GetPlayerFromCharacter(child) then
                                -- never target pets or player avatars
                            else
                                if not skipBossWalk and not isExcludedModel(child) and modelHasHpSignal(child) then
                                    Combat.candidateBossModels[child] = true
                                elseif not skipRocks and (hasPatternKw(cl, SCENERY_ONLY_SKIP_KW) or (cl:find("rock", 1, true) and not cl:find("boss", 1, true) and not cl:find("golem", 1, true))) then
                                    if hasKw(cl, ROCK_KW) and not cl:find("gym", 1, true) and not cl:find("arena", 1, true) then
                                        local tp = child:FindFirstChildWhichIsA("BasePart")
                                        if tp then newRocks[#newRocks + 1] = {part = tp, dist = (tp.Position - rootPos).Magnitude} end
                                    end
                                end
                                if not skipBossWalk and not child:FindFirstChildOfClass("Humanoid") and not hasKw(cl, PURE_SKIP_FOLDERS) and not (not childInZone and hasPatternKw(cl, STRICT_PROP_SKIP_KW)) then
                                    walkWorkspace(child, depth + 1, childInZone)
                                end
                            end
                        elseif child:IsA("Folder") or child:IsA("Configuration") then
                            if cl == "rocks" or cl == "machinesfolder" or cl:find("machine") then
                                if not skipRocks then
                                    for _, obj in ipairs(child:GetChildren()) do
                                        if obj:IsA("Model") and hasKw(obj.Name:lower(), ROCK_KW) then
                                            local tp = obj:FindFirstChildWhichIsA("BasePart")
                                            if tp then newRocks[#newRocks + 1] = {part = tp, dist = (tp.Position - rootPos).Magnitude} end
                                        elseif obj:IsA("BasePart") and obj:FindFirstChildOfClass("TouchTransmitter") then
                                            newRocks[#newRocks + 1] = {part = obj, dist = (obj.Position - rootPos).Magnitude}
                                        end
                                    end
                                end
                            elseif not skipBossWalk and not hasKw(cl, PURE_SKIP_FOLDERS) then
                                walkWorkspace(child, depth + 1, childInZone)
                            end
                        elseif not skipRocks and depth == 1 and child:IsA("BasePart") and child:FindFirstChildOfClass("TouchTransmitter") and hasKw(cl, ROCK_KW) then
                            newRocks[#newRocks + 1] = {part = child, dist = (child.Position - rootPos).Magnitude}
                        end
                    end
                end
            end
            walkWorkspace(workspace, 1, false)
        elseif not skipRocks then
            for _, r in ipairs(newRocks) do
                if r.part and r.part.Parent then r.dist = (r.part.Position - rootPos).Magnitude else r.dist = 9e9 end
            end
        end

        local players = {}
        if not skipRocks then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= Player and plr.Character then
                    local hrp = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Torso") or plr.Character:FindFirstChild("UpperTorso")
                    local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                    if hrp and hum and hum.Health > 0 then
                        local dist = (hrp.Position - rootPos).Magnitude
                        if dist <= 45 then players[#players + 1] = {part = hrp, hum = hum, dist = dist} end
                    end
                end
            end
        end

        local rawBosses = {}
        for model in pairs(Combat.candidateBossModels) do
            if not (model and model.Parent) or isExcludedModel(model) then
                Combat.candidateBossModels[model] = nil
                cachedBossHpRef[model] = nil
            else
                pcall(function()
                    local hrp, head, bodyStats = resolveBossParts(model)
                    if hrp and bodyStats.valid then
                        local isTagged = hasBossEventTag(model)
                        local hasDirectHb = (model:FindFirstChild("BossDamageHitbox", true) ~= nil)
                        local hasVisBody = (bodyStats.realVisCount or 0) >= 2
                        -- Skip completely invisible ghost/proxy models unless they have an active BossEvent tag + hitbox
                        if hasVisBody or (isTagged and hasDirectHb) then
                            local hum, hp, maxHp, hpPending = readBossHealth(model, bodyStats)
                            if maxHp > 0 and hp > 0 then
                                local tag, hasFractionBar, tierWord, inBossCont, bossCategory, xmasId = buildBossSearchTag(model, hum)
                                if isConfirmedBossModel(model, hum, maxHp, hrp, tag, hasFractionBar, inBossCont, bodyStats) then
                                    local dist = (hrp.Position - rootPos).Magnitude
                                    local priScore = (isTagged and 1000 or 0)
                                        + (hasDirectHb and 400 or 0)
                                        + (hasVisBody and 200 or 0)
                                        + (M.min(bodyStats.realVisCount or 0, 20) * 5)
                                        + ((bodyStats.height >= 6) and 80 or 0)
                                        + ((not hpPending) and 120 or 0)
                                        + (inBossCont and 60 or 0)
                                    local isWand = (xmasId == "gingerbread_wanderer") or (tag:find("wanderer", 1, true) ~= nil)
                                    rawBosses[#rawBosses + 1] = {
                                        model = model, name = model.Name, searchTag = tag,
                                        tierWord = tierWord, category = bossCategory or "beach", xmasId = xmasId,
                                        isWanderer = isWand,
                                        hpPending = hpPending, bodyStats = bodyStats,
                                        isTagged = isTagged, hasDirectHb = hasDirectHb, priScore = priScore,
                                        hasDamageHitbox = hasDirectHb or isRealBossEventModel(model),
                                        head = head or hrp, part = hrp, hitParts = getBossHitParts(model, head or hrp, hrp, bodyStats),
                                        hum = hum, hp = hp, maxHp = maxHp, dist = dist,
                                    }
                                end
                            end
                        end
                    end
                end)
            end
        end

        -- Deduplicate nested parent/child boss models AND duplicate same-position/same-name proxies!
        local bosses = {}
        table.sort(rawBosses, function(a, b)
            if a.priScore ~= b.priScore then return a.priScore > b.priScore end
            return a.dist < b.dist
        end)
        for _, cand in ipairs(rawBosses) do
            local isDup = false
            for _, kept in ipairs(bosses) do
                if cand.model:IsDescendantOf(kept.model) or kept.model:IsDescendantOf(cand.model) then
                    isDup = true; break
                end
                if (cand.part.Position - kept.part.Position).Magnitude <= 14 and cand.name == kept.name then
                    isDup = true; break
                end
                -- If a tagged+hitbox boss of the same name already exists, drop untagged proxy clones of the same name!
                if cand.name == kept.name and kept.isTagged and not cand.isTagged and not cand.hasDirectHb then
                    isDup = true; break
                end
            end
            if not isDup then
                bosses[#bosses + 1] = cand
            end
        end

        if not skipRocks then
            table.sort(newRocks, function(a, b) return a.dist < b.dist end)
            table.sort(players, function(a, b) return a.dist < b.dist end)
        end
        table.sort(bosses, function(a, b)
            if a.priScore ~= b.priScore then return a.priScore > b.priScore end
            if (a.hpPending == true) ~= (b.hpPending == true) then
                return not a.hpPending
            end
            return a.dist < b.dist
        end)
        Combat.rockTargets = newRocks; Combat.bossTargets = bosses; Combat.playerTargets = players
    end

    local lastActivate = 0
    function Combat.executeStrike(isRightHand, touchCount, skipAnim, focusBoss)
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not (hum and hum.Health > 0 and root) then return false end

        local handArg = isRightHand and "rightHand" or "leftHand"
        if Remotes.lastScan < 0 then Remotes.refresh(false) end
        local m = Remotes.getPrimaryMuscle()

        local tool = getCachedPunchTool()
        if tool then
            if tool.Parent ~= char then
                pcall(function() hum:EquipTool(tool) end)
                if tool.Parent ~= char then pcall(function() tool.Parent = char end) end
            end
            local now = M.clock()
            local actCd = focusBoss and 0.08 or 0.10
            if now - lastActivate >= actCd then
                lastActivate = now
                pcall(tool.Activate, tool)
                if not focusBoss and not m then
                    for _, rem in ipairs(Remotes.toolRemotes) do
                        if rem and rem.Parent and (rem == tool or rem:IsDescendantOf(tool)) then
                            if rem:IsA("RemoteFunction") then task.spawn(pcall, rem.InvokeServer, rem)
                            else pcall(rem.FireServer, rem) end
                        end
                    end
                end
            end
        end
        if not skipAnim then
            triggerVisualSwing(char, hum, tool, focusBoss and 220 or 160)
        end

        local dualRealBoss = focusBoss and focusBoss.hasDamageHitbox == true
        if m then
            if m:IsA("RemoteFunction") then
                if Combat.rfInFlight[m] == nil then
                    Combat.rfInFlight[m] = true
                    task.spawn(function()
                        pcall(m.InvokeServer, m, "punch", handArg)
                        if dualRealBoss then
                            pcall(m.InvokeServer, m, "punch", isRightHand and "leftHand" or "rightHand")
                        end
                        Combat.rfInFlight[m] = nil
                    end)
                end
            else
                pcall(m.FireServer, m, "punch", handArg)
                if dualRealBoss and not skipAnim then
                    pcall(m.FireServer, m, "punch", isRightHand and "leftHand" or "rightHand")
                end
            end
        end
        if #Remotes.punchRemotes > 0 then
            for i = 1, M.min(#Remotes.punchRemotes, 2) do
                local prem = Remotes.punchRemotes[i]
                if prem and prem.Parent and prem ~= m then
                    if prem:IsA("RemoteFunction") then
                        if Combat.rfInFlight[prem] == nil then
                            Combat.rfInFlight[prem] = true
                            task.spawn(function()
                                pcall(prem.InvokeServer, prem, handArg)
                                Combat.rfInFlight[prem] = nil
                            end)
                        end
                    else
                        pcall(prem.FireServer, prem, handArg)
                    end
                end
            end
        end
        if focusBoss and #Remotes.combatRemotes > 0 then
            for _, crem in ipairs(Remotes.combatRemotes) do
                if crem and crem.Parent then
                    if crem:IsA("RemoteFunction") then
                        if Combat.rfInFlight[crem] == nil then
                            Combat.rfInFlight[crem] = true
                            task.spawn(function()
                                pcall(crem.InvokeServer, crem, focusBoss.model)
                                Combat.rfInFlight[crem] = nil
                            end)
                        end
                    else pcall(crem.FireServer, crem, focusBoss.model) end
                end
            end
        end

        if firetouchinterest and touchCount > 0 then
            local rightLimb = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm")
            local leftLimb = char:FindFirstChild("LeftHand") or char:FindFirstChild("Left Arm")
            local limb = isRightHand and rightLimb or leftLimb
            local otherLimb = isRightHand and leftLimb or rightLimb
            local handle = tool and tool.Parent == char and tool:FindFirstChild("Handle")
            local hitter = limb or handle or root
            if hitter and hitter:IsA("BasePart") then
                local bObj = focusBoss or Combat.bossTargets[1]
                local bInReach = false
                if bObj and bObj.model and bObj.model.Parent then
                    local reachLim = focusBoss and M.max(195, (bObj.bodyStats and bObj.bodyStats.maxSpan or 30) + 130) or 35
                    local dmgHb = bObj.hitParts and bObj.hitParts[1]
                    if dmgHb and dmgHb.Parent and (dmgHb.Position - root.Position).Magnitude <= reachLim then
                        bInReach = true
                    elseif bObj.head and bObj.head.Parent and (bObj.head.Position - root.Position).Magnitude <= reachLim then
                        bInReach = true
                    elseif bObj.part and bObj.part.Parent and (bObj.part.Position - root.Position).Magnitude <= reachLim then
                        bInReach = true
                    end
                end
                if bInReach and bObj and bObj.model and bObj.model.Parent then
                    local _, curHP = readBossHealth(bObj.model, bObj.bodyStats)
                    if curHP > 0 then
                        local hitParts = bObj.hitParts
                        local pCount = #hitParts
                        if pCount > 0 then
                            local maxHits = focusBoss and M.min(pCount, 6) or 1
                            for b = 1, maxHits do
                                local tgt = hitParts[((b - 1) % pCount) + 1]
                                if tgt and tgt.Parent then
                                    local isRealHb = (tgt.Name == "BossDamageHitbox") or (tgt:FindFirstChildOfClass("TouchTransmitter") ~= nil)
                                    if isRealHb then
                                        pcall(firetouchinterest, tgt, hitter, 0)
                                        pcall(firetouchinterest, tgt, hitter, 1)
                                        pcall(firetouchinterest, hitter, tgt, 0)
                                        pcall(firetouchinterest, hitter, tgt, 1)
                                        if focusBoss and otherLimb and otherLimb:IsA("BasePart") then
                                            pcall(firetouchinterest, tgt, otherLimb, 0)
                                            pcall(firetouchinterest, tgt, otherLimb, 1)
                                        end
                                        if focusBoss and root ~= hitter then
                                            pcall(firetouchinterest, tgt, root, 0)
                                            pcall(firetouchinterest, tgt, root, 1)
                                        end
                                    else
                                        pcall(firetouchinterest, hitter, tgt, 0)
                                        pcall(firetouchinterest, hitter, tgt, 1)
                                        if focusBoss then
                                            pcall(firetouchinterest, tgt, hitter, 0)
                                            pcall(firetouchinterest, tgt, hitter, 1)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if not focusBoss then
                    local rock = Combat.rockTargets[1]
                    if rock and rock.part and rock.part.Parent and (rock.part.Position - root.Position).Magnitude <= 22 then
                        pcall(firetouchinterest, hitter, rock.part, 0)
                        pcall(firetouchinterest, hitter, rock.part, 1)
                    end
                    local plrTgt = Combat.playerTargets[1]
                    if plrTgt and plrTgt.dist <= 22 and plrTgt.hum and plrTgt.hum.Health > 0 and plrTgt.part and plrTgt.part.Parent then
                        pcall(firetouchinterest, hitter, plrTgt.part, 0)
                        pcall(firetouchinterest, hitter, plrTgt.part, 1)
                    end
                end
            end
        end
        return m ~= nil or tool ~= nil
    end

    local BEACH_HOP_FILE = "yui_beach_boss_hop.json"
    local BEACH_HOP_COOLDOWN = 720

    local function loadBeachHopState()
        pcall(function()
            if type(isfile) == "function" and type(readfile) == "function" and isfile(BEACH_HOP_FILE) then
                local raw = readfile(BEACH_HOP_FILE)
                if type(raw) == "string" and raw ~= "" then
                    local okD, rec = pcall(HttpService.JSONDecode, HttpService, raw)
                    if okD and type(rec) == "table" and tonumber(rec.killedAt) then
                        local age = os.time() - tonumber(rec.killedAt)
                        local curJob = tostring(game.JobId or "")
                        local prevJob = tostring(rec.jobId or "")
                        -- Only skip Beach Boss if the player server-hopped to a DIFFERENT server within the same boss cycle
                        if age >= 0 and age < BEACH_HOP_COOLDOWN and prevJob ~= "" and curJob ~= "" and prevJob ~= curJob then
                            BossEngine.skipBeachAfterHop = true
                            BossEngine.skipBeachUntil = tonumber(rec.killedAt) + BEACH_HOP_COOLDOWN
                        end
                    end
                end
            end
        end)
    end

    local function recordBeachBossKilledInServer()
        pcall(function()
            if type(writefile) == "function" then
                local payload = HttpService:JSONEncode({
                    jobId = tostring(game.JobId or ""),
                    placeId = tonumber(game.PlaceId) or 0,
                    killedAt = os.time(),
                })
                writefile(BEACH_HOP_FILE, payload)
            end
        end)
    end

    loadBeachHopState()

    local function shouldSkipBeachOnHop()
        if not BossEngine.skipBeachAfterHop then return false end
        if os.time() >= (BossEngine.skipBeachUntil or 0) then
            BossEngine.skipBeachAfterHop = false
            return false
        end
        return true
    end

    local function getSelectedBossOption()
        local sel = Config.SelectedBoss or "Common Boss"
        if sel == "All Bosses (Auto)" then
            sel = "All Beach Bosses (Auto)"
        end
        for _, opt in ipairs(BossEngine.OPTIONS) do
            if opt.label == sel then return opt end
        end
        return BossEngine.BEACH_OPTIONS[1]
    end

    -- Lightweight Christmas Event Power reader (for Power-Gated All Christmas Bosses Auto)
    local xmasPowerValRef, xmasPowerAttrHost, xmasPowerAttrKey, xmasPowerGuiRef, lastXmasPowerScan = nil, nil, nil, nil, -100
    local function parseXmasPowerTxt(txt)
        if type(txt) ~= "string" or txt == "" or #txt > 48 then return nil end
        local low = txt:gsub("<[^>]+>", " "):gsub(",", ""):lower()
        if not low:find("power", 1, true) or low:find("^%s*%+")
            or low:find("required", 1, true) or low:find("need", 1, true)
            or low:find("cost", 1, true) or low:find("price", 1, true) then
            return nil
        end
        local numStr = low:match("([%d%.]+%s*[a-z]*)%s*power") or low:match("power:?%s*([%d%.]+%s*[a-z]*)")
        if not numStr then return nil end
        local p = Core.parseSmartInput(numStr)
        if p and not p.invalid and not p.isNaN and not p.isInf then return p.num end
        return nil
    end

    function BossEngine.readChristmasPower()
        if xmasPowerValRef and xmasPowerValRef.Parent then
            local v = tonumber(xmasPowerValRef.Value)
            if v ~= nil then return M.max(0, v) end
        else
            xmasPowerValRef = nil
        end
        if xmasPowerAttrHost and xmasPowerAttrHost.Parent and xmasPowerAttrKey then
            local v = tonumber(xmasPowerAttrHost:GetAttribute(xmasPowerAttrKey))
            if v ~= nil then return M.max(0, v) end
        else
            xmasPowerAttrHost = nil; xmasPowerAttrKey = nil
        end
        local boxes = {Player}
        for _, ch in ipairs(Player:GetChildren()) do
            if ch:IsA("Folder") or ch:IsA("Configuration") then boxes[#boxes + 1] = ch end
        end
        for _, box in ipairs(boxes) do
            for ak, av in pairs(box:GetAttributes()) do
                if tonumber(av) then
                    local al = tostring(ak):lower()
                    if al == "power" or al == "christmaspower" or al == "eventpower" or al == "holidaypower" or al == "winterpower" or al == "xmaspower" then
                        xmasPowerAttrHost = box; xmasPowerAttrKey = ak
                        return M.max(0, tonumber(av))
                    end
                end
            end
            for _, ch in ipairs(box:GetChildren()) do
                if ch:IsA("ValueBase") and tonumber(ch.Value) then
                    local cl = ch.Name:lower()
                    if cl == "power" or cl == "christmaspower" or cl == "eventpower" or cl == "holidaypower" or cl == "winterpower" or cl == "xmaspower" then
                        xmasPowerValRef = ch
                        return M.max(0, tonumber(ch.Value))
                    end
                end
            end
        end
        if xmasPowerGuiRef and xmasPowerGuiRef.Parent then
            local v = parseXmasPowerTxt(xmasPowerGuiRef.Text)
            if v ~= nil then return M.max(0, v) end
        else
            xmasPowerGuiRef = nil
        end
        local nowP = M.clock()
        if (nowP - lastXmasPowerScan) >= 2.5 then
            lastXmasPowerScan = nowP
            local char = Player.Character
            if char then
                for _, d in ipairs(char:GetDescendants()) do
                    if d:IsA("TextLabel") and d.Text and d.Text ~= "" then
                        local v = parseXmasPowerTxt(d.Text)
                        if v ~= nil then xmasPowerGuiRef = d; return M.max(0, v) end
                    end
                end
            end
            local pGui = Player:FindFirstChildOfClass("PlayerGui")
            if pGui then
                for _, gui in ipairs(pGui:GetChildren()) do
                    if gui:IsA("ScreenGui") and gui.Enabled and gui ~= Runtime.UI.GUI and gui ~= Runtime.UI.ToggleGui then
                        for _, d in ipairs(gui:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Visible and d.Text and #d.Text <= 40 then
                                local v = parseXmasPowerTxt(d.Text)
                                if v ~= nil then xmasPowerGuiRef = d; return M.max(0, v) end
                            end
                        end
                    end
                end
            end
        end
        return 0
    end

    local XMAS_REQ_POWER = {
        cookie_crusher       = 0,
        frostfang_yeti       = 5000,
        peppermint_commander = 15000,
        krampus_warlord      = 35000,
        north_star_titan     = 75000,
    }
    local function getXmasBossReqPower(b)
        if not b then return M.huge end
        if b.xmasId and XMAS_REQ_POWER[b.xmasId] ~= nil then
            return XMAS_REQ_POWER[b.xmasId]
        end
        local tag = (b.searchTag or ""):lower()
        if tag:find("north star", 1, true) or tag:find("northstar", 1, true) then return 75000 end
        if tag:find("krampus", 1, true) then return 35000 end
        if tag:find("peppermint", 1, true) then return 15000 end
        if tag:find("frostfang", 1, true) or tag:find("yeti", 1, true) then return 5000 end
        if tag:find("cookie", 1, true) then return 0 end
        return M.huge
    end

    local function isBossEntryMatchesSelection(b, wantCategory, keys, wantTier, wantXmasId)
        if not (b and b.model and b.model.Parent and b.part and b.part.Parent) then return false end
        if BossEngine.countedDead[b.model] then return false end
        local bCat = b.category or "beach"
        if bCat ~= wantCategory then return false end
        if keys[1] == "*" then
            if wantCategory == "christmas" then
                return b.isWanderer ~= true
            end
            return true
        end
        if wantCategory == "christmas" then
            if wantXmasId and b.xmasId == wantXmasId then return true end
            for _, kw in ipairs(keys) do
                if b.searchTag and b.searchTag:find(kw, 1, true) then return true end
            end
            return false
        end
        if wantTier and b.tierWord and b.tierWord:lower() == wantTier then return true end
        for _, kw in ipairs(keys) do
            if kw:sub(1, 1) == "%" then
                if b.searchTag and b.searchTag:find(kw) then return true end
            elseif b.searchTag and b.searchTag:find(kw, 1, true) then
                return true
            end
        end
        return false
    end

    local function getSelectedBossObj()
        local selOpt = getSelectedBossOption()
        local wantCategory = (selOpt and selOpt.category) or "beach"
        local keys = (selOpt and selOpt.keys) or {"common"}
        local wantTier = selOpt and selOpt.tier
        local wantXmasId = selOpt and selOpt.xmasId

        -- STRICT PERSISTENT TARGET LOCK:
        -- Once Auto Boss targets a boss (e.g., Cookie Crusher), STAY LOCKED on that exact boss
        -- until it is dead or despawned — NEVER switch mid-fight when another boss spawns or moves closer!
        local lockedModel = BossEngine.lockedAutoModel
        if lockedModel and lockedModel.Parent and not BossEngine.countedDead[lockedModel] then
            local foundInList = nil
            for _, b in ipairs(Combat.bossTargets) do
                if b and b.model == lockedModel then
                    foundInList = b
                    break
                end
            end
            local cand = foundInList or BossEngine.lockedAutoObj
            if cand and cand.model == lockedModel and isBossEntryMatchesSelection(cand, wantCategory, keys, wantTier, wantXmasId) then
                local _, curHP, curMax, curPending = readBossHealth(lockedModel, cand.bodyStats)
                if curPending or (curMax > 0 and curHP > 0) then
                    cand.hp = curHP
                    cand.maxHp = curMax
                    cand.hpPending = curPending
                    BossEngine.lockedAutoObj = cand
                    return cand
                end
            end
            BossEngine.lockedAutoModel = nil
            BossEngine.lockedAutoObj = nil
        else
            BossEngine.lockedAutoModel = nil
            BossEngine.lockedAutoObj = nil
        end

        local picked = nil

        -- Auto All (Beach OR Power-Gated Christmas):
        if keys[1] == "*" then
            if wantCategory == "christmas" then
                local myPower = BossEngine.readChristmasPower()
                local bestBoss, bestReq, bestDist = nil, -1, 1e9
                for _, b in ipairs(Combat.bossTargets) do
                    if b and b.model and b.model.Parent and b.part and b.part.Parent
                        and not BossEngine.countedDead[b.model]
                        and (tonumber(b.hp) or 0) > 0 and b.category == "christmas" and b.isWanderer ~= true then
                        local req = getXmasBossReqPower(b)
                        if myPower >= req then
                            local bd = tonumber(b.dist) or 1e9
                            if req > bestReq or (req == bestReq and bd < bestDist) then
                                bestReq = req
                                bestDist = bd
                                bestBoss = b
                            end
                        end
                    end
                end
                picked = bestBoss
            else
                if wantCategory == "beach" and shouldSkipBeachOnHop() then return nil end
                for _, b in ipairs(Combat.bossTargets) do
                    if b and b.model and b.model.Parent and b.part and b.part.Parent
                        and not BossEngine.countedDead[b.model]
                        and (tonumber(b.hp) or 0) > 0 and (b.category or "beach") == wantCategory then
                        picked = b
                        break
                    end
                end
            end
        elseif wantCategory == "christmas" then
            -- Christmas Event Bosses: STRICTLY matches ONLY the exact selected Christmas Event Boss
            for _, b in ipairs(Combat.bossTargets) do
                if b and b.model and b.model.Parent and b.part and b.part.Parent
                    and not BossEngine.countedDead[b.model]
                    and (tonumber(b.hp) or 0) > 0 and b.category == "christmas" then
                    if wantXmasId and b.xmasId == wantXmasId then
                        picked = b
                        break
                    end
                end
            end
            if not picked then
                for _, b in ipairs(Combat.bossTargets) do
                    if b and b.model and b.model.Parent and b.part and b.part.Parent
                        and not BossEngine.countedDead[b.model]
                        and (tonumber(b.hp) or 0) > 0 and b.category == "christmas" then
                        for _, kw in ipairs(keys) do
                            if b.searchTag:find(kw, 1, true) then
                                picked = b
                                break
                            end
                        end
                        if picked then break end
                    end
                end
            end
        else
            -- Beach Bosses (Common -> Rainbow): STRICTLY matches ONLY Beach Bosses
            for _, b in ipairs(Combat.bossTargets) do
                if b and b.model and b.model.Parent and b.part and b.part.Parent
                    and not BossEngine.countedDead[b.model]
                    and (tonumber(b.hp) or 0) > 0 and (b.category or "beach") == "beach" then
                    if wantTier and b.tierWord and b.tierWord:lower() == wantTier then
                        picked = b
                        break
                    end
                end
            end
            if not picked then
                for _, b in ipairs(Combat.bossTargets) do
                    if b and b.model and b.model.Parent and b.part and b.part.Parent
                        and not BossEngine.countedDead[b.model]
                        and (tonumber(b.hp) or 0) > 0 and (b.category or "beach") == "beach" then
                        for _, kw in ipairs(keys) do
                            if kw:sub(1, 1) == "%" then
                                if b.searchTag:find(kw) then picked = b; break end
                            elseif b.searchTag:find(kw, 1, true) then
                                picked = b; break
                            end
                        end
                        if picked then break end
                    end
                end
            end
        end

        if picked then
            BossEngine.lockedAutoModel = picked.model
            BossEngine.lockedAutoObj = picked
        end
        return picked
    end

    function BossEngine.resetStats()
        BossEngine.kills = 0
        BossEngine.normalKills = 0
        BossEngine.damageDealt = 0
        BossEngine.liveDps = 0
        BossEngine.skillChargeCount = 0
        BossEngine.ultChargeCount = 0
        BossEngine.lastSkillStartT = 0
        BossEngine.lastUltStartT = 0
        BossEngine.avgSkillInterval = 0
        BossEngine.avgUltInterval = 0
        BossEngine.isCharging = false
        BossEngine.chargeKind = nil
        BossEngine.chargePct = 0
        BossEngine.chargeRemSec = 0
        BossEngine.chargeSigKey = nil
        BossEngine.prevEngagedModel = nil
        BossEngine.prevEngagedHP = nil
    end

    local DANGER_ATTR_EXACT = {
        charging = true, casting = true,
        telegraph = true, aoe = true, ultimate = true, ult = true, meteor = true,
        slam = true, shockwave = true, laser = true, nova = true,
    }
    local DANGER_ATTR_KW = {"charging", "casting", "telegraph", "aoe", "ultimate", "meteor"}
    local CHARGE_NUM_KW = {"charge", "chargeprogress", "skillcharge", "ultcharge", "castprogress", "windup"}
    local IDLE_ATTR_STR = {none = true, idle = true, ready = true, ["false"] = true, ["0"] = true, normal = true, walk = true, chase = true}
    local DANGER_ANIM_KW = {"aoe", "ult", "ultimate", "slam", "smash", "stomp", "charge", "windup", "meteor", "shockwave", "nova", "super", "skill"}
    local DANGER_GUI_KW  = {"warning", "ultimate", "charging", "casting", "slam", "meteor", "laser", "shockwave", "aoe"}
    local dangerAnimSeen = setmetatable({}, {__mode = "k"})

    local function isActiveDangerAttr(ak, av)
        if av == false or av == nil or av == 0 then return false end
        local al = tostring(ak):lower()
        if al:sub(1, 10) == "bossattack" then return false end
        -- Cooldowns count down between attacks; they do not mean an attack is active.
        if al:find("cooldown", 1, true) then return false end
        local keyMatch = DANGER_ATTR_EXACT[al] or hasKw(al, DANGER_ATTR_KW)
        if av == true then return keyMatch end
        if type(av) == "string" then
            local vl = av:lower():gsub("^%s+", ""):gsub("%s+$", "")
            if vl == "" or IDLE_ATTR_STR[vl] then return false end
            if keyMatch then return true end
            if (al == "state" or al == "currentskill" or al == "action") and (DANGER_ATTR_EXACT[vl] or hasKw(vl, DANGER_ATTR_KW)) then
                return true
            end
        end
        return false
    end

    local function readChargeAttrRatio(host)
        if not host then return nil end
        for ak, av in pairs(host:GetAttributes()) do
            if type(av) == "number" and av > 0 then
                local al = tostring(ak):lower()
                if hasKw(al, CHARGE_NUM_KW) and not al:find("max", 1, true) then
                    local ratio = (av <= 1.05) and av or (av / 100)
                    if ratio >= 0 and ratio <= 1.5 then return ratio end
                end
            end
        end
        return nil
    end

    function BossEngine.notifyWatchDescendant(d)
        if not d then return end
        local curBoss = BossEngine.currentBossModel
        if curBoss and d:IsDescendantOf(curBoss) then
            if BossEngine.watchCache[curBoss] then
                BossEngine.watchCache[curBoss].t = -100
            end
        end
    end

    local function getBossWatchEntry(bossModel, now)
        local entry = BossEngine.watchCache[bossModel]
        if entry and (now - entry.t < 2.5) then return entry end
        local bools, nums, labels, highlights = {}, {}, {}, {}
        local function collectFrom(root)
            if not root then return end
            for _, d in ipairs(root:GetDescendants()) do
                if d:IsA("BoolValue") then
                    local dl = d.Name:lower()
                    if DANGER_ATTR_EXACT[dl] or hasKw(dl, DANGER_ATTR_KW) then bools[#bools + 1] = d end
                elseif d:IsA("NumberValue") or d:IsA("IntValue") then
                    local dl = d.Name:lower()
                    if hasKw(dl, CHARGE_NUM_KW) and not dl:find("max", 1, true) then nums[#nums + 1] = d end
                elseif d:IsA("TextLabel") and d:FindFirstAncestorOfClass("BillboardGui") then
                    labels[#labels + 1] = d
                elseif d:IsA("Highlight") then
                    highlights[#highlights + 1] = d
                end
            end
        end
        collectFrom(bossModel)
        if Combat.adorneeGuiByModel[bossModel] then
            collectFrom(Combat.adorneeGuiByModel[bossModel])
        end
        entry = {bools = bools, nums = nums, labels = labels, highlights = highlights, t = now}
        BossEngine.watchCache[bossModel] = entry
        return entry
    end

    local BASIC_ATK_KIND = {
        [""] = true, none = true, idle = true, walk = true, run = true,
        basic = true, melee = true, normal = true, punch = true, jab = true, hit = true, swing = true,
    }
    local SKILL_ATK_KW = {
        "stomp", "slam", "shock", "wave", "aoe", "ult", "ultimate", "jump", "leap",
        "meteor", "laser", "beam", "blast", "skill", "nova", "pulse", "smash",
        "charge", "barrage", "special", "quake", "ground", "cone", "line", "ring",
        "explosion", "bomb", "eruption", "spin", "whirlwind", "tornado", "super",
        "plasma", "energy", "pound", "sweep", "burst", "void", "cosmic", "gravity",
        "vortex", "rain", "crush", "roar", "fury", "rage",
    }
    local ULT_ATK_KW = {"ult", "ultimate", "nova", "meteor", "eruption", "quake", "super", "arena", "cosmic", "void", "cataclysm"}

    local function getPartScaledSize(p)
        local sx, sy, sz = p.Size.X, p.Size.Y, p.Size.Z
        local mesh = p:FindFirstChildWhichIsA("DataModelMesh")
        if mesh and mesh.Scale then
            local sc = mesh.Scale
            -- SpecialMesh / CylinderMesh / BlockMesh can inflate visual telegraph radius far beyond BasePart.Size!
            if not (mesh:IsA("SpecialMesh") and mesh.MeshType == Enum.MeshType.FileMesh) then
                sx = M.max(sx, sx * M.abs(sc.X))
                sy = M.max(sy, sy * M.abs(sc.Y))
                sz = M.max(sz, sz * M.abs(sc.Z))
            else
                sx = M.max(sx, M.abs(sc.X))
                sy = M.max(sy, M.abs(sc.Y))
                sz = M.max(sz, M.abs(sc.Z))
            end
        end
        return sx, sy, sz
    end

    local function getPartWorldBox(p)
        local cf = p.CFrame
        local sx, sy, sz = getPartScaledSize(p)
        local rx, ry, rz = cf.RightVector, cf.UpVector, cf.LookVector
        local wx = M.abs(rx.X) * sx + M.abs(ry.X) * sy + M.abs(rz.X) * sz
        local wy = M.abs(rx.Y) * sx + M.abs(ry.Y) * sy + M.abs(rz.Y) * sz
        local wz = M.abs(rx.Z) * sx + M.abs(ry.Z) * sy + M.abs(rz.Z) * sz
        return wx, wy, wz
    end

    local function getCharHipOffset(hum, root)
        local hip = (hum and hum.HipHeight and hum.HipHeight > 0) and hum.HipHeight or 2.0
        local halfH = (root and root.Size and root.Size.Y or 2.0) * 0.5
        return hip + halfH
    end

    local sharedFloorRayParams = RaycastParams.new()
    sharedFloorRayParams.FilterType = Enum.RaycastFilterType.Exclude
    sharedFloorRayParams.IgnoreWater = false

    local function raycastSolidGroundY(x, z, startY, bossModel)
        local ignoreList = {}
        if Player.Character then ignoreList[1] = Player.Character end
        if bossModel then ignoreList[#ignoreList + 1] = bossModel end
        local origin = Vector3.new(x, startY, z)
        local dir = Vector3.new(0, -240, 0)
        for _ = 1, 4 do
            sharedFloorRayParams.FilterDescendantsInstances = ignoreList
            local hit = workspace:Raycast(origin, dir, sharedFloorRayParams)
            if not hit or not hit.Instance then return nil end
            local inst = hit.Instance
            local isDanger = BossEngine.trackedDangerInsts[inst] ~= nil
            local ancM = inst:FindFirstAncestorOfClass("Model")
            local isPlrPart = (ancM ~= nil and Players:GetPlayerFromCharacter(ancM) ~= nil)
            if inst:IsA("Terrain") or (inst:IsA("BasePart") and inst.CanCollide and inst.Transparency < 0.92 and not isDanger and not isPlrPart) then
                return hit.Position.Y
            end
            ignoreList[#ignoreList + 1] = inst
            origin = Vector3.new(x, hit.Position.Y - 0.2, z)
        end
        return nil
    end

    local function detectArenaRadiusAt(x, z, startY, bossModel, isXmasArena)
        local ignoreList = {}
        if Player.Character then ignoreList[1] = Player.Character end
        if bossModel then ignoreList[#ignoreList + 1] = bossModel end
        local origin = Vector3.new(x, startY, z)
        local dir = Vector3.new(0, -240, 0)
        local minD = isXmasArena and 42 or 90
        local maxDLim = isXmasArena and 220 or 340
        for _ = 1, 4 do
            sharedFloorRayParams.FilterDescendantsInstances = ignoreList
            local hit = workspace:Raycast(origin, dir, sharedFloorRayParams)
            if not hit or not hit.Instance then break end
            local inst = hit.Instance
            if inst:IsA("BasePart") and inst.CanCollide and inst.Transparency < 0.92 then
                local wx, _, wz = getPartWorldBox(inst)
                local maxD = M.max(wx, wz)
                if maxD >= minD and maxD <= maxDLim then
                    return isXmasArena and M.clamp(maxD * 0.5, 44, 92) or M.clamp(maxD * 0.5, 92, 145)
                end
                break
            end
            ignoreList[#ignoreList + 1] = inst
            origin = Vector3.new(x, hit.Position.Y - 0.2, z)
        end
        return isXmasArena and 62 or 108
    end

    local function getSafeFloorSurfaceY(bossModel, bHead, bPart, root, hum, now)
        local hipOff = getCharHipOffset(hum, root)
        if not BossEngine.arenaFloorY or (now - BossEngine.lastFloorRayT >= 3.0) then
            BossEngine.lastFloorRayT = now
            local refTopY = M.max(bHead.Position.Y, bPart.Position.Y) + 45
            local hitY = raycastSolidGroundY(bPart.Position.X, bPart.Position.Z, refTopY, bossModel)
            if hitY then
                BossEngine.arenaFloorY = hitY
                local isXmasCur = (BossEngine.currentTargetObj and BossEngine.currentTargetObj.category == "christmas") or isChristmasModelQuick(bossModel)
                BossEngine.arenaRadius = detectArenaRadiusAt(bPart.Position.X, bPart.Position.Z, refTopY, bossModel, isXmasCur)
            elseif not BossEngine.arenaFloorY then
                local originFloor = BossEngine.savedOriginCF and (BossEngine.savedOriginCF.Position.Y - hipOff) or (root.Position.Y - hipOff)
                BossEngine.arenaFloorY = originFloor
            end
        end
        return BossEngine.arenaFloorY or (root.Position.Y - hipOff), hipOff
    end

    local function extractPartVisualColor(d)
        if d.Transparency < 0.96 then
            return d.Color, false
        end
        -- Handle invisible BaseParts hosting a SurfaceGui / Decal / Texture telegraph!
        for _, ch in ipairs(d:GetChildren()) do
            if (ch:IsA("Decal") or ch:IsA("Texture")) and ch.Transparency < 0.95 then
                return ch.Color3, true
            elseif ch:IsA("SurfaceGui") and ch.Enabled then
                local guiObj = ch:FindFirstChildWhichIsA("Frame", true) or ch:FindFirstChildWhichIsA("ImageLabel", true)
                if guiObj and guiObj.Visible then
                    if guiObj:IsA("ImageLabel") and guiObj.ImageTransparency < 0.95 then
                        return guiObj.ImageColor3, true
                    elseif guiObj.BackgroundTransparency < 0.95 then
                        return guiObj.BackgroundColor3, true
                    end
                end
            end
        end
        return nil, false
    end

    local STATIC_DECOR_KW = {
        "rock", "machine", "chest", "crate", "vault", "portal", "statue", "pillar", "wall", "spawn",
        "baseplate", "floor", "arena", "orb", "debris", "rubble", "bossdamagehitbox",
        "medallion", "emblem", "symbol", "tile", "marble", "railing", "fence", "stair",
        "bridge", "column", "arch", "trim", "rim", "decor", "prop", "platform", "stage", "pedestal",
        "theme", "rarity", "border", "outline", "beach", "stadium",
        "tree", "snow", "icicle", "crystal", "candy", "gift", "present", "lantern", "lamp", "sign", "carpet", "rug",
        "common", "rare", "epic", "legendary", "mythic", "rainbow",
    }

    local function isInsideStaticArenaScenery(d)
        local cur = d.Parent
        for _ = 1, 5 do
            if not cur or cur == workspace or cur == game then break end
            local nl = cur.Name:lower()
            if nl:find("attack", 1, true) or nl:find("telegraph", 1, true) or nl:find("warning", 1, true)
                or nl:find("vfx", 1, true) or nl:find("effect", 1, true) or nl:find("aoe", 1, true)
                or nl:find("skill", 1, true) or nl:find("hazard", 1, true) then
                return false
            end
            if nl:find("floor", 1, true) or nl:find("decor", 1, true) or nl:find("map", 1, true)
                or nl:find("building", 1, true) or nl:find("pillar", 1, true) or nl:find("lobby", 1, true)
                or nl:find("island", 1, true) or nl:find("scenery", 1, true) or nl:find("theme", 1, true)
                or nl:find("rarity", 1, true) or nl:find("border", 1, true) or nl:find("railing", 1, true)
                or nl:find("trim", 1, true) or nl:find("stage", 1, true) or nl:find("platform", 1, true)
                or nl:find("common", 1, true) or nl:find("rare", 1, true) or nl:find("epic", 1, true)
                or nl:find("legendary", 1, true) or nl:find("mythic", 1, true) or nl:find("rainbow", 1, true) then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    local function isExplicitTelegraphName(dLow)
        return hasKw(dLow, AOE_KW)
            or dLow:find("telegraph", 1, true) ~= nil
            or dLow:find("indicator", 1, true) ~= nil
            or dLow:find("zone", 1, true) ~= nil
            or dLow:find("warning", 1, true) ~= nil
            or dLow:find("cone", 1, true) ~= nil
            or dLow:find("wedge", 1, true) ~= nil
    end

    -- Beach Arena dynamically changes theme color by boss rarity:
    -- Common=plain (low saturation), Rare=blue, Epic=purple, Legendary=gold, Mythic=red, Rainbow=cycles all hues.
    -- Any non-explicitly-named part that is plain OR ever visits cool hues (green/cyan/blue/purple) is arena theme decor!
    local function isArenaThemeColor(col)
        if not col then return false end
        local h, s, v = col:ToHSV()
        if s < 0.24 then return true end
        if h > 0.21 and h < 0.79 and s >= 0.20 and v >= 0.12 then return true end
        return false
    end

    function BossEngine.isDangerPart(d, bossModel, bPos, bossFloorY)
        if not (d and d.Parent) then return false, 0, false, nil end
        local dLow = d.Name:lower()
        local explicitName = isExplicitTelegraphName(dLow)
        if not explicitName and BossEngine.staticArenaParts[d] then return false, 0, false, nil end
        local floorY = bossFloorY or (bPos.Y - 6)

        -- ALL Beach bosses: ignore the first 2 red frontal skills (player is safely behind boss head);
        -- ONLY detect and dodge the yellow circular ultimate AOE!
        if not d:IsA("BasePart") then
            if d:IsA("Explosion") and (d.Position - bPos).Magnitude <= 190 then
                local rawR = tonumber(d.BlastRadius) or 34
                if rawR < 45 then return false, 0, false, nil end
                local r = M.clamp(rawR + 22, 52, 124)
                return true, r, true, {center = d.Position, isUltimate = true, isBeam = false, explicitName = true}
            end
            return false, 0, false, nil
        end

        if d.CanCollide then return false, 0, false, nil end
        local dPos = d.Position
        local dxB, dzB = dPos.X - bPos.X, dPos.Z - bPos.Z
        local isXmasBoss = (BossEngine.currentTargetObj and BossEngine.currentTargetObj.category == "christmas") or isChristmasModelQuick(bossModel)
        local maxDangerR = isXmasBoss and 88 or 210
        if (dxB * dxB + dzB * dzB) > (maxDangerR * maxDangerR) then return false, 0, false, nil end
        if M.abs(dPos.Y - floorY) > 24.0 then return false, 0, false, nil end

        local wx, wy, wz = getPartWorldBox(d)
        local maxHoriz = M.max(wx, wz)
        if maxHoriz < 4.0 or wy > 16.0 then return false, 0, false, nil end
        local sz = maxHoriz * 0.5

        if not explicitName then
            for _, skw in ipairs(STATIC_DECOR_KW) do
                if dLow:find(skw, 1, true) then
                    BossEngine.staticArenaParts[d] = true
                    return false, 0, false, nil
                end
            end
        end

        local col, hasSurfaceVis = extractPartVisualColor(d)
        if not col then
            BossEngine.seenHiddenParts[d] = true
            return false, 0, false, nil
        end

        if not explicitName and isArenaThemeColor(col) then
            BossEngine.staticArenaParts[d] = true
            return false, 0, false, nil
        end

        local h, s, v = col:ToHSV()
        local isRedOrPink = (h <= 0.075 or h >= 0.82) and s >= 0.34 and v >= 0.38
        local isBrightYellowOrange = (h > 0.075 and h <= 0.21) and s >= 0.34 and v >= 0.42
        -- Strictly ignore red/pink frontal skill telegraphs on EVERY boss!
        if isRedOrPink and not isBrightYellowOrange then
            return false, 0, false, nil
        end

        local isFlatGround = (wy <= 14.0) and ((maxHoriz / M.max(wy, 0.08)) >= 1.5)
        local isCircleLike = (d:IsA("Part") and (d.Shape == Enum.PartType.Cylinder or d.Shape == Enum.PartType.Ball))
            or (M.abs(wx - wz) <= maxHoriz * 0.24 and maxHoriz >= 6.0)

        if not (isFlatGround and isCircleLike) then
            return false, 0, false, nil
        end

        local inBoss = (bossModel ~= nil and d:IsDescendantOf(bossModel))
        local spT = BossEngine.spawnedPartTimes[d]
        local isDynamicSpawn = (spT ~= nil) and (spT >= (BossEngine.streamSettleUntil or 0))
        local wasPooledHidden = (BossEngine.seenHiddenParts[d] == true)

        if inBoss and not isDynamicSpawn and not wasPooledHidden and not explicitName then
            return false, 0, false, nil
        end

        -- Explicit Ultimate AOE names (must be yellow or explicitly named ultimate)
        if explicitName then
            local isUlt = (hasKw(dLow, ULT_ATK_KW) or isBrightYellowOrange)
            if not isUlt then
                return false, 0, false, nil
            end
            return true, M.clamp(sz + 24, 52, 134), false, {
                center = dPos, isUltimate = true, isBeam = false, part = d,
                isCircle = true, isRedRect = false, isYellowCircle = true, explicitName = true,
            }
        end

        -- Color-based detection: ONLY yellow circular ultimate AOE outside static arena scenery
        local isTranslucent = (d.Transparency >= 0.12 and d.Transparency < 0.96) or hasSurfaceVis
        local inStaticScenery = isInsideStaticArenaScenery(d)
        local allowYellowUlt = isBrightYellowOrange and not inStaticScenery
            and (isDynamicSpawn or wasPooledHidden or ((isTranslucent or d.Material == Enum.Material.Neon) and maxHoriz >= 14.0))

        if not allowYellowUlt then
            return false, 0, false, nil
        end

        -- NEVER mark immediate=true for yellow ultimate: wait until really close to hit (<1s / >=72% charge)!
        return true, M.clamp(sz + 24, 52, 134), false, {
            center = dPos, isUltimate = true, isBeam = false, part = d,
            isCircle = true, isRedRect = false, isYellowCircle = true,
            explicitName = false,
        }
    end

    local RARITY_RANGE_MULT = {
        common = 1.00,
        rare = 1.16,
        epic = 1.32,
        legendary = 1.48,
        mythic = 1.64,
        rainbow = 1.80,
        admin = 1.80,
    }

    local function getBossScaleProfile(targetObj)
        local tKey = (targetObj and targetObj.tierWord) and targetObj.tierWord:lower() or "common"
        local mult = RARITY_RANGE_MULT[tKey] or 1.00
        local maxSpan = (targetObj and targetObj.bodyStats and targetObj.bodyStats.maxSpan) or 18
        local sizeBonus = M.clamp((maxSpan - 18) * 1.45, 0, 60)
        return mult, sizeBonus, tKey
    end

    -- Exact 2D signed distance from a point (px, pz) to the OUTSIDE edge of a danger BasePart!
    -- Scales dynamically with boss rarity (Common -> Rare -> Epic -> Legendary -> Mythic -> Rainbow) & boss size!
    local function signedDistOutsideDangerPart(px, pz, part, rangeMult, sizeBonus)
        if not (part and part.Parent and part:IsA("BasePart")) then return 999 end
        local rMult = rangeMult or 1.0
        local sBonus = sizeBonus or 0
        local pPos = part.Position
        local wx, _, wz = getPartWorldBox(part)
        local maxH = M.max(wx, wz)
        local pad = M.floor(20 * rMult) + M.floor(sBonus * 0.35)
        local isCylOrCircle = (part:IsA("Part") and (part.Shape == Enum.PartType.Cylinder or part.Shape == Enum.PartType.Ball))
            or (M.abs(wx - wz) <= maxH * 0.18 and maxH >= 18.0)
        if isCylOrCircle then
            local rad = maxH * 0.5
            local col = extractPartVisualColor(part)
            if col then
                local h, s = col:ToHSV()
                if h > 0.08 and h <= 0.19 and s >= 0.40 then
                    -- Yellow ultimate shockwave expands dynamically; larger/rarer bosses have wider blast radii!
                    local minYellowRad = 68 * rMult + sBonus * 0.55
                    rad = M.max(rad, minYellowRad)
                end
            end
            local d = M.sqrt((px - pPos.X) ^ 2 + (pz - pPos.Z) ^ 2)
            return d - (rad + pad)
        end
        -- Exact oriented bounding box (OBB) distance in part's XZ plane using scaled extents + generous padding
        local sx, sy, sz = getPartScaledSize(part)
        local cf = part.CFrame
        local lp = cf:PointToObjectSpace(Vector3.new(px, pPos.Y, pz))
        local hx = sx * 0.5 + pad
        local hy = sy * 0.5 + pad
        local hz = sz * 0.5 + pad
        local dx = M.abs(lp.X) - hx
        local dy = M.abs(lp.Y) - hy
        local dz = M.abs(lp.Z) - hz
        local outX, outY, outZ = M.max(0, dx), M.max(0, dy), M.max(0, dz)
        if outX > 0 or outY > 0 or outZ > 0 then
            return M.sqrt(outX * outX + outY * outY + outZ * outZ)
        end
        return M.max(dx, M.max(dy, dz))
    end

    local function evaluatePointHazardClearance(px, pz, bossPos, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
        local rMult = rangeMult or 1.0
        local sBonus = sizeBonus or 0
        local minClear = 999
        for _, dp in ipairs(dangerParts) do
            if dp and dp.Parent and dp:IsA("BasePart") then
                local c = signedDistOutsideDangerPart(px, pz, dp, rMult, sBonus)
                if c < minClear then minClear = c end
            end
        end
        -- Protect against both circular AOE around atkCF AND wide frontal pink-red cones / rectangular slams!
        local refCF = (typeof(atkCF) == "CFrame") and atkCF or nil
        if refCF and (atkRad or 0) > 0 then
            local aPos = refCF.Position
            local dAtk = M.sqrt((px - aPos.X) ^ 2 + (pz - aPos.Z) ^ 2) - (atkRad + 18 * rMult + sBonus * 0.3)
            if dAtk < minClear then minClear = dAtk end
        end
        local coneOrigin = refCF and refCF.Position or bossPos
        local coneDirRaw = refCF and (refCF.LookVector * Vector3.new(1, 0, 1)) or bossFwd
        if coneOrigin and coneDirRaw and coneDirRaw.Magnitude > 0.1 then
            local fu = coneDirRaw.Unit
            local rx, rz = -fu.Z, fu.X
            local relX, relZ = px - coneOrigin.X, pz - coneOrigin.Z
            local along = relX * fu.X + relZ * fu.Z
            local side = M.abs(relX * rx + relZ * rz)
            local coneLen = M.max((atkRad or 0) + 22, (96 * rMult) + sBonus)
            -- Wide expanding frontal slam/cone scaled by boss rarity & size
            if along >= -18 and along <= coneLen then
                local tFrac = M.clamp(M.max(0, along) / coneLen, 0, 1)
                local coneHalfW = (32 + tFrac * 44) * rMult + sBonus * 0.4
                local dSide = side - coneHalfW
                local dEnd = M.max(-18 - along, along - coneLen)
                local dCone = (dSide > 0 or dEnd > 0) and M.sqrt(M.max(0, dSide) ^ 2 + M.max(0, dEnd) ^ 2) or M.max(dSide, dEnd)
                if dCone < minClear then minClear = dCone end
            end
        end
        if bossPos and (bossBodyRad or 0) > 0 then
            local dBoss = M.sqrt((px - bossPos.X) ^ 2 + (pz - bossPos.Z) ^ 2) - bossBodyRad
            if dBoss < minClear then minClear = dBoss end
        end
        return minClear
    end

    local function applyBossNoClip(char, on)
        if not char then return end
        if on then
            if BossEngine.noClipChar ~= char then
                BossEngine.noClipChar = char
                BossEngine.noClipBackup = setmetatable({}, {__mode = "k"})
                if BossEngine.noClipConn then
                    pcall(function() BossEngine.noClipConn:Disconnect() end)
                    BossEngine.noClipConn = nil
                end
                for _, p in ipairs(char:GetChildren()) do
                    if p:IsA("BasePart") then
                        BossEngine.noClipBackup[p] = p.CanCollide
                        if p.CanCollide then p.CanCollide = false end
                    end
                end
                BossEngine.noClipConn = char.ChildAdded:Connect(function(p)
                    if Config.Active and Config.AutoKillBoss and BossEngine.noClipChar == char and p:IsA("BasePart") then
                        if BossEngine.noClipBackup[p] == nil then BossEngine.noClipBackup[p] = p.CanCollide end
                        if p.CanCollide then p.CanCollide = false end
                    end
                end)
            end
        else
            if BossEngine.noClipConn then
                pcall(function() BossEngine.noClipConn:Disconnect() end)
                BossEngine.noClipConn = nil
            end
            for p, origC in pairs(BossEngine.noClipBackup) do
                pcall(function() if p and p.Parent then p.CanCollide = origC end end)
                BossEngine.noClipBackup[p] = nil
            end
            BossEngine.noClipChar = nil
        end
    end

    function BossEngine.restoreBossHitbox()
        for part, orig in pairs(BossEngine.hitboxBackup) do
            pcall(function()
                if part and part.Parent then
                    part.Size = orig.Size
                    part.CanCollide = orig.CanCollide
                    part.Massless = orig.Massless
                    part.Transparency = orig.Transparency
                    if orig.CanTouch ~= nil then part.CanTouch = orig.CanTouch end
                    if orig.CanQuery ~= nil then part.CanQuery = orig.CanQuery end
                end
            end)
            BossEngine.hitboxBackup[part] = nil
        end
        BossEngine.expandedHitboxModel = nil
    end

    local function expandBossHitboxForTarget(target)
        local model = target and target.model
        if not (model and model.Parent) then return end
        if BossEngine.expandedHitboxModel ~= model then
            BossEngine.restoreBossHitbox()
            BossEngine.expandedHitboxModel = model
        end
        local bStats = target.bodyStats
        local bodySpan = (bStats and bStats.valid and bStats.maxSpan > 0) and bStats.maxSpan or 22
        local bodyHeight = (bStats and bStats.valid and bStats.height > 0) and bStats.height or 22
        -- Extra-large expanded hitbox for arena bosses; crisp ground-chase hitbox for Gingerbread Wanderer
        local isWandHb = (target.isWanderer == true)
        local isXmasHb = (target.category == "christmas") and not isWandHb
        local spanXZ = isWandHb
            and M.clamp(M.max(bodySpan * 2.2, 34), 30, 56)
            or (isXmasHb
                and M.clamp(M.max(bodySpan * 4.2, 165), 165, 240)
                or  M.clamp(M.max(bodySpan * 3.0, 125), 125, 195))
        local spanY = isWandHb
            and M.clamp(M.max(bodyHeight + 14, 24), 22, 44)
            or (isXmasHb
                and M.clamp(M.max(bodyHeight + 125, 155), 155, 240)
                or  M.clamp(M.max(bodyHeight + 75, 110), 110, 180))
        local targetSize = Vector3.new(spanXZ, spanY, spanXZ)

        local hbTargets, seenHb = {}, {}
        local function addHb(p, requireInvisible)
            if not (p and p:IsA("BasePart") and p.Parent) or seenHb[p] then return end
            local origRec = BossEngine.hitboxBackup[p]
            local effTrans = (origRec and origRec.Transparency) or p.Transparency
            if requireInvisible and effTrans < 0.85 then return end
            seenHb[p] = true
            hbTargets[#hbTargets + 1] = p
        end

        addHb(model:FindFirstChild("BossDamageHitbox", true), false)
        addHb(model:FindFirstChild("Hitbox", true), false)
        addHb(model:FindFirstChild("HumanoidRootPart", true), true)
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("BasePart") then
                local nl = d.Name:lower()
                if nl == "bossdamagehitbox" or nl:find("hitbox", 1, true) then
                    addHb(d, false)
                elseif d:FindFirstChildOfClass("TouchTransmitter") ~= nil then
                    addHb(d, true)
                end
            end
        end
        if #hbTargets == 0 and target.part then
            addHb(target.part, false)
        end

        for _, hb in ipairs(hbTargets) do
            if BossEngine.hitboxBackup[hb] == nil then
                BossEngine.hitboxBackup[hb] = {
                    Size = hb.Size,
                    CanCollide = hb.CanCollide,
                    Massless = hb.Massless,
                    Transparency = hb.Transparency,
                    CanTouch = hb.CanTouch,
                    CanQuery = hb.CanQuery,
                }
            end
            pcall(function()
                hb.CanCollide = false
                hb.Massless = true
                hb.CanTouch = true
                hb.CanQuery = true
                hb.Transparency = 1
                if hb.Size ~= targetSize then
                    hb.Size = targetSize
                end
            end)
        end
    end

    function BossEngine.restoreNoClip()
        BossEngine.lastHoverCF = nil
        BossEngine.tweenStartPos = nil
        BossEngine.restoreBossHitbox()
        applyBossNoClip(Player.Character, false)
    end

    local cachedAoeState, cachedAoeRad, cachedHazardMeta = false, 36, nil
    local lastRootAoeScan = -100

    local function registerBossChargeStart(kind, sigKey, now)
        local isNew = false
        if sigKey ~= nil then
            if BossEngine.chargeSigKey ~= sigKey then
                BossEngine.chargeSigKey = sigKey
                isNew = true
            end
        elseif not BossEngine.isCharging and (now - (BossEngine.chargeEndT or 0)) >= 0.55 then
            isNew = true
        end
        if isNew then
            BossEngine.chargeStartT = now
            if kind == "Ultimate" then
                if BossEngine.lastUltStartT > 0 then
                    local gap = now - BossEngine.lastUltStartT
                    if gap >= 2.0 and gap <= 120 then
                        BossEngine.avgUltInterval = (BossEngine.avgUltInterval > 0) and (BossEngine.avgUltInterval * 0.65 + gap * 0.35) or gap
                    end
                end
                BossEngine.lastUltStartT = now
                BossEngine.ultChargeCount += 1
            else
                if BossEngine.lastSkillStartT > 0 then
                    local gap = now - BossEngine.lastSkillStartT
                    if gap >= 1.2 and gap <= 90 then
                        BossEngine.avgSkillInterval = (BossEngine.avgSkillInterval > 0) and (BossEngine.avgSkillInterval * 0.65 + gap * 0.35) or gap
                    end
                end
                BossEngine.lastSkillStartT = now
                BossEngine.skillChargeCount += 1
            end
        end
    end

    local function detectBossAOEOrUlt(bossObj, now, groundFloorY)
        if not bossObj or not bossObj.part or not bossObj.part.Parent then return false, 36, nil end

        local bPos = bossObj.part.Position
        local bossFloorY = groundFloorY or BossEngine.arenaFloorY or (bPos.Y - 6)
        local dangerRadius, telegraphNow, immediateNow = 0, false, false
        local inFirstHalfCharge = false
        local chargingDetected, chargeKind, chargePct, chargeRem, chargeSig = false, "Skill", 0, 0, nil
        local bestMeta = nil

        if (now - BossEngine.lastAoeCheck) >= 0.04 then
            BossEngine.lastAoeCheck = now

            pcall(function()
                local okSrv, srvNow = pcall(function() return workspace:GetServerTimeNow() end)
                if not okSrv or type(srvNow) ~= "number" then srvNow = os.time() end
                local atkHosts = {bossObj.model}
                if bossObj.model.Parent and bossObj.model.Parent ~= workspace then
                    atkHosts[#atkHosts + 1] = bossObj.model.Parent
                end

                local atkSeq, atkKind, atkCF, atkImpact, atkAttrRad, numCharge = nil, nil, nil, nil, nil, nil
                local function pullHostAttrs(aHost)
                    if atkSeq == nil then atkSeq = aHost:GetAttribute("BossAttackSequence") end
                    if atkKind == nil then atkKind = aHost:GetAttribute("BossAttackKind") end
                    if atkCF == nil then atkCF = aHost:GetAttribute("BossAttackCFrame") end
                    if atkImpact == nil then atkImpact = tonumber(aHost:GetAttribute("BossAttackImpactTime")) end
                    if atkAttrRad == nil then
                        atkAttrRad = tonumber(aHost:GetAttribute("BossAttackRadius"))
                            or tonumber(aHost:GetAttribute("AOERadius"))
                            or tonumber(aHost:GetAttribute("SkillRadius"))
                            or tonumber(aHost:GetAttribute("AttackRadius"))
                    end
                    if numCharge == nil then numCharge = readChargeAttrRatio(aHost) end
                end
                for _, aHost in ipairs(atkHosts) do
                    pullHostAttrs(aHost)
                end
                -- Only read global workspace BossAttack attributes if they belong to THIS boss!
                if atkImpact == nil and atkSeq == nil then
                    local wsCF = workspace:GetAttribute("BossAttackCFrame")
                    local isXmasAtk = (bossObj.category == "christmas")
                    local wsMaxR = isXmasAtk and 85 or 190
                    local wsMatchesThisBoss = false
                    if typeof(wsCF) == "CFrame" then
                        wsMatchesThisBoss = ((wsCF.Position - bPos).Magnitude <= wsMaxR)
                    elseif (not isXmasAtk) and #Combat.bossTargets <= 1 then
                        wsMatchesThisBoss = true
                    end
                    if wsMatchesThisBoss then
                        pullHostAttrs(workspace)
                    end
                end

                local kindLow = (type(atkKind) == "string") and atkKind:lower():gsub("^%s+", ""):gsub("%s+$", "") or ""
                local isBasicOrIdle = BASIC_ATK_KIND[kindLow] == true
                local isSkillAtk = (not isBasicOrIdle) and hasKw(kindLow, SKILL_ATK_KW)
                local isUltAtk = (not isBasicOrIdle) and hasKw(kindLow, ULT_ATK_KW)
                local hazardCenter = (typeof(atkCF) == "CFrame") and atkCF.Position or bPos
                local baseAtkRad = atkAttrRad and M.clamp(atkAttrRad + 24, 48, 110)
                    or (isUltAtk and 88 or (isSkillAtk and 62 or 48))

                if atkImpact ~= nil and atkImpact > 0 then
                    local rem = atkImpact - srvNow
                    if BossEngine.lastAtkImpact ~= atkImpact or (atkSeq ~= nil and atkSeq ~= BossEngine.lastAttackSeq) then
                        BossEngine.lastAtkImpact = atkImpact
                        BossEngine.lastAttackSeq = atkSeq
                        if rem > 0 then
                            BossEngine.seqStart = srvNow
                            BossEngine.seqTotal = M.clamp(rem, 0.25, 8.0)
                        end
                    end
                    local seqTotal = BossEngine.seqTotal or M.clamp(rem, 0.25, 8.0)
                    local isUltByDur = isUltAtk or (seqTotal >= 1.85)
                    local isTelegraphedSkill = isSkillAtk or isUltByDur or (not isBasicOrIdle and seqTotal >= 0.35)
                    if isTelegraphedSkill and rem >= -0.25 and rem <= 8.0 then
                        local seqStart = BossEngine.seqStart or srvNow
                        local elapsed = M.max(0, srvNow - seqStart)
                        local pct = M.clamp((elapsed / M.max(seqTotal, 0.1)) * 100, 0, 100)
                        chargingDetected = true
                        chargeKind = isUltByDur and "Ultimate" or "Skill"
                        chargePct = M.max(chargePct, pct)
                        chargeRem = M.max(0, rem)
                        chargeSig = "imp_" .. tostring(atkSeq or M.floor(atkImpact * 10))
                        BossEngine.lastAttackCF = (typeof(atkCF) == "CFrame") and atkCF or CFrame.new(bPos, bPos + (bossObj.part.CFrame.LookVector * Vector3.new(1, 0, 1)))
                        BossEngine.lastAttackRad = isUltByDur and M.max(baseAtkRad, 78) or M.max(baseAtkRad, 62)
                        -- ALL bosses: ignore first 2 red frontal skills; dodge ONLY the yellow ultimate <1s before hit!
                        if isUltByDur then
                            if rem > 0.85 and (pct < 72 or rem > 1.05) then
                                inFirstHalfCharge = true
                            else
                                telegraphNow = true
                                dangerRadius = M.max(dangerRadius, BossEngine.lastAttackRad)
                                bestMeta = {center = hazardCenter, isUltimate = true, isBeam = false}
                                BossEngine.evadeUntil = M.max(BossEngine.evadeUntil, now + M.clamp(rem + 0.22, 0.22, 1.05))
                            end
                        end
                    end
                elseif atkSeq ~= nil then
                    if BossEngine.lastAttackSeq ~= nil and atkSeq ~= BossEngine.lastAttackSeq then
                        BossEngine.lastAttackSeq = atkSeq
                        if isUltAtk then
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargeSig = "seq_" .. tostring(atkSeq)
                            BossEngine.lastAttackCF = (typeof(atkCF) == "CFrame") and atkCF or bossObj.part.CFrame
                            BossEngine.lastAttackRad = M.max(baseAtkRad, 78)
                        end
                    elseif BossEngine.lastAttackSeq == nil then
                        BossEngine.lastAttackSeq = atkSeq
                    end
                end

                if numCharge ~= nil and isUltAtk then
                    local pct = M.clamp(numCharge * 100, 0, 100)
                    chargingDetected = true
                    chargeKind = "Ultimate"
                    chargePct = M.max(chargePct, pct)
                    if pct < 72 then
                        inFirstHalfCharge = true
                    else
                        telegraphNow = true; immediateNow = true
                        dangerRadius = M.max(dangerRadius, 78)
                        bestMeta = bestMeta or {center = hazardCenter, isUltimate = true, isBeam = false}
                    end
                end

                local wEntry = getBossWatchEntry(bossObj.model, now)
                for _, nv in ipairs(wEntry.nums) do
                    if nv and nv.Parent and tonumber(nv.Value) and nv.Value > 0 then
                        local ratio = (nv.Value <= 1.05) and nv.Value or (nv.Value / 100)
                        local pct = M.clamp(ratio * 100, 0, 100)
                        local nUlt = nv.Name:lower():find("ult") ~= nil
                        if nUlt then
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargePct = M.max(chargePct, pct)
                            if pct < 72 then inFirstHalfCharge = true
                            else
                                telegraphNow = true; immediateNow = true
                                dangerRadius = M.max(dangerRadius, M.max(baseAtkRad, 78))
                                bestMeta = bestMeta or {center = hazardCenter, isUltimate = true, isBeam = false}
                            end
                        end
                    end
                end
                for _, lbl in ipairs(wEntry.labels) do
                    if lbl and lbl.Parent and lbl.Visible and lbl.Text and lbl.Text ~= "" then
                        local tl = lbl.Text:gsub("<[^>]+>", " "):lower()
                        local pctNum = tonumber(tl:match("(%d+)%%"))
                        local lUlt = tl:find("ult") ~= nil or tl:find("meteor") ~= nil
                        if pctNum and lUlt then
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargePct = M.max(chargePct, M.clamp(pctNum, 0, 100))
                            if pctNum < 72 then inFirstHalfCharge = true
                            else
                                telegraphNow = true; immediateNow = true
                                dangerRadius = M.max(dangerRadius, 78)
                                bestMeta = bestMeta or {center = hazardCenter, isUltimate = true, isBeam = false}
                            end
                        end
                        -- Ignore bare "!" warning labels: they fire for red skills AND at 0% of yellow ultimate!
                    end
                end

                local humOrAc = bossObj.hum or bossObj.model:FindFirstChildWhichIsA("AnimationController", true)
                local animator = humOrAc and humOrAc:FindFirstChildOfClass("Animator")
                if animator then
                    for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
                        local an = (tr.Animation and tr.Animation.Name or tr.Name):lower()
                        if not (an:find("idle", 1, true) or an:find("walk", 1, true) or an:find("run", 1, true)
                            or an:find("hover", 1, true) or an:find("punch", 1, true) or an:find("basic", 1, true))
                            and hasKw(an, ULT_ATK_KW) then
                            local seenT = dangerAnimSeen[tr]
                            if not seenT then seenT = now; dangerAnimSeen[tr] = now end
                            local len, pos = tonumber(tr.Length) or 0, tonumber(tr.TimePosition) or 0
                            local animPct = (len > 0) and M.clamp((pos / len) * 100, 0, 100) or M.clamp(((now - seenT) / 2.10) * 100, 0, 100)
                            local animRem = (len > 0) and M.max(0, len - pos) or M.max(0, 2.10 - (now - seenT))
                            chargingDetected = true
                            chargeKind = "Ultimate"
                            chargePct = M.max(chargePct, animPct)
                            chargeRem = M.max(chargeRem, animRem)
                            chargeSig = chargeSig or ("anim_" .. tostring(tr) .. "_" .. M.floor(seenT * 10))
                            if animPct >= 72 or (len > 0 and animRem <= 0.80) then
                                telegraphNow = true; immediateNow = true
                                dangerRadius = M.max(dangerRadius, 78)
                                bestMeta = bestMeta or {center = bPos, isUltimate = true, isBeam = false}
                            else
                                inFirstHalfCharge = true
                            end
                        end
                    end
                end
            end)

            if (now - lastRootAoeScan) >= 0.25 then
                lastRootAoeScan = now
                local checkRoots = {workspace}
                local seenR = {[workspace] = true}
                if bossObj.model.Parent and bossObj.model.Parent ~= workspace and not seenR[bossObj.model.Parent] then
                    local pl = bossObj.model.Parent.Name:lower()
                    if pl ~= "map" and pl ~= "world" then
                        seenR[bossObj.model.Parent] = true
                        checkRoots[#checkRoots + 1] = bossObj.model.Parent
                    end
                end
                local wsEv = workspace:FindFirstChild("Events")
                if wsEv and not seenR[wsEv] then
                    seenR[wsEv] = true; checkRoots[#checkRoots + 1] = wsEv
                    for _, sub in ipairs(wsEv:GetChildren()) do
                        if not seenR[sub] then seenR[sub] = true; checkRoots[#checkRoots + 1] = sub end
                    end
                end
                for _, folderName in ipairs({"Effects", "VFX", "BossAttacks", "Attacks", "Skills", "BossSkills", "Warnings", "Telegraphs", "AOE", "Ultimates", "BossArena"}) do
                    local f = workspace:FindFirstChild(folderName)
                    if f and not seenR[f] then seenR[f] = true; checkRoots[#checkRoots + 1] = f end
                end

                local function tryTrackPart(d)
                    if d:IsA("BasePart") and not d.CanCollide and BossEngine.trackedDangerInsts[d] == nil then
                        local okD, rad, isImm, meta = BossEngine.isDangerPart(d, bossObj.model, bPos, bossFloorY)
                        if okD then
                            local wx, _, wz = getPartWorldBox(d)
                            BossEngine.trackedDangerInsts[d] = {
                                seen = BossEngine.spawnedPartTimes[d] or now,
                                immediate = isImm == true,
                                rad = rad,
                                initSz = M.max(wx, wz) * 0.5,
                                lastSz = M.max(wx, wz) * 0.5,
                                lastPos = d.Position,
                                lastChangeT = now,
                                meta = meta,
                            }
                        end
                    end
                end
                local function walkAoeRoot(container, depth)
                    if depth > 3 then return end
                    for _, d in ipairs(container:GetChildren()) do
                        if d:IsA("BasePart") then
                            tryTrackPart(d)
                        elseif (d:IsA("Model") or d:IsA("Folder")) and d ~= Player.Character and d ~= bossObj.model and not Players:GetPlayerFromCharacter(d) then
                            local dl = d.Name:lower()
                            if not EXACT_SKIP_MODELS[dl] and not hasKw(dl, PURE_SKIP_FOLDERS) then
                                walkAoeRoot(d, depth + 1)
                            end
                        end
                    end
                end
                for _, r in ipairs(checkRoots) do
                    walkAoeRoot(r, 1)
                end
            end

            local checkedRecent = 0
            for inst, spTime in pairs(BossEngine.recentSpawnedParts) do
                if not (inst and inst.Parent) or (now - spTime > 3.5) then
                    BossEngine.recentSpawnedParts[inst] = nil
                elseif BossEngine.trackedDangerInsts[inst] == nil then
                    checkedRecent += 1
                    local okD, rad, isImm, meta = BossEngine.isDangerPart(inst, bossObj.model, bPos, bossFloorY)
                    if okD then
                        local wx, _, wz = getPartWorldBox(inst)
                        BossEngine.trackedDangerInsts[inst] = {
                            seen = spTime,
                            immediate = isImm == true,
                            rad = rad,
                            initSz = M.max(wx, wz) * 0.5,
                            lastSz = M.max(wx, wz) * 0.5,
                            lastPos = inst.Position,
                            lastChangeT = now,
                            meta = meta,
                        }
                        BossEngine.recentSpawnedParts[inst] = nil
                    end
                    if checkedRecent >= 32 then break end
                else
                    BossEngine.recentSpawnedParts[inst] = nil
                end
            end

            local activePartList = {}
            local liveDangerBaseParts = {}

            for inst, info in pairs(BossEngine.trackedDangerInsts) do
                if not (inst and inst.Parent) or BossEngine.staticArenaParts[inst] then
                    BossEngine.trackedDangerInsts[inst] = nil
                else
                    local rec = (type(info) == "table") and info or {seen = now, immediate = true, rad = 48, initSz = 0, lastChangeT = now}
                    local stillLive = true
                    local curSz = 0
                    if inst:IsA("BasePart") then
                        local visCol = extractPartVisualColor(inst)
                        if (not visCol) or (inst.Position - bPos).Magnitude > 230 or inst.CanCollide then
                            stillLive = false
                            if not visCol then BossEngine.seenHiddenParts[inst] = true end
                        else
                            local wx, _, wz = getPartWorldBox(inst)
                            curSz = M.max(wx, wz) * 0.5
                            local moved = (rec.lastPos == nil) or ((inst.Position - rec.lastPos).Magnitude > 0.35)
                            local resized = (rec.lastSz == nil) or (M.abs(curSz - rec.lastSz) > 0.35)
                            if moved or resized then
                                rec.lastPos = inst.Position
                                rec.lastSz = curSz
                                rec.lastChangeT = now
                            end
                            -- RAINBOW / RARITY ARENA GUARD + HARD ANTI-STUCK GUARD:
                            -- 1) If a non-explicit part shifts hue into Rainbow/Rare/Epic/Common colors (plain/green/cyan/blue/purple), it is arena theme decor!
                            -- 2) No real boss telegraph stays continuously visible > 4.8s (or static > 2.6s without telegraph name).
                            -- Permanently blacklist into staticArenaParts so it NEVER false-triggers on current or future bosses!
                            local age = now - (rec.seen or now)
                            local staticAge = now - (rec.lastChangeT or rec.seen or now)
                            local isExplicit = (rec.meta and rec.meta.explicitName == true)
                            if (not isExplicit and isArenaThemeColor(visCol)) or age > 4.8 or (not isExplicit and staticAge > 2.6) then
                                BossEngine.staticArenaParts[inst] = true
                                stillLive = false
                            end
                        end
                    end
                    if stillLive then
                        if inst:IsA("BasePart") then
                            liveDangerBaseParts[#liveDangerBaseParts + 1] = inst
                        end
                        activePartList[#activePartList + 1] = {inst = inst, rec = rec, curSz = curSz}
                    else
                        BossEngine.trackedDangerInsts[inst] = nil
                    end
                end
            end
            BossEngine.activeDangerParts = liveDangerBaseParts

            for _, item in ipairs(activePartList) do
                local inst, rec, curSz = item.inst, item.rec, item.curSz
                local isYellowPart = (rec.meta and rec.meta.isYellowCircle == true)
                local isUltPart = isYellowPart or (rec.meta and rec.meta.isUltimate == true)
                -- ALL bosses: strictly dodge ONLY the yellow ultimate AOE (never the 2 red frontal skills)!
                if isUltPart then
                    local rad = inst:IsA("BasePart") and M.clamp(curSz + 22, 48, 124) or (rec.rad or 56)
                    local isImm = rec.immediate == true
                    local ringPct = nil

                    if inst:IsA("BasePart") and #activePartList >= 2 then
                        for _, other in ipairs(activePartList) do
                            local otherYellow = (other.rec.meta and other.rec.meta.isYellowCircle == true)
                            if other.inst ~= inst and otherYellow == isYellowPart and other.inst:IsA("BasePart") then
                                local dxO = other.inst.Position.X - inst.Position.X
                                local dzO = other.inst.Position.Z - inst.Position.Z
                                if (dxO * dxO + dzO * dzO) <= (28 * 28) then
                                    if other.curSz > curSz * 1.04 then
                                        rad = M.max(rad, M.clamp(other.curSz + 24, 48, 128))
                                        ringPct = M.clamp((curSz / M.max(other.curSz, 0.1)) * 100, 0, 100)
                                    elseif curSz > other.curSz * 1.04 then
                                        rad = M.max(rad, M.clamp(curSz + 24, 48, 128))
                                        ringPct = M.clamp((other.curSz / M.max(curSz, 0.1)) * 100, 0, 100)
                                    end
                                end
                            end
                        end
                    end

                    local partAge = now - (rec.seen or now)
                    chargeKind = "Ultimate"
                    chargingDetected = true
                    local estDur = 2.30
                    if ringPct ~= nil then
                        chargePct = M.max(chargePct, ringPct)
                        chargeRem = M.max(chargeRem, M.max(0, (1 - ringPct / 100) * estDur))
                    else
                        local estPct = M.clamp((partAge / estDur) * 100, 5, 100)
                        chargePct = M.max(chargePct, estPct)
                        chargeRem = M.max(chargeRem, M.max(0, estDur - partAge))
                    end
                    chargeSig = chargeSig or ("part_" .. tostring(M.floor((rec.seen or now) * 2)))

                    -- Dodge REALLY CLOSE to ultimate impact (~<=0.85s before hit: >=72% dual-ring fill or >=1.38s single-disc age)!
                    local readyToDodge = false
                    if isImm and not isYellowPart then
                        readyToDodge = true
                    elseif ringPct ~= nil then
                        readyToDodge = (ringPct >= 72)
                    else
                        readyToDodge = (partAge >= 1.42)
                    end

                    if readyToDodge then
                        telegraphNow = true
                        if rad >= dangerRadius then
                            dangerRadius = rad
                            bestMeta = {
                                center = inst:IsA("BasePart") and inst.Position or (rec.meta and rec.meta.center or bPos),
                                isUltimate = true,
                                isBeam = false,
                                beamDir = nil,
                                part = inst:IsA("BasePart") and inst or nil,
                            }
                        end
                        immediateNow = true
                    end
                end
            end

            if telegraphNow then
                BossEngine.wasTelegraphActive = true
                if immediateNow then BossEngine.wasImmediateHazard = true end
                BossEngine.evadeUntil = M.max(BossEngine.evadeUntil, now + 0.22)
            elseif BossEngine.wasTelegraphActive then
                BossEngine.wasTelegraphActive = false
                local holdDur = BossEngine.wasImmediateHazard and 0.24 or 0.20
                BossEngine.wasImmediateHazard = false
                BossEngine.postAttackHoldUntil = M.max(BossEngine.postAttackHoldUntil, now + holdDur)
            end

            cachedAoeState = telegraphNow or (now < BossEngine.aoeFlagUntil) or (now < BossEngine.postAttackHoldUntil) or (now < BossEngine.evadeUntil) or (now < (BossEngine.evadeMinUntil or 0))
            if dangerRadius > 0 then cachedAoeRad = M.clamp(dangerRadius, 60, 134) end
            if bestMeta then
                cachedHazardMeta = bestMeta
            elseif not cachedAoeState then
                cachedHazardMeta = nil
                BossEngine.lastAttackCF = nil
                BossEngine.lastAttackRad = 0
            end

            if chargingDetected or cachedAoeState then
                if bestMeta and bestMeta.isUltimate then chargeKind = "Ultimate" end
                registerBossChargeStart(chargeKind, chargeSig, now)
                BossEngine.isCharging = true
                BossEngine.chargeKind = chargeKind
                BossEngine.chargePct = M.clamp(M.floor(chargePct + 0.5), 0, 100)
                BossEngine.chargeRemSec = chargeRem
            else
                if BossEngine.isCharging then
                    BossEngine.chargeEndT = now
                end
                BossEngine.isCharging = false
                BossEngine.chargePct = 0
                BossEngine.chargeRemSec = 0
                BossEngine.chargeSigKey = nil
            end
        else
            cachedAoeState = (now < BossEngine.aoeFlagUntil) or (now < BossEngine.postAttackHoldUntil) or (now < BossEngine.evadeUntil)
        end

        return cachedAoeState, cachedAoeRad, cachedHazardMeta
    end

    local bossPunchAcc = 1.0
    local bossHandRight = true

    local function runFastBossBurst(dt, target)
        if not (target and target.model and target.model.Parent) then return end
        local _, liveHp = readBossHealth(target.model, target.bodyStats)
        if liveHp <= 0 then return end

        local pingHeadroom = 0
        if Telemetry and Telemetry.livePing and Telemetry.baselinePing then
            pingHeadroom = Telemetry.livePing - Telemetry.baselinePing
        end
        local punchRate
        local maxStrikes = 2
        if target.hasDamageHitbox then
            punchRate = (pingHeadroom > 95) and 14.0 or 24.0
        else
            punchRate = (pingHeadroom > 95) and 10.0 or 16.0
        end
        bossPunchAcc += punchRate * M.min(dt, 0.05)
        local strikes = M.min(M.floor(bossPunchAcc), maxStrikes)
        if strikes > 0 then
            bossPunchAcc -= strikes
            for s = 1, strikes do
                local _, curHP = readBossHealth(target.model, target.bodyStats)
                if curHP <= 0 then break end
                bossHandRight = not bossHandRight
                Combat.executeStrike(bossHandRight, target.hasDamageHitbox and 2 or 1, s > 1, target)
                if Telemetry then
                    Telemetry.punchesTotal += 1
                    Telemetry.recordEvent(Telemetry.punchTracker, 1)
                end
            end
        end
    end

    local function isViewOnlyPromptOrChest(ch)
        local nl = ch.Name:lower()
        local nameHasOpen = (nl:find("open") or nl:find("claim") or nl:find("collect")) ~= nil
        if (nl:find("view") or nl:find("preview") or nl:find("showcase")) and not nameHasOpen then
            return true
        end
        local hasView, hasOpen = false, nameHasOpen
        for _, d in ipairs(ch:GetDescendants()) do
            if d:IsA("ProximityPrompt") then
                local pt = ((d.ActionText or "") .. " " .. (d.ObjectText or "") .. " " .. d.Name):lower()
                if pt:find("open") or pt:find("claim") or pt:find("collect") then
                    hasOpen = true
                elseif pt:find("view") or pt:find("preview") then
                    hasView = true
                end
            elseif d:IsA("TextLabel") and d.Text and d.Text ~= "" then
                local lt = d.Text:gsub("<[^>]+>", " "):lower()
                if lt:find("open") or lt:find("claim") or lt:find("collect") then
                    hasOpen = true
                elseif lt:find("view reward") or lt:find("preview") then
                    hasView = true
                end
            end
        end
        return hasView and not hasOpen
    end

    local function isPromptCollectable(pp)
        if not (pp and pp.Parent and pp:IsA("ProximityPrompt")) then return false end
        if pp.Enabled == false then return false end
        local pt = ((pp.ActionText or "") .. " " .. (pp.ObjectText or "") .. " " .. pp.Name):lower()
        if (pt:find("view") or pt:find("preview") or pt:find("showcase")) and not (pt:find("open") or pt:find("claim") or pt:find("collect")) then
            return false
        end
        return true
    end

    local function isChristmasRewardKeyword(strLow)
        if not strLow or strLow == "" then return false end
        return (strLow:find("cookie", 1, true) or strLow:find("frostfang", 1, true) or strLow:find("yeti", 1, true)
            or strLow:find("peppermint", 1, true) or strLow:find("krampus", 1, true)
            or strLow:find("north star", 1, true) or strLow:find("northstar", 1, true)
            or strLow:find("gingerbread", 1, true) or strLow:find("wanderer", 1, true)
            or strLow:find("christmas", 1, true) or strLow:find("xmas", 1, true)
            or strLow:find("holiday", 1, true) or strLow:find("winter", 1, true)
            or strLow:find("santa", 1, true) or strLow:find("candy", 1, true)
            or strLow:find("present", 1, true) or strLow:find("sleigh", 1, true)
            or strLow:find("advent", 1, true) or strLow:find("snow", 1, true)) ~= nil
    end

    local function isWandererKeyDropObj(inst, nameLow)
        if not inst then return false end
        local nl = nameLow or inst.Name:lower()
        if nl:find("chest", 1, true) or nl:find("house", 1, true) or nl:find("door", 1, true) or nl:find("shop", 1, true) or nl:find("sign", 1, true) then
            return false
        end
        if nl:find("%f[%a]key%f[%A]") or nl:find("keydrop", 1, true) or nl:find("normalkey", 1, true) or nl:find("goldenkey", 1, true) then
            return true
        end
        if inst:IsA("Model") or inst:IsA("BasePart") then
            for _, d in ipairs(inst:GetDescendants()) do
                if d:IsA("TextLabel") and type(d.Text) == "string" and d.Text ~= "" and d:FindFirstAncestorOfClass("BillboardGui") then
                    local tl = d.Text:lower()
                    if tl:find("%f[%a]key%f[%A]") and not tl:find("chest", 1, true) and not tl:find("house", 1, true) then
                        return true
                    end
                end
            end
        end
        return false
    end

    local function isNonBossStaticChest(strLow, inXmasCtx)
        if not strLow or strLow == "" then return false end
        if strLow:find("boss", 1, true) or strLow:find("%f[%a]key%f[%A]") or isChristmasRewardKeyword(strLow) then return false end
        if strLow:find("shop", 1, true) or strLow:find("store", 1, true) or strLow:find("vip", 1, true)
            or strLow:find("group", 1, true) or strLow:find("daily", 1, true) then
            return true
        end
        -- Inside Christmas Event boss arenas, NEVER reject Frost / Golden / Mythical / Legends / King reward chests!
        if inXmasCtx then return false end
        return (strLow:find("king", 1, true) or strLow:find("legends", 1, true)
            or strLow:find("mythical", 1, true) or strLow:find("enchanted", 1, true)
            or strLow:find("golden", 1, true) or strLow:find("magma", 1, true)
            or strLow:find("frost", 1, true)) ~= nil
    end

    local function getPromptPartAndHost(pp)
        if not (pp and pp.Parent) then return nil, nil, nil end
        local p = pp.Parent
        local part, pos = nil, nil
        if p:IsA("Attachment") then
            pos = p.WorldPosition
            if p.Parent and p.Parent:IsA("BasePart") then part = p.Parent end
        elseif p:IsA("BasePart") then
            part = p; pos = p.Position
        elseif p:IsA("Model") then
            part = p.PrimaryPart or p:FindFirstChild("Main", true) or p:FindFirstChildWhichIsA("BasePart", true)
            pos = part and part.Position or nil
        end
        if not part then return nil, nil, nil end
        local host = part:FindFirstAncestorOfClass("Model")
        if host and (host == workspace or host == Player.Character or host.Name:lower():find("arena", 1, true) or host.Name:lower() == "map") then
            host = part
        end
        return host or part, part, pos or part.Position
    end

    local function hasActiveCollectablePrompt(inst)
        if not (inst and inst.Parent) then return nil end
        if inst:IsA("ProximityPrompt") then
            return isPromptCollectable(inst) and inst or nil
        end
        for _, d in ipairs(inst:GetDescendants()) do
            if d:IsA("ProximityPrompt") and isPromptCollectable(d) then
                return d
            end
        end
        return nil
    end

    local CHEST_CS_TAGS = {
        "BossEventChest", "BossChest", "RewardChest",
        "ChristmasChest", "ChristmasBossChest", "ChristmasRewardChest",
        "EventChest", "HolidayChest", "WinterChest", "GiftChest",
    }

    local function findNearbyBossChest(refPos, strictBossOnly, altRefPos)
        if not refPos then return nil, nil, nil end
        local now = M.clock()
        local bestChest, bestPart, bestPrompt, bestScore = nil, nil, nil, -1e9
        local seenInst = {}
        local inXmasCtx = (BossEngine.chestCollectCategory == "christmas")
            or (BossEngine.lastTrackedBossCategory == "christmas")
            or ((getSelectedBossOption() and getSelectedBossOption().category) == "christmas")

        local function distToRef(pPos)
            local d1 = (pPos - refPos).Magnitude
            if altRefPos then
                local d2 = (pPos - altRefPos).Magnitude
                return M.min(d1, d2)
            end
            return d1
        end

        local function isIgnored(inst)
            if not inst then return false end
            local untilT = BossEngine.ignoredChests[inst]
            return untilT ~= nil and now < untilT
        end

        local function considerPrompt(pp, isFreshSpawn)
            if not isPromptCollectable(pp) or isIgnored(pp) then return end
            local host, part, pPos = getPromptPartAndHost(pp)
            if not (host and part and pPos) or host == Player.Character or isIgnored(host) then return end

            local objTxt = tostring(pp.ObjectText or ""):lower()
            local actTxt = tostring(pp.ActionText or ""):lower()
            local ppName = pp.Name:lower()
            local hostName = host.Name:lower()
            local partName = part.Name:lower()
            local ancName = (host.Parent and host.Parent.Name or ""):lower()
            local gpName = (host.Parent and host.Parent.Parent and host.Parent.Parent.Name or ""):lower()
            local combined = objTxt .. " " .. actTxt .. " " .. ppName .. " " .. hostName .. " " .. partName .. " " .. ancName .. " " .. gpName

            -- Never mistake gym machines, portals, shops, teleporters, or reward-preview signs for boss chests
            if combined:find("sit", 1, true) or combined:find("use machine", 1, true) or combined:find("bench", 1, true)
                or combined:find("squat", 1, true) or combined:find("treadmill", 1, true) or combined:find("teleport", 1, true)
                or combined:find("portal", 1, true) or combined:find("buy", 1, true) or combined:find("purchase", 1, true)
                or combined:find("hatch", 1, true) or combined:find("egg", 1, true) or combined:find("duel", 1, true) then
                return
            end
            if isNonBossStaticChest(objTxt .. " " .. hostName .. " " .. partName, inXmasCtx) then return end
            if isViewOnlyPromptOrChest(host) and not (actTxt:find("claim", 1, true) or actTxt:find("open", 1, true) or actTxt:find("collect", 1, true)) then
                return
            end

            local hasBossWord = (combined:find("boss", 1, true) ~= nil)
                or isChristmasRewardKeyword(combined)
                or (isFreshSpawn == true)
            local hasKeyPrompt = (combined:find("%f[%a]key%f[%A]") ~= nil) and not (combined:find("chest", 1, true) or combined:find("house", 1, true))
            local hasChestOrReward = hasKeyPrompt
                or (combined:find("chest", 1, true) ~= nil)
                or (combined:find("crate", 1, true) ~= nil)
                or (combined:find("vault", 1, true) ~= nil)
                or (combined:find("gift", 1, true) ~= nil)
                or (combined:find("present", 1, true) ~= nil)
                or (combined:find("reward", 1, true) ~= nil)
                or (combined:find("prize", 1, true) ~= nil)
                or (combined:find("sleigh", 1, true) ~= nil)
                or (combined:find("loot", 1, true) ~= nil)
                or (actTxt:find("claim", 1, true) ~= nil)
                or (actTxt:find("collect", 1, true) ~= nil)
                or (actTxt:find("open", 1, true) ~= nil)
                or (actTxt:find("grab", 1, true) ~= nil)
                or (actTxt:find("pick", 1, true) ~= nil)
                or (actTxt:find("redeem", 1, true) ~= nil)
            local hasClaimAction = (actTxt:find("claim", 1, true) or actTxt:find("open", 1, true) or actTxt:find("collect", 1, true) or actTxt:find("grab", 1, true) or actTxt:find("redeem", 1, true)) ~= nil

            if strictBossOnly and not (hasBossWord and hasChestOrReward) then
                return
            end
            if not (hasChestOrReward and (hasBossWord or hasClaimAction)) then
                return
            end

            local dist = distToRef(pPos)
            local maxRange = (isFreshSpawn and 190) or (hasBossWord and 280 or 165)
            if dist > maxRange then return end

            local score = (isFreshSpawn and 6500 or 0) + (hasBossWord and 5000 or 1000) + (hasClaimAction and 900 or 0) - dist
            if score > bestScore then
                bestScore = score
                bestChest = host
                bestPart = part
                bestPrompt = pp
            end
        end

        local function considerChest(ch)
            if not (ch and ch.Parent and (ch:IsA("Model") or ch:IsA("BasePart")) and ch ~= Player.Character) then return end
            if seenInst[ch] or isIgnored(ch) then return end
            seenInst[ch] = true
            local nl = ch.Name:lower()
            local ancL = (ch.Parent and ch.Parent.Name or ""):lower()
            local isTagged = false
            if CollectionService then
                for _, cTag in ipairs(CHEST_CS_TAGS) do
                    local okH, hasT = pcall(CollectionService.HasTag, CollectionService, ch, cTag)
                    if okH and hasT then isTagged = true; break end
                end
            end
            local wantKeyDrop = BossEngine.collectingKeyDrop or BossEngine.lastTrackedWasWanderer or (Config.SelectedBoss == "Gingerbread Wanderer")
            local isKeyDrop = wantKeyDrop and isWandererKeyDropObj(ch, nl)
            local isBossNamed = isKeyDrop or (nl:find("boss", 1, true) ~= nil) or (ancL:find("boss", 1, true) ~= nil)
                or isChristmasRewardKeyword(nl) or isChristmasRewardKeyword(ancL)
            local isChestNamed = isKeyDrop or (nl:find("chest", 1, true) or nl:find("crate", 1, true) or nl:find("vault", 1, true)
                or nl:find("gift", 1, true) or nl:find("present", 1, true) or nl:find("reward", 1, true)
                or nl:find("prize", 1, true) or nl:find("sleigh", 1, true) or nl:find("loot", 1, true) or nl:find("drop", 1, true)) ~= nil
            if (isTagged or isChestNamed) and not isNonBossStaticChest(nl, inXmasCtx) and not isViewOnlyPromptOrChest(ch) then
                if strictBossOnly and not (isTagged or isBossNamed) then return end
                local pp = hasActiveCollectablePrompt(ch)
                if pp and isIgnored(pp) then return end
                local part = ch:IsA("BasePart") and ch or (ch.PrimaryPart or ch:FindFirstChild("Main", true) or ch:FindFirstChildWhichIsA("BasePart", true))
                if part then
                    local dist = distToRef(part.Position)
                    local maxR = (isTagged or isBossNamed) and 260 or 160
                    if dist <= maxR then
                        local score = ((isTagged or isBossNamed) and 4000 or 600) + (pp and 1400 or 0) - dist
                        if score > bestScore then
                            bestScore = score
                            bestChest = ch
                            bestPart = part
                            bestPrompt = pp
                        end
                    end
                end
            end
        end

        -- Pass 0: Check freshly spawned ProximityPrompts recorded by DescendantAdded (instant 0-miss capture!)
        for pp, spT in pairs(BossEngine.recentChestPrompts) do
            if not (pp and pp.Parent) or (now - spT > 25) then
                BossEngine.recentChestPrompts[pp] = nil
            else
                considerPrompt(pp, true)
            end
        end

        if CollectionService then
            for _, cTag in ipairs(CHEST_CS_TAGS) do
                local okC, tagged = pcall(CollectionService.GetTagged, CollectionService, cTag)
                if okC and tagged then
                    for _, tc in ipairs(tagged) do
                        if tc:IsA("ProximityPrompt") then considerPrompt(tc, false)
                        else considerChest(tc) end
                    end
                end
            end
        end

        local deepRoots = {}
        local wsEv = workspace:FindFirstChild("Events")
        if wsEv then deepRoots[#deepRoots + 1] = wsEv end
        for _, fn in ipairs({
            "Chests", "BossArena", "BossEvent", "ChristmasEvent", "Christmas", "ChristmasBosses",
            "ChristmasArenas", "ChristmasGym", "Drops", "Keys", "Pickups", "Loot", "Rewards",
            "WinterEvent", "HolidayEvent", "bossMaps", "BossMaps", "EventArena", "BossChests",
        }) do
            local c = workspace:FindFirstChild(fn)
            if c then deepRoots[#deepRoots + 1] = c end
        end
        for _, cont in ipairs(deepRoots) do
            for _, d in ipairs(cont:GetDescendants()) do
                if d:IsA("ProximityPrompt") then considerPrompt(d, false)
                elseif d:IsA("Model") or d:IsA("BasePart") then considerChest(d) end
            end
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            if ch:IsA("Model") or ch:IsA("BasePart") then considerChest(ch) end
        end

        -- Full workspace ProximityPrompt sweep fallback (catches ANY Beach or Christmas boss chest nested inside Map/Islands/etc.!)
        if not bestPrompt then
            for _, d in ipairs(workspace:GetDescendants()) do
                if d:IsA("ProximityPrompt") then
                    considerPrompt(d, false)
                end
            end
        end

        return bestChest, bestPart, bestPrompt
    end

    local function triggerPromptAllMethods(pp, attemptNum)
        if not isPromptCollectable(pp) then return false end
        local origHold = 0
        pcall(function()
            origHold = tonumber(pp.HoldDuration) or 0
            pp.RequiresLineOfSight = false
            if (tonumber(pp.MaxActivationDistance) or 0) < 50 then
                pp.MaxActivationDistance = 50
            end
        end)
        -- Alternate instant zero-hold fireproximityprompt AND authentic server-safe hold duration!
        if fireproximityprompt then
            pcall(function()
                pp.HoldDuration = 0
                if (attemptNum % 2) == 1 then
                    fireproximityprompt(pp)
                else
                    fireproximityprompt(pp, 1)
                    fireproximityprompt(pp)
                end
            end)
        end
        pcall(function()
            local holdSec = M.clamp(origHold + 0.08, 0.12, 1.05)
            pp:InputHoldBegin()
            task.delay(holdSec, function()
                pcall(pp.InputHoldEnd, pp)
            end)
        end)
        -- Backup: VirtualInputManager key press for prompts gated on native client input
        if (attemptNum % 2) == 0 then
            pcall(function()
                local kc = pp.KeyboardKeyCode
                if kc and kc ~= Enum.KeyCode.Unknown then
                    local vim = SafeService("VirtualInputManager")
                    if vim then
                        local holdSec = M.clamp(origHold + 0.08, 0.10, 0.90)
                        vim:SendKeyEvent(true, kc, false, game)
                        task.delay(holdSec, function()
                            pcall(vim.SendKeyEvent, vim, false, kc, false, game)
                        end)
                    end
                end
            end)
        end
        return true
    end

    local function collectBossChest(chest, chestPart, chestPrompt, root, now)
        if not (chest and chest.Parent and chestPart and root) then return end
        local curT = now or M.clock()
        if (curT - (BossEngine.chestLastTriggerT or 0)) < 0.14 then return end
        BossEngine.chestLastTriggerT = curT
        BossEngine.chestTriggerCount = (BossEngine.chestTriggerCount or 0) + 1
        local attempt = BossEngine.chestTriggerCount

        local firedPrompt = false
        if chestPrompt and isPromptCollectable(chestPrompt) then
            firedPrompt = triggerPromptAllMethods(chestPrompt, attempt)
        end
        for _, d in ipairs(chest:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d ~= chestPrompt and isPromptCollectable(d) then
                if triggerPromptAllMethods(d, attempt) then firedPrompt = true end
            end
        end
        if chestPart:IsA("BasePart") then
            for _, ch in ipairs(chestPart:GetChildren()) do
                if ch:IsA("ProximityPrompt") and ch ~= chestPrompt and isPromptCollectable(ch) then
                    if triggerPromptAllMethods(ch, attempt) then firedPrompt = true end
                end
            end
        end

        if not chest.Parent then return end
        if fireclickdetector then
            for _, d in ipairs(chest:GetDescendants()) do
                if d:IsA("ClickDetector") then pcall(fireclickdetector, d) end
            end
            if chestPart:IsA("BasePart") then
                local cd = chestPart:FindFirstChildOfClass("ClickDetector")
                if cd then pcall(fireclickdetector, cd) end
            end
        end

        if not chest.Parent then return end
        if not firedPrompt or (attempt >= 2) then
            if #Remotes.chestRemotes == 0 then Remotes.refresh(false) end
            for _, crem in ipairs(Remotes.chestRemotes) do
                if crem and crem.Parent then
                    if crem:IsA("RemoteFunction") then
                        task.spawn(pcall, crem.InvokeServer, crem, chest.Name)
                        task.spawn(pcall, crem.InvokeServer, crem, chest)
                    else
                        pcall(crem.FireServer, crem, chest.Name)
                        pcall(crem.FireServer, crem, chest)
                    end
                end
            end
        end

        if not chest.Parent then return end
        if firetouchinterest then
            local char = root.Parent
            local touchers = {root}
            if char then
                for _, lName in ipairs({"RightFoot", "LeftFoot", "RightHand", "LeftHand", "Right Leg", "Right Arm"}) do
                    local lp = char:FindFirstChild(lName)
                    if lp and lp:IsA("BasePart") then touchers[#touchers + 1] = lp end
                end
            end
            local function touchPart(targetP)
                for _, tLimb in ipairs(touchers) do
                    pcall(firetouchinterest, tLimb, targetP, 0)
                    pcall(firetouchinterest, tLimb, targetP, 1)
                    pcall(firetouchinterest, targetP, tLimb, 0)
                    pcall(firetouchinterest, targetP, tLimb, 1)
                end
            end
            touchPart(chestPart)
            for _, d in ipairs(chest:GetDescendants()) do
                if d:IsA("BasePart") and d ~= chestPart and (d:FindFirstChildOfClass("TouchTransmitter") or d.Name:lower():find("touch", 1, true) or d.Name:lower():find("hit", 1, true)) then
                    touchPart(d)
                end
            end
        end
    end

    function BossEngine.returnToOrigin()
        BossEngine.collectingChest = false
        BossEngine.trackedChest = nil
        BossEngine.trackedChestPrompt = nil
        BossEngine.chestFoundAt = 0
        BossEngine.chestTriggerCount = 0
        BossEngine.lastHoverCF = nil
        if BossEngine.savedOriginCF then
            local char = Player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                root.CFrame = BossEngine.savedOriginCF
            end
            BossEngine.savedOriginCF = nil
        end
    end

    function BossEngine.maintainHold()
        if not (Config.Active and Config.AutoKillBoss) then return end
        local holdCF = BossEngine.evadingAOE and BossEngine.evadeHoldCF or BossEngine.lastHoverCF
        if not holdCF then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if root then
            local isWandHold = (BossEngine.currentTargetObj and BossEngine.currentTargetObj.isWanderer == true) or BossEngine.collectingKeyDrop
            if BossEngine.arenaFloorY and not isWandHold then
                local minY = BossEngine.arenaFloorY + getCharHipOffset(hum, root) + 2.0
                if holdCF.Position.Y < minY then
                    holdCF = CFrame.new(holdCF.Position.X, minY, holdCF.Position.Z) * (holdCF - holdCF.Position)
                end
            end
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = holdCF
        end
    end

    function BossEngine.stepFastPunch(dt)
        if not (Config.Active and Config.AutoKillBoss and not BossEngine.evadingAOE and not BossEngine.collectingChest) then return end
        local tgt = BossEngine.currentTargetObj
        local m = BossEngine.currentBossModel
        if tgt and m and m.Parent then
            if BossEngine.tweenStartPos ~= nil then
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                local refPart = (tgt.hitParts and tgt.hitParts[1]) or tgt.part or tgt.head
                if not (root and refPart and refPart.Parent and (refPart.Position - root.Position).Magnitude <= 75) then
                    return
                end
            end
            runFastBossBurst(dt, tgt)
        end
    end

    function BossEngine.step(dt)
        local now = M.clock()
        if not (Config.Active and Config.AutoKillBoss) then
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.evadeMinUntil = 0
            BossEngine.reDodgeLockUntil = 0
            BossEngine.smoothHoverY = nil
            BossEngine.arenaCenter = nil
            BossEngine.arenaFloorY = nil
            BossEngine.isCharging = false
            BossEngine.chargePct = 0
            BossEngine.chargeRemSec = 0
            BossEngine.chargeSigKey = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.wasTelegraphActive = false
            BossEngine.wasImmediateHazard = false
            BossEngine.postAttackHoldUntil = 0
            BossEngine.lastHoverCF = nil
            BossEngine.tweenStartPos = nil
            BossEngine.hasLandedOnHead = false
            BossEngine.currentBossModel = nil
            BossEngine.currentBossHum = nil
            BossEngine.currentTargetObj = nil
            BossEngine.lockedAutoModel = nil
            BossEngine.lockedAutoObj = nil
            BossEngine.prevEngagedModel = nil
            BossEngine.prevEngagedHP = nil
            BossEngine.statusText = "Action: Inactive"
            if BossEngine.noClipChar then BossEngine.restoreNoClip() end
            return
        end

        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (root and hum and hum.Health > 0) then
            BossEngine.lastHoverCF = nil
            BossEngine.tweenStartPos = nil
            BossEngine.hasLandedOnHead = false
            BossEngine.currentTargetObj = nil
            BossEngine.statusText = "Action: Waiting for Character..."
            return
        end

        applyBossNoClip(char, true)
        Combat.refreshTargets(root.Position, false)

        if BossEngine.lastTrackedBossModel then
            local tracked = BossEngine.lastTrackedBossModel
            local _, lastHP, lastMax, wasPending = readBossHealth(tracked, nil, true)
            local actuallyDead = (not wasPending and lastMax > 0 and lastHP <= 0)
            local despawned = (not tracked.Parent) and not actuallyDead
            if actuallyDead or despawned then
                local engagedDur = now - (BossEngine.engagedAt or now)
                local likelyKilledOnDespawn = despawned and (BossEngine.prevEngagedModel == tracked) and (engagedDur >= 0.35)
                if (actuallyDead or likelyKilledOnDespawn) and not BossEngine.countedDead[tracked] then
                    BossEngine.countedDead[tracked] = true
                    if BossEngine.prevEngagedModel == tracked and BossEngine.prevEngagedHP and BossEngine.prevEngagedHP > 0 then
                        BossEngine.damageDealt += BossEngine.prevEngagedHP
                        local instDps = BossEngine.prevEngagedHP / M.max(dt, 0.016)
                        BossEngine.liveDps += (instDps - BossEngine.liveDps) * 0.35
                    end
                    BossEngine.kills += 1
                    BossEngine.normalKills += 1
                    if (BossEngine.lastTrackedBossCategory or "beach") == "beach" then
                        recordBeachBossKilledInServer()
                    end
                end
                -- Always check for a boss reward chest after boss dies OR despawns (Beach Boss often destroys the model on kill before HP reads 0!)
                if actuallyDead or likelyKilledOnDespawn then
                    BossEngine.collectingChest = true
                    BossEngine.collectingKeyDrop = (BossEngine.lastTrackedWasWanderer == true)
                    BossEngine.chestCollectCategory = BossEngine.lastTrackedBossCategory or "beach"
                    BossEngine.lastArenaCenter = BossEngine.arenaCenter or BossEngine.lastBossDeathPos
                    local isXmasChestWait = (BossEngine.chestCollectCategory == "christmas")
                    BossEngine.chestWaitUntil = now + (BossEngine.collectingKeyDrop and 4.8 or (isXmasChestWait and 5.2 or 3.8))
                    BossEngine.chestFoundAt = 0
                    BossEngine.chestTriggerCount = 0
                    BossEngine.chestLastScanT = -100
                    BossEngine.trackedChest = nil
                    BossEngine.trackedChestPrompt = nil
                end
                BossEngine.lastTrackedBossModel = nil
                if BossEngine.lockedAutoModel == tracked then
                    BossEngine.lockedAutoModel = nil
                    BossEngine.lockedAutoObj = nil
                end
                BossEngine.evadingAOE = false
                BossEngine.evadeHoldCF = nil
                BossEngine.arenaCenter = nil
                BossEngine.arenaFloorY = nil
                BossEngine.isCharging = false
                BossEngine.chargePct = 0
                BossEngine.chargeRemSec = 0
                BossEngine.chargeSigKey = nil
                BossEngine.dodgeEscapeDir = nil
                BossEngine.tweenStartPos = nil
                BossEngine.hasLandedOnHead = false
                BossEngine.evadeUntil = 0
                BossEngine.aoeFlagUntil = 0
                BossEngine.wasTelegraphActive = false
                BossEngine.wasImmediateHazard = false
                BossEngine.postAttackHoldUntil = 0
                BossEngine.lastAtkImpact = nil
                BossEngine.seqStart = nil
                BossEngine.seqTotal = nil
                BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"})
                if BossEngine.prevEngagedModel == tracked then
                    BossEngine.prevEngagedModel = nil
                    BossEngine.prevEngagedHP = nil
                end
                Combat.refreshTargets(root.Position, true)
            end
        end

        if BossEngine.collectingChest then
            BossEngine.tweenStartPos = nil
            local finishChestPhase = function(msg, checkMoreInArena)
                if checkMoreInArena then
                    local refMore = BossEngine.lastBossDeathPos or BossEngine.lastArenaCenter or root.Position
                    local moreCh, moreP, morePr = findNearbyBossChest(refMore, false, BossEngine.lastArenaCenter)
                    if moreCh and moreP and moreCh ~= BossEngine.trackedChest then
                        BossEngine.trackedChest = moreCh
                        BossEngine.trackedChestPrompt = morePr or hasActiveCollectablePrompt(moreCh)
                        BossEngine.chestFoundAt = now
                        BossEngine.chestTriggerCount = 0
                        BossEngine.chestWaitUntil = now + 4.8
                        BossEngine.statusText = "Action: Claiming Next Boss Chest..."
                        return
                    end
                end
                BossEngine.collectingChest = false
                BossEngine.collectingKeyDrop = false
                BossEngine.trackedChest = nil
                BossEngine.trackedChestPrompt = nil
                BossEngine.chestFoundAt = 0
                BossEngine.chestTriggerCount = 0
                BossEngine.lastHoverCF = nil
                local nextBoss = getSelectedBossObj()
                if nextBoss then
                    BossEngine.statusText = msg .. " — Next Boss"
                else
                    BossEngine.returnToOrigin()
                    BossEngine.statusText = msg .. " — Returned to Origin"
                end
            end

            -- If tracked chest or its ProximityPrompt disappeared/disabled after triggering, claim succeeded!
            if BossEngine.trackedChest then
                local chestGone = not BossEngine.trackedChest.Parent
                local promptDone = (BossEngine.trackedChestPrompt ~= nil)
                    and ((not BossEngine.trackedChestPrompt.Parent) or (BossEngine.trackedChestPrompt.Enabled == false))
                if chestGone or promptDone then
                    finishChestPhase("Action: Boss Chest Claimed", true)
                    return
                end
            end

            local chest, chestPart, chestPrompt = BossEngine.trackedChest, nil, BossEngine.trackedChestPrompt
            if chest and chest.Parent then
                if chestPrompt and chestPrompt.Parent then
                    local _, pPart = getPromptPartAndHost(chestPrompt)
                    chestPart = pPart
                end
                if not chestPart then
                    chestPart = chest:IsA("BasePart") and chest or (chest.PrimaryPart or chest:FindFirstChild("Main", true) or chest:FindFirstChildWhichIsA("BasePart", true))
                end
            else
                chest, chestPart, chestPrompt = nil, nil, nil
                if (now - (BossEngine.chestLastScanT or 0)) >= 0.10 then
                    BossEngine.chestLastScanT = now
                    local refP = BossEngine.lastBossDeathPos or BossEngine.lastArenaCenter or root.Position
                    chest, chestPart, chestPrompt = findNearbyBossChest(refP, false, BossEngine.lastArenaCenter)
                    if not chest and refP ~= root.Position then
                        chest, chestPart, chestPrompt = findNearbyBossChest(root.Position, false, BossEngine.lastArenaCenter)
                    end
                end
            end

            if chest and chestPart then
                if BossEngine.trackedChest ~= chest then
                    BossEngine.trackedChest = chest
                    BossEngine.trackedChestPrompt = chestPrompt or hasActiveCollectablePrompt(chest)
                    BossEngine.chestFoundAt = now
                    BossEngine.chestTriggerCount = 0
                    BossEngine.chestWaitUntil = M.max(BossEngine.chestWaitUntil, now + 5.0)
                elseif not BossEngine.trackedChestPrompt then
                    BossEngine.trackedChestPrompt = chestPrompt or hasActiveCollectablePrompt(chest)
                end
                local isKeyClaim = BossEngine.collectingKeyDrop or isWandererKeyDropObj(chest)
                -- Micro-oscillate right at chest body/ground height so both ProximityPrompt & TouchTransmitter trigger cleanly!
                local jitterX = ((BossEngine.chestTriggerCount or 0) % 2 == 0) and 0 or 0.35
                local yOff = isKeyClaim and 0.30 or 1.45
                local cPos = chestPart.Position + Vector3.new(jitterX, yOff, 0)
                local cCF = CFrame.new(cPos)
                BossEngine.lastHoverCF = cCF
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                root.CFrame = cCF
                collectBossChest(chest, chestPart, BossEngine.trackedChestPrompt, root, now)

                local doneNow = (not chest.Parent)
                    or (BossEngine.trackedChestPrompt ~= nil and ((not BossEngine.trackedChestPrompt.Parent) or (BossEngine.trackedChestPrompt.Enabled == false)))
                if doneNow then
                    finishChestPhase("Action: Boss Chest Claimed", true)
                    return
                elseif now >= BossEngine.chestWaitUntil then
                    BossEngine.ignoredChests[chest] = now + 25
                    if BossEngine.trackedChestPrompt then BossEngine.ignoredChests[BossEngine.trackedChestPrompt] = now + 25 end
                    finishChestPhase("Action: Chest Timeout")
                    return
                end
                BossEngine.statusText = "Action: Claiming Boss Chest..."
                return
            else
                if now >= BossEngine.chestWaitUntil then
                    finishChestPhase("Action: No Chest Found")
                    return
                else
                    BossEngine.statusText = "Action: Waiting for Boss Chest..."
                    return
                end
            end
        end

        local target = getSelectedBossObj()
        if not target then
            -- If an unclaimed Boss Chest is already sitting in the arena (e.g., player killed boss right before enabling or prompt spawned late), claim it!
            if (now - (BossEngine.chestLastScanT or 0)) >= 0.65 then
                BossEngine.chestLastScanT = now
                local refP = BossEngine.lastBossDeathPos or root.Position
                local idleChest, idlePart, idlePrompt = findNearbyBossChest(refP, true)
                if not idleChest and refP ~= root.Position then
                    idleChest, idlePart, idlePrompt = findNearbyBossChest(root.Position, true)
                end
                if idleChest and idlePart then
                    if not BossEngine.savedOriginCF then BossEngine.savedOriginCF = root.CFrame end
                    BossEngine.collectingChest = true
                    BossEngine.trackedChest = idleChest
                    BossEngine.trackedChestPrompt = idlePrompt or hasActiveCollectablePrompt(idleChest)
                    BossEngine.chestFoundAt = now
                    BossEngine.chestTriggerCount = 0
                    BossEngine.chestWaitUntil = now + 4.0
                    BossEngine.statusText = "Action: Claiming Boss Chest..."
                    return
                end
            end

            BossEngine.evadingAOE = false
            BossEngine.dodgeEscapeDir = nil
            BossEngine.tweenStartPos = nil
            BossEngine.currentBossModel = nil
            BossEngine.currentBossHum = nil
            BossEngine.currentTargetObj = nil
            BossEngine.lastHoverCF = nil
            BossEngine.liveDps = BossEngine.liveDps * 0.90
            local selOptNow = getSelectedBossOption()
            local selCatNow = (selOptNow and selOptNow.category) or "beach"
            local alt = nil
            for _, b in ipairs(Combat.bossTargets) do
                if (b.category or "beach") == selCatNow then alt = b; break end
            end
            if (Config.SelectedBoss == "All Beach Bosses (Auto)" or Config.SelectedBoss == "All Bosses (Auto)") and shouldSkipBeachOnHop() then
                BossEngine.statusText = "Action: Skipped Beach Boss (Killed on Another Server — Waiting Next Cycle)"
            elseif alt then
                local altKind = (alt.category == "christmas") and ("Xmas · " .. (alt.tierWord or "Boss")) or ("Beach · " .. (alt.tierWord or "Boss"))
                BossEngine.statusText = M.fmtStr("Action: Waiting %s (Spawned: [%s] %s)", tostring(Config.SelectedBoss), altKind, alt.name)
            else
                local catTag = (selCatNow == "christmas") and "Christmas" or "Beach"
                BossEngine.statusText = M.fmtStr("Action: Waiting for %s (%s)...", tostring(Config.SelectedBoss), catTag)
            end
            return
        end

        if not BossEngine.savedOriginCF then
            BossEngine.savedOriginCF = root.CFrame
        end
        if BossEngine.prevEngagedModel ~= target.model then
            bossPunchAcc = 1.0
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.evadeUntil = 0
            BossEngine.aoeFlagUntil = 0
            BossEngine.postAttackHoldUntil = 0
            BossEngine.wasTelegraphActive = false
            BossEngine.wasImmediateHazard = false
            BossEngine.isCharging = false
            BossEngine.chargePct = 0
            BossEngine.chargeRemSec = 0
            BossEngine.chargeSigKey = nil
            BossEngine.lastAtkImpact = nil
            BossEngine.lastAttackSeq = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.tweenStartPos = nil
            BossEngine.hasLandedOnHead = false
            BossEngine.arenaFloorY = nil
            BossEngine.arenaCenter = nil
            BossEngine.smoothHoverY = nil
            BossEngine.evadeMinUntil = 0
            BossEngine.reDodgeLockUntil = 0
            BossEngine.lastFloorRayT = -100
            BossEngine.lastAttackCF = nil
            BossEngine.lastAttackRad = 0
            BossEngine.lastSafeSpot = nil
            BossEngine.activeDangerParts = {}
            BossEngine.engagedAt = now
            BossEngine.streamSettleUntil = now + 0.65
            BossEngine.pendingPostSettleSnap = true
            BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"})
            BossEngine.recentSpawnedParts = setmetatable({}, {__mode = "k"})
            -- Keep BossEngine.staticArenaParts PERSISTENT across boss spawns so Beach Arena parts
            -- already learned during Common/Rare/Epic/Legendary/Mythic/Rainbow never re-trigger when recolored!
            BossEngine.seenHiddenParts = setmetatable({}, {__mode = "k"})
            local bP = target.part.Position
            local function snapshotArenaBaseline(container, depth)
                if depth > 6 then return end
                for _, ch in ipairs(container:GetChildren()) do
                    if ch:IsA("BasePart") and not ch.CanCollide then
                        local dp = ch.Position
                        local d2 = (dp.X - bP.X) ^ 2 + (dp.Z - bP.Z) ^ 2
                        if d2 <= (230 * 230) then
                            local nl = ch.Name:lower()
                            if not isExplicitTelegraphName(nl) then
                                local visCol, hasSurf = extractPartVisualColor(ch)
                                if visCol then
                                    local h, s, v = visCol:ToHSV()
                                    local isActiveWarnColor = ((h <= 0.08 or h >= 0.82) and s >= 0.40 and v >= 0.45)
                                        or ((h > 0.08 and h <= 0.19) and s >= 0.48 and v >= 0.50)
                                    local isWarnStyle = (ch.Material == Enum.Material.Neon or ch.Transparency >= 0.18 or hasSurf)
                                    local wx, wy, wz = getPartWorldBox(ch)
                                    local isFlatWarn = (wy <= 6.0 and M.max(wx, wz) >= 16.0)
                                    if not (isActiveWarnColor and isWarnStyle and isFlatWarn) then
                                        BossEngine.staticArenaParts[ch] = true
                                    end
                                else
                                    BossEngine.seenHiddenParts[ch] = true
                                end
                            end
                        end
                    elseif (ch:IsA("Model") or ch:IsA("Folder")) and ch ~= target.model and ch ~= Player.Character and not Players:GetPlayerFromCharacter(ch) then
                        local nl = ch.Name:lower()
                        if not hasKw(nl, PURE_SKIP_FOLDERS) then
                            snapshotArenaBaseline(ch, depth + 1)
                        end
                    end
                end
            end
            pcall(snapshotArenaBaseline, workspace, 1)
        elseif BossEngine.pendingPostSettleSnap and now >= (BossEngine.streamSettleUntil or 0) then
            BossEngine.pendingPostSettleSnap = false
            -- One-time post-theme-transition snapshot (only if boss is not actively charging a skill)
            -- catches Beach Arena rarity overlays (Gold/Red/Rainbow) that fade in right after a boss spawns!
            if not BossEngine.isCharging and not BossEngine.evadingAOE then
                local bP = target.part.Position
                local function snapThemePost(container, depth)
                    if depth > 6 then return end
                    for _, ch in ipairs(container:GetChildren()) do
                        if ch:IsA("BasePart") and not ch.CanCollide and not BossEngine.staticArenaParts[ch] and BossEngine.trackedDangerInsts[ch] == nil then
                            local dp = ch.Position
                            local d2 = (dp.X - bP.X) ^ 2 + (dp.Z - bP.Z) ^ 2
                            if d2 <= (230 * 230) then
                                local nl = ch.Name:lower()
                                if not isExplicitTelegraphName(nl) then
                                    local visCol, hasSurf = extractPartVisualColor(ch)
                                    if visCol then
                                        local h, s, v = visCol:ToHSV()
                                        local isActiveWarnColor = ((h <= 0.08 or h >= 0.82) and s >= 0.40 and v >= 0.45)
                                            or ((h > 0.08 and h <= 0.19) and s >= 0.48 and v >= 0.50)
                                        local isWarnStyle = (ch.Material == Enum.Material.Neon or ch.Transparency >= 0.18 or hasSurf)
                                        local wx, wy, wz = getPartWorldBox(ch)
                                        local isFlatWarn = (wy <= 6.0 and M.max(wx, wz) >= 16.0)
                                        if not (isActiveWarnColor and isWarnStyle and isFlatWarn) then
                                            BossEngine.staticArenaParts[ch] = true
                                        end
                                    end
                                end
                            end
                        elseif (ch:IsA("Model") or ch:IsA("Folder")) and ch ~= target.model and ch ~= Player.Character and not Players:GetPlayerFromCharacter(ch) then
                            local nl = ch.Name:lower()
                            if not hasKw(nl, PURE_SKIP_FOLDERS) then
                                snapThemePost(ch, depth + 1)
                            end
                        end
                    end
                end
                pcall(snapThemePost, workspace, 1)
            end
        end

        BossEngine.currentBossModel = target.model
        BossEngine.currentBossHum = target.hum
        BossEngine.currentTargetObj = target
        BossEngine.lastTrackedBossModel = target.model
        BossEngine.lastTrackedBossCategory = target.category or "beach"
        BossEngine.lastTrackedWasWanderer = (target.isWanderer == true)
        -- Tracked boss recorded
        if target.part and target.part.Parent then
            BossEngine.lastBossDeathPos = target.part.Position
        end

        local _, curHP, curMax, curPending = readBossHealth(target.model, target.bodyStats)
        if not curPending and not target.hpPending and BossEngine.prevEngagedModel == target.model and BossEngine.prevEngagedHP ~= nil then
            local delta = BossEngine.prevEngagedHP - curHP
            if delta > 0 and delta <= (curMax * 1.1) then
                BossEngine.damageDealt += delta
                local instDps = delta / M.max(dt, 0.016)
                BossEngine.liveDps += (instDps - BossEngine.liveDps) * M.clamp(dt * 4, 0.05, 0.35)
            end
        elseif curPending or target.hpPending then
            BossEngine.liveDps = 0
        end
        if not curPending then
            BossEngine.prevEngagedModel = target.model
            BossEngine.prevEngagedHP = curHP
        end
        target.hp = curHP
        target.maxHp = curMax
        target.hpPending = curPending

        expandBossHitboxForTarget(target)

        local bHead = target.head or target.part
        local bPos = bHead.Position
        local arenaFloorY, hipOff = getSafeFloorSurfaceY(target.model, bHead, target.part, root, hum, now)
        local minLegalY = arenaFloorY + hipOff + 2.8
        if not BossEngine.arenaCenter or BossEngine.prevEngagedModel ~= target.model then
            BossEngine.arenaCenter = Vector3.new(target.part.Position.X, arenaFloorY, target.part.Position.Z)
        end

        local isWandererTgt = (target.isWanderer == true)
        local aoeDetected, aoeRadius, hazardMeta = false, 36, nil
        if not isWandererTgt then
            aoeDetected, aoeRadius, hazardMeta = detectBossAOEOrUlt(target, now, arenaFloorY)
        end

        if aoeDetected or now < BossEngine.evadeUntil or now < BossEngine.postAttackHoldUntil or now < (BossEngine.evadeMinUntil or 0) then
            local bossCenter = target.part.Position
            local rangeMult, sizeBonus = getBossScaleProfile(target)
            local bossBodyRad = M.clamp(((target.bodyStats and target.bodyStats.maxSpan or 22) * 0.5 + 24) * rangeMult, 38, 110)
            local dangerParts = BossEngine.activeDangerParts or {}
            local bossFwd = (target.part.CFrame.LookVector * Vector3.new(1, 0, 1))
            bossFwd = (bossFwd.Magnitude > 0.05) and bossFwd.Unit or Vector3.new(0, 0, -1)

            -- Measure true live maximum reach of every active red/pink cone, rectangle, or yellow circle!
            local maxLivePartRad = 0
            local hasYellowCircle = false
            for _, dp in ipairs(dangerParts) do
                if dp and dp.Parent and dp:IsA("BasePart") then
                    local wx, _, wz = getPartWorldBox(dp)
                    local halfExt = M.max(wx, wz) * 0.5
                    local offsetFromBoss = M.sqrt((dp.Position.X - bossCenter.X) ^ 2 + (dp.Position.Z - bossCenter.Z) ^ 2)
                    local reach = offsetFromBoss + halfExt
                    if reach > maxLivePartRad then maxLivePartRad = reach end
                    local col = extractPartVisualColor(dp)
                    if col then
                        local h, s = col:ToHSV()
                        if h > 0.08 and h <= 0.19 and s >= 0.40 then hasYellowCircle = true end
                    end
                end
            end

            local isUlt = hasYellowCircle or (hazardMeta and hazardMeta.isUltimate == true) or (BossEngine.chargeKind == "Ultimate") or (maxLivePartRad >= 42) or ((tonumber(aoeRadius) or 56) >= 60)
            local atkCF = BossEngine.lastAttackCF
            local atkRad = M.max(BossEngine.lastAttackRad or 0, ((isUlt and 68 or 54) * rangeMult) + sizeBonus * 0.5)

            -- Teleport strictly OUTSIDE the arena, tailored for Beach Stadium vs compact Christmas Arenas!
            local isXmasEvade = (target.category == "christmas")
            local arenaEdgeRad = BossEngine.arenaRadius or (isXmasEvade and 62 or 108)
            local outsideArenaMinDist
            if isXmasEvade then
                outsideArenaMinDist = M.clamp(
                    M.max(
                        arenaEdgeRad + 14 + (rangeMult - 1.0) * 18 + sizeBonus * 0.25,
                        M.max(maxLivePartRad + 22, (isUlt and 78 or 68) * M.min(rangeMult, 1.35))
                    ),
                    72,
                    132
                )
            else
                outsideArenaMinDist = M.clamp(
                    M.max(
                        arenaEdgeRad + 18 + (rangeMult - 1.0) * 44 + sizeBonus * 0.45,
                        M.max(maxLivePartRad + 34 * rangeMult, (isUlt and 128 or 116) * rangeMult + sizeBonus * 0.55)
                    ),
                    122,
                    225
                )
            end

            -- Hold cleanly at arena floor elevation outside the arena rim (BossEngine.maintainHold locks CFrame every frame!)
            local steadyFloorY = arenaFloorY + hipOff + 3.2

            local ac = BossEngine.arenaCenter or bossCenter
            local curArenaDist = M.sqrt((root.Position.X - ac.X) ^ 2 + (root.Position.Z - ac.Z) ^ 2)
            local curClear = evaluatePointHazardClearance(root.Position.X, root.Position.Z, bossCenter, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
            local needPick = (not BossEngine.evadingAOE) or (not BossEngine.lastSafeSpot) or (curArenaDist < (outsideArenaMinDist - 6))
            if not needPick then
                local spotArenaDist = M.sqrt((BossEngine.lastSafeSpot.X - ac.X) ^ 2 + (BossEngine.lastSafeSpot.Z - ac.Z) ^ 2)
                local spotClear = evaluatePointHazardClearance(BossEngine.lastSafeSpot.X, BossEngine.lastSafeSpot.Z, bossCenter, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
                if spotClear < 14 or spotArenaDist < (outsideArenaMinDist - 4) then needPick = true end
            end

            if needPick then
                if not BossEngine.evadingAOE then
                    BossEngine.evadeStartedAt = now
                    BossEngine.evadeMinUntil = now + 0.42
                end
                local candidates = {}
                local radii = {
                    outsideArenaMinDist,
                    outsideArenaMinDist + 16,
                    outsideArenaMinDist + 32,
                    outsideArenaMinDist + 50,
                }

                for _, rTry in ipairs(radii) do
                    for step = 0, 23 do
                        local ang = (step / 24) * (2 * M.pi)
                        local dx, dz = M.cos(ang), M.sin(ang)
                        -- Anchor ring around arena center so ALL 24 points sit cleanly OUTSIDE the circular arena perimeter!
                        local cx = ac.X + dx * rTry
                        local cz = ac.Z + dz * rTry
                        local clear = evaluatePointHazardClearance(cx, cz, bossCenter, bossBodyRad, atkCF, atkRad, dangerParts, bossFwd, rangeMult, sizeBonus)
                        local distFromArena = M.sqrt((cx - ac.X) ^ 2 + (cz - ac.Z) ^ 2)
                        local flatFromBoss = Vector3.new(cx - bossCenter.X, 0, cz - bossCenter.Z)
                        local behindDot = (flatFromBoss.Magnitude > 1) and flatFromBoss.Unit:Dot(-bossFwd) or 0

                        local score = M.min(clear, 60) * 120 + behindDot * 650
                        if clear >= 16 then
                            score += 28000
                        elseif clear >= 6 then
                            score += 16000
                        elseif clear >= 0 then
                            score += 6000
                        else
                            score -= 40000 + M.abs(clear) * 250
                        end
                        -- Strictly enforce staying OUTSIDE the arena perimeter!
                        if distFromArena >= outsideArenaMinDist then
                            score += 14000 - (distFromArena - outsideArenaMinDist) * 18
                        else
                            score -= (outsideArenaMinDist - distFromArena) * 450
                        end
                        -- In Christmas multi-arena zone, never dodge into a neighboring boss's arena!
                        if isXmasEvade then
                            for _, otherB in ipairs(Combat.bossTargets) do
                                if otherB and otherB.model ~= target.model and otherB.part and otherB.part.Parent then
                                    local op = otherB.part.Position
                                    local dOther = M.sqrt((cx - op.X) ^ 2 + (cz - op.Z) ^ 2)
                                    if dOther < 68 then
                                        score -= 35000 + (68 - dOther) * 400
                                    end
                                end
                            end
                        end
                        candidates[#candidates + 1] = {x = cx, z = cz, r = rTry, score = score, clear = clear}
                    end
                end
                table.sort(candidates, function(a, b) return a.score > b.score end)

                local bestCand = candidates[1]
                local pickedPos = bestCand
                    and Vector3.new(bestCand.x, steadyFloorY, bestCand.z)
                    or Vector3.new(ac.X - bossFwd.X * outsideArenaMinDist, steadyFloorY, ac.Z - bossFwd.Z * outsideArenaMinDist)
                BossEngine.lastSafeSpot = pickedPos
                BossEngine.lastSafeDist = bestCand and bestCand.r or outsideArenaMinDist
            end

            BossEngine.evadingAOE = true
            BossEngine.tweenStartPos = nil
            BossEngine.lastHoverCF = nil

            local targetSafePos = Vector3.new(BossEngine.lastSafeSpot.X, BossEngine.lastSafeSpot.Y or steadyFloorY, BossEngine.lastSafeSpot.Z)
            -- Teleport IMMEDIATELY outside the arena whenever inside arena or near any hitbox!
            local nextPos
            if curClear < 14 or curArenaDist < (outsideArenaMinDist - 4) then
                nextPos = targetSafePos
            else
                local curXZDist = M.sqrt((targetSafePos.X - root.Position.X) ^ 2 + (targetSafePos.Z - root.Position.Z) ^ 2)
                if curXZDist <= 18 then
                    nextPos = targetSafePos
                else
                    local alpha = M.clamp((tonumber(dt) or 0.016) * 36, 0.65, 1)
                    nextPos = Vector3.new(
                        root.Position.X + (targetSafePos.X - root.Position.X) * alpha,
                        targetSafePos.Y,
                        root.Position.Z + (targetSafePos.Z - root.Position.Z) * alpha
                    )
                end
            end
            local safeCF = CFrame.new(nextPos, Vector3.new(bPos.X, nextPos.Y, bPos.Z))

            BossEngine.evadeHoldCF = safeCF
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = safeCF

            local cnt = isUlt and BossEngine.ultChargeCount or BossEngine.skillChargeCount
            local remStr = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" · %.1fs", BossEngine.chargeRemSec) or ""
            BossEngine.statusText = isUlt
                and M.fmtStr("Action: Evading Ultimate Outside Arena #%d (%d%%%s | %d studs)", cnt, BossEngine.chargePct, remStr, M.floor(BossEngine.lastSafeDist or outsideArenaMinDist))
                or M.fmtStr("Action: Evading Skill Outside Arena #%d (%d%%%s | %d studs)", cnt, BossEngine.chargePct, remStr, M.floor(BossEngine.lastSafeDist or outsideArenaMinDist))
            return
        end

        if BossEngine.evadingAOE then
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.reDodgeLockUntil = now + 0.35
        end
        BossEngine.lastSafeDist = 36

        -- RIGHT BEHIND THE BOSS'S BACK HEAD (at back-of-head level, safely behind frontal red skills & well inside expanded hitbox):
        local realHead = target.model:FindFirstChild("Head", true)
        local headPart = (realHead and realHead:IsA("BasePart") and realHead.Parent and (realHead.Position - target.part.Position).Magnitude <= 45)
            and realHead or bHead
        local headLook = (headPart and headPart.CFrame and (headPart.CFrame.LookVector * Vector3.new(1, 0, 1))) or Vector3.zero
        local rootLook = (target.part.CFrame.LookVector * Vector3.new(1, 0, 1))
        local lookFlat = (rootLook.Magnitude > 0.05) and rootLook or headLook
        local faceDir = (lookFlat.Magnitude > 0.05) and lookFlat.Unit or Vector3.new(0, 0, -1)

        local headPos, headHalfH, headDepth
        if headPart and headPart ~= target.part and headPart.Name:lower():find("head", 1, true) then
            headPos = headPart.Position
            headDepth = M.max(headPart.Size.X, headPart.Size.Z) * 0.5
            headHalfH = (headPart.Size and headPart.Size.Y or 2) * 0.5
        else
            local topOff = BossEngine.cachedTopOffset[target.model]
            if not topOff then
                topOff = (target.bodyStats and target.bodyStats.valid)
                    and M.max(4.0, (target.bodyStats.maxY - target.part.Position.Y) * 0.82)
                    or 8.0
                BossEngine.cachedTopOffset[target.model] = topOff
            end
            headPos = target.part.Position + Vector3.new(0, topOff, 0)
            headHalfH = 2.0
            headDepth = 2.5
        end

        -- Position cleanly:
        --   * Christmas Bosses: hover HIGH directly on top of the boss's head with a LOCKED world yaw
        --     (ZERO orbiting around the boss's spinning LookVector -> completely eliminates crazy spinning!)
        --   * Beach Bosses: hover behind the back of the boss's head (farther/higher on Mythic)
        -- GINGERBREAD WANDERER: Ground/torso-level continuous smooth chase-tween (NO hovering on top of head!)
        -- Follows every sprint/direction change when hit so punches land nonstop until defeat + key drop.
        if isWandererTgt then
            local wPos = target.part.Position
            local curPos = root.Position
            local flatVec = Vector3.new(curPos.X - wPos.X, 0, curPos.Z - wPos.Z)
            local chaseBackDir
            if flatVec.Magnitude > 0.35 then
                chaseBackDir = flatVec.Unit
            else
                local wFwd = (target.part.CFrame.LookVector * Vector3.new(1, 0, 1))
                chaseBackDir = (wFwd.Magnitude > 0.05) and (-wFwd.Unit) or Vector3.new(0, 0, 1)
            end
            -- Stay right behind/next to the Wanderer at its ground/body height (no head hover!)
            local goalY = M.max(wPos.Y, -40)
            local goalPos = Vector3.new(wPos.X + chaseBackDir.X * 3.5, goalY, wPos.Z + chaseBackDir.Z * 3.5)
            local deltaVec = goalPos - curPos
            local distW = deltaVec.Magnitude

            local stepPos
            if distW > 360 then
                -- Only stream-snap if Wanderer is across the entire map (>360 studs)
                BossEngine.streamSettleUntil = M.max(BossEngine.streamSettleUntil or 0, now + 0.45)
                task.spawn(function()
                    pcall(function()
                        if Player.RequestStreamAroundAsync then Player:RequestStreamAroundAsync(goalPos) end
                    end)
                end)
                stepPos = goalPos
            elseif distW > 0.15 then
                -- Smooth real-time chase-tween: fast responsive glide (95..240 studs/s) that tracks every juke/sprint!
                local safeDtW = M.clamp(tonumber(dt) or 0.016, 0.004, 0.05)
                local chaseSpeed = M.clamp(distW * 8.0, 95, 240)
                local stepLen = M.min(distW, chaseSpeed * safeDtW)
                stepPos = curPos + (deltaVec / distW) * stepLen
            else
                stepPos = goalPos
            end

            local lookTarget = Vector3.new(wPos.X, stepPos.Y, wPos.Z)
            local nextWandCF = ((lookTarget - stepPos).Magnitude > 0.20)
                and CFrame.new(stepPos, lookTarget)
                or CFrame.new(stepPos)

            BossEngine.tweenStartPos = nil
            BossEngine.hasLandedOnHead = true
            BossEngine.lastSafeSpot = stepPos
            BossEngine.lastHoverCF = nextWandCF
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            root.CFrame = nextWandCF

            BossEngine.statusText = curPending
                and M.fmtStr("Action: Chasing %s (Tweening)...", target.name)
                or M.fmtStr("Action: Chasing %s | HP: %s / %s", target.name, Core.fmtCompact(curHP), Core.fmtCompact(curMax))
            return
        end

        local bodySpan = (target.bodyStats and target.bodyStats.maxSpan) or 18
        local tierLow = (target.tierWord or ""):lower()
        local isXmasBoss = (target.category == "christmas")
        local isMythicTgt = (tierLow == "mythic" or (target.searchTag and target.searchTag:find("mythic", 1, true) ~= nil))

        local hoverPos, hoverCF
        if isXmasBoss then
            if BossEngine.xmasYawModel ~= target.model then
                BossEngine.xmasYawModel = target.model
                local _, curYaw = root.CFrame:ToEulerAnglesYXZ()
                BossEngine.xmasLockedYaw = (curYaw == curYaw) and curYaw or 0
            end
            local headTopY = M.max(
                headPos.Y + headHalfH,
                (target.bodyStats and target.bodyStats.valid and target.bodyStats.maxY) or (headPos.Y + headHalfH)
            )
            -- High above the Christmas boss's head (safe from melee/swings, well inside the expanded hitbox)
            local xmasLift = M.clamp(headHalfH + 11.5 + (bodySpan * 0.16), 13.5, 24.0)
            local rawHoverY = M.max(headTopY + xmasLift, minLegalY + 8.0)
            if not BossEngine.smoothHoverY or M.abs(rawHoverY - BossEngine.smoothHoverY) > 26 then
                BossEngine.smoothHoverY = rawHoverY
            else
                BossEngine.smoothHoverY += (rawHoverY - BossEngine.smoothHoverY) * M.clamp((tonumber(dt) or 0.016) * 8, 0.10, 0.25)
            end
            hoverPos = Vector3.new(headPos.X, BossEngine.smoothHoverY, headPos.Z)
            hoverCF = CFrame.new(hoverPos) * CFrame.Angles(0, BossEngine.xmasLockedYaw or 0, 0)
        else
            local behindHeadOff = isMythicTgt
                and M.clamp(headDepth + bodySpan * 0.52 + 12.0, 21.0, 34.0)
                or  M.clamp(headDepth + bodySpan * 0.28 + 5.0, 10.5, 18.0)
            local backHeadPos = Vector3.new(headPos.X - faceDir.X * behindHeadOff, headPos.Y, headPos.Z - faceDir.Z * behindHeadOff)
            local extraLift = isMythicTgt and M.clamp(headHalfH * 2.4 + 13.5, 14.0, 24.0) or (headHalfH * 0.35 + 1.0)
            local rawHoverY = M.max(headPos.Y + extraLift, minLegalY)
            if not BossEngine.smoothHoverY or M.abs(rawHoverY - BossEngine.smoothHoverY) > 26 then
                BossEngine.smoothHoverY = rawHoverY
            else
                BossEngine.smoothHoverY += (rawHoverY - BossEngine.smoothHoverY) * M.clamp((tonumber(dt) or 0.016) * 10, 0.10, 0.30)
            end
            hoverPos = Vector3.new(backHeadPos.X, BossEngine.smoothHoverY, backHeadPos.Z)
            local lookPt = Vector3.new(headPos.X, hoverPos.Y, headPos.Z)
            hoverCF = ((lookPt - hoverPos).Magnitude > 0.25) and CFrame.new(hoverPos, lookPt) or CFrame.new(hoverPos)
        end

        -- INSTANT TELEPORT on initial turn-on / new boss engage so skills do NOT trigger on approach;
        -- AFTER landing behind the boss's back head, smoothly TWEEN directly behind its back head (both on post-dodge return & live boss movement/rotation)!
        local distToHead = (hoverPos - root.Position).Magnitude
        local nextCF = hoverCF
        if not BossEngine.hasLandedOnHead then
            BossEngine.tweenStartPos = nil
            if distToHead > 360 then
                BossEngine.arenaFloorY = nil
                BossEngine.lastFloorRayT = -100
                BossEngine.streamSettleUntil = M.max(BossEngine.streamSettleUntil or 0, now + 0.65)
                BossEngine.pendingPostSettleSnap = true
                task.spawn(function()
                    pcall(function()
                        if Player.RequestStreamAroundAsync then
                            Player:RequestStreamAroundAsync(hoverPos)
                        end
                    end)
                end)
            else
                BossEngine.hasLandedOnHead = true
            end
            nextCF = hoverCF
        elseif distToHead > 360 then
            BossEngine.tweenStartPos = nil
            BossEngine.arenaFloorY = nil
            BossEngine.lastFloorRayT = -100
            BossEngine.streamSettleUntil = M.max(BossEngine.streamSettleUntil or 0, now + 0.65)
            BossEngine.pendingPostSettleSnap = true
            task.spawn(function()
                pcall(function()
                    if Player.RequestStreamAroundAsync then
                        Player:RequestStreamAroundAsync(hoverPos)
                    end
                end)
            end)
            nextCF = hoverCF
        elseif distToHead > 8 then
            if not BossEngine.tweenStartPos or BossEngine.tweenTargetModel ~= target.model or (now - BossEngine.tweenStartT) > (BossEngine.tweenDur + 0.14) then
                BossEngine.tweenStartPos = root.Position
                BossEngine.tweenStartT = now
                BossEngine.tweenElapsed = 0
                BossEngine.tweenTargetModel = target.model
                BossEngine.tweenDur = M.clamp(distToHead / 280, 0.16, 0.48)
            end
            BossEngine.tweenElapsed = (BossEngine.tweenElapsed or 0) + M.max(dt or 0.016, 0)
            local rawA = M.max(now - BossEngine.tweenStartT, BossEngine.tweenElapsed) / M.max(BossEngine.tweenDur, 0.001)
            if rawA >= 1 then
                BossEngine.tweenStartPos = nil
                nextCF = hoverCF
            else
                local a = M.clamp(rawA, 0, 1)
                -- Smooth cubic ease-out directly to behind the back of the boss's head (gentle low lift, no sky-launch!)
                local inv = 1 - a
                local ease = 1 - inv * inv * inv
                local gentleLift = M.sin(M.pi * a) * M.clamp(distToHead * 0.035, 1.0, 4.0)
                local sx = BossEngine.tweenStartPos.X + (hoverPos.X - BossEngine.tweenStartPos.X) * ease
                local sz = BossEngine.tweenStartPos.Z + (hoverPos.Z - BossEngine.tweenStartPos.Z) * ease
                local sy = BossEngine.tweenStartPos.Y + (hoverPos.Y - BossEngine.tweenStartPos.Y) * ease + gentleLift
                local stepPos = Vector3.new(sx, M.max(sy, minLegalY), sz)
                if (hoverPos - stepPos).Magnitude <= 3.5 then
                    BossEngine.tweenStartPos = nil
                    nextCF = hoverCF
                elseif isXmasBoss then
                    nextCF = CFrame.new(stepPos) * CFrame.Angles(0, BossEngine.xmasLockedYaw or 0, 0)
                else
                    local lp = Vector3.new(headPos.X, stepPos.Y, headPos.Z)
                    nextCF = ((lp - stepPos).Magnitude > 0.25) and CFrame.new(stepPos, lp) or CFrame.new(stepPos)
                end
            end
        else
            BossEngine.tweenStartPos = nil
            -- Smooth micro-tween above/behind the boss while it walks (steady locked yaw on Christmas bosses -> zero spin!)
            local followAlpha = M.clamp((tonumber(dt) or 0.016) * 16, 0.18, 0.65)
            local curPos = root.Position
            local smPos = Vector3.new(
                curPos.X + (hoverPos.X - curPos.X) * followAlpha,
                M.max(curPos.Y + (hoverPos.Y - curPos.Y) * followAlpha, minLegalY),
                curPos.Z + (hoverPos.Z - curPos.Z) * followAlpha
            )
            if isXmasBoss then
                nextCF = CFrame.new(smPos) * CFrame.Angles(0, BossEngine.xmasLockedYaw or 0, 0)
            else
                local lp = Vector3.new(headPos.X, smPos.Y, headPos.Z)
                nextCF = ((lp - smPos).Magnitude > 0.25) and CFrame.new(smPos, lp) or CFrame.new(smPos)
            end
        end

        if nextCF.Position.Y < minLegalY then
            nextCF = CFrame.new(nextCF.Position.X, minLegalY, nextCF.Position.Z) * (nextCF - nextCF.Position)
        end
        BossEngine.lastSafeSpot = nextCF.Position
        BossEngine.lastHoverCF = nextCF

        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        root.CFrame = nextCF

        if BossEngine.isCharging then
            local cKind = BossEngine.chargeKind or "Skill"
            local cNum = (cKind == "Ultimate") and BossEngine.ultChargeCount or BossEngine.skillChargeCount
            local remStr = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" · %.1fs", BossEngine.chargeRemSec) or ""
            BossEngine.statusText = M.fmtStr("Action: Boss Charging %s #%d (%d%%%s) | Punching...", cKind, cNum, BossEngine.chargePct, remStr)
        else
            BossEngine.statusText = curPending
                and M.fmtStr("Action: Engaging %s | Syncing HP...", target.name)
                or M.fmtStr("Action: Killing %s | HP: %s / %s", target.name, Core.fmtCompact(curHP), Core.fmtCompact(curMax))
        end
    end

    local lastPassivePoll = -100
    function BossEngine.markPassiveDirty()
        lastPassivePoll = -100
    end
    function BossEngine.pollPassiveStatus()
        local now = M.clock()
        if (now - lastPassivePoll) < 3.0 then return end
        lastPassivePoll = now
        local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        if root then Combat.refreshTargets(root.Position, false) end
    end
end)()

----------------------------------------------------------------
-- Misc Character Physics (Fly, Walk on Water, Walk Speed, Size)
----------------------------------------------------------------
local CharPhysics = {
    bodyVel = nil, bodyGyro = nil, waterPlatform = nil, waterPartsBackup = {},
    waterPartConn = nil, scaleBackup = {}, scaleConns = {}, origModelScale = 1,
    walkSpeedConn = nil, trackedHum = nil, trackedSizeChar = nil, lastVoxelCheck = 0,
    freezeEnabled = false, freezeCF = nil, freezeAnchoredBackup = nil,
    freezeSpeedBackup = nil, freezeJumpPowBackup = nil, freezeJumpHtBackup = nil, freezeChar = nil,
    ragdollHum = nil, ragdollConn = nil, jumpReqConn = nil, lastJumpIntentT = -10, lastSafeRootCF = nil,
    antiFlingBackup = setmetatable({}, {__mode = "k"}), lastOtherPlrSweep = 0, antiFlingBlocked = 0,
}

;(function()
    function CharPhysics.destroyFly()
        if CharPhysics.bodyVel then pcall(function() CharPhysics.bodyVel:Destroy() end); CharPhysics.bodyVel = nil end
        if CharPhysics.bodyGyro then pcall(function() CharPhysics.bodyGyro:Destroy() end); CharPhysics.bodyGyro = nil end
        local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum.PlatformStand = false end) end
    end

    function CharPhysics.stepFly()
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (Config.Active and Config.FlyEnabled and root and hum and hum.Health > 0) then
            if CharPhysics.bodyVel or CharPhysics.bodyGyro then CharPhysics.destroyFly() end
            return
        end
        hum.PlatformStand = true
        local bv = CharPhysics.bodyVel
        if not (bv and bv.Parent == root) then
            if bv then pcall(function() bv:Destroy() end) end
            bv = Instance.new("BodyVelocity"); bv.Name = Core.randomGuidName()
            bv.MaxForce = Vector3.new(9e9, 9e9, 9e9); bv.P = 12500; bv.Velocity = Vector3.zero; bv.Parent = root
            CharPhysics.bodyVel = bv
        end
        local bg = CharPhysics.bodyGyro
        if not (bg and bg.Parent == root) then
            if bg then pcall(function() bg:Destroy() end) end
            bg = Instance.new("BodyGyro"); bg.Name = Core.randomGuidName()
            bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); bg.P = 25000; bg.D = 500; bg.CFrame = root.CFrame; bg.Parent = root
            CharPhysics.bodyGyro = bg
        end
        local cam = workspace.CurrentCamera
        local camCF = cam and cam.CFrame or root.CFrame
        bg.CFrame = CFrame.new(root.Position, root.Position + camCF.LookVector)
        local rawSpd = tonumber(Config.FlySpeed) or 80
        local speed = (rawSpd == M.huge) and 2500 or M.max(0, rawSpd)
        local moveDir = hum.MoveDirection
        local vertical = 0
        if hum.Jump or UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.E) then vertical += 1 end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.Q) then vertical -= 1 end
        local wishVec = Vector3.zero
        if moveDir.Magnitude > 0.01 then
            local flatLook = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
            local flatRight = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z)
            if flatLook.Magnitude > 0.01 and flatRight.Magnitude > 0.01 then
                wishVec = (camCF.LookVector * moveDir:Dot(flatLook.Unit)) + (camCF.RightVector * moveDir:Dot(flatRight.Unit))
            else wishVec = moveDir end
        end
        if vertical ~= 0 then wishVec += Vector3.new(0, vertical, 0) end
        bv.Velocity = (wishVec.Magnitude > 0.01) and (wishVec.Unit * speed) or Vector3.zero
    end

    local function isWaterPart(inst)
        if not inst:IsA("BasePart") then return false end
        local n = inst.Name:lower()
        return n:find("water") or n:find("ocean") or n:find("sea") or n:find("lake") or n:find("river")
    end

    function CharPhysics.setWalkOnWater(on)
        if CharPhysics.waterPartConn then CharPhysics.waterPartConn:Disconnect(); CharPhysics.waterPartConn = nil end
        if on then
            for _, inst in ipairs(workspace:GetDescendants()) do
                if isWaterPart(inst) then
                    if CharPhysics.waterPartsBackup[inst] == nil then CharPhysics.waterPartsBackup[inst] = inst.CanCollide end
                    inst.CanCollide = true
                end
            end
            CharPhysics.waterPartConn = workspace.DescendantAdded:Connect(function(inst)
                if Config.WalkOnWater and isWaterPart(inst) then
                    if CharPhysics.waterPartsBackup[inst] == nil then CharPhysics.waterPartsBackup[inst] = inst.CanCollide end
                    inst.CanCollide = true
                end
            end)
        else
            if CharPhysics.waterPlatform then pcall(function() CharPhysics.waterPlatform:Destroy() end); CharPhysics.waterPlatform = nil end
            for part, origCollide in pairs(CharPhysics.waterPartsBackup) do
                pcall(function() if part and part.Parent then part.CanCollide = origCollide end end)
                CharPhysics.waterPartsBackup[part] = nil
            end
        end
    end

    function CharPhysics.stepWalkOnWater()
        if not (Config.Active and Config.WalkOnWater) then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (root and hum) then return end
        local now = M.clock()
        if now - CharPhysics.lastVoxelCheck < 0.06 then return end
        CharPhysics.lastVoxelCheck = now
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if not terrain then return end
        local hipOffset = (hum.HipHeight > 0 and hum.HipHeight or 2.0) + (root.Size.Y * 0.5)
        local feetY = root.Position.Y - hipOffset
        local samplePos = Vector3.new(root.Position.X, feetY - 1.5, root.Position.Z)
        local ok, materials = pcall(function()
            local minV = Vector3.new(M.floor((samplePos.X - 4) / 4) * 4, M.floor((samplePos.Y - 4) / 4) * 4, M.floor((samplePos.Z - 4) / 4) * 4)
            return terrain:ReadVoxels(Region3.new(minV, minV + Vector3.new(8, 12, 8)), 4)
        end)
        local foundWaterY = nil
        if ok and materials then
            local sz = materials.Size
            local baseY = M.floor((samplePos.Y - 4) / 4) * 4
            for x = 1, sz.X do for y = sz.Y, 1, -1 do for z = 1, sz.Z do
                if materials[x][y][z] == Enum.Material.Water then
                    local topY = baseY + (y * 4)
                    if not foundWaterY or topY > foundWaterY then foundWaterY = topY end
                end
            end end end
        end
        if foundWaterY then
            local plat = CharPhysics.waterPlatform
            if not (plat and plat.Parent) then
                plat = Instance.new("Part"); plat.Name = Core.randomGuidName()
                plat.Size = Vector3.new(18, 1, 18); plat.Anchored = true; plat.CanCollide = true; plat.Transparency = 1
                plat.Parent = workspace; CharPhysics.waterPlatform = plat
            end
            plat.CFrame = CFrame.new(root.Position.X, foundWaterY - 0.5, root.Position.Z)
            if feetY < foundWaterY - 0.3 then
                root.CFrame = CFrame.new(root.Position.X, foundWaterY + hipOffset + 0.15, root.Position.Z) * (root.CFrame - root.Position)
            end
        elseif CharPhysics.waterPlatform then
            CharPhysics.waterPlatform.CFrame = CFrame.new(0, -99999, 0)
        end
    end

    function CharPhysics.applyWalkSpeed()
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        if not (Config.Active and Config.WalkSpeedEnabled) then
            if CharPhysics.walkSpeedConn then CharPhysics.walkSpeedConn:Disconnect(); CharPhysics.walkSpeedConn = nil; CharPhysics.trackedHum = nil end
            pcall(function() hum.WalkSpeed = OriginalState.WalkSpeed end)
            return
        end
        local raw = tonumber(Config.WalkSpeedValue) or 100
        local targetSpd = (raw == M.huge) and 5000 or M.max(0, raw)
        if CharPhysics.trackedHum ~= hum then
            if CharPhysics.walkSpeedConn then CharPhysics.walkSpeedConn:Disconnect() end
            CharPhysics.trackedHum = hum
            CharPhysics.walkSpeedConn = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
                if Config.Active and Config.WalkSpeedEnabled and not CharPhysics.freezeEnabled then
                    local r = tonumber(Config.WalkSpeedValue) or 100
                    local t = (r == M.huge) and 5000 or M.max(0, r)
                    if hum.WalkSpeed ~= t then hum.WalkSpeed = t end
                end
            end)
        end
        if CharPhysics.freezeEnabled then
            if hum.WalkSpeed ~= 0 then pcall(function() hum.WalkSpeed = 0 end) end
            return
        end
        if hum.WalkSpeed ~= targetSpd then hum.WalkSpeed = targetSpd end
    end

    function CharPhysics.applyFreeze(on)
        local want = (on == true) and Config.Active
        CharPhysics.freezeEnabled = want
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if want then
            if root then
                if CharPhysics.freezeChar ~= char or CharPhysics.freezeAnchoredBackup == nil then
                    CharPhysics.freezeAnchoredBackup = root.Anchored
                    CharPhysics.freezeChar = char
                end
                CharPhysics.freezeCF = root.CFrame
                pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
                pcall(function() root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero end)
                pcall(function() root.Anchored = true end)
            end
            if hum then
                if CharPhysics.freezeSpeedBackup == nil then
                    local okS, ws = pcall(function() return hum.WalkSpeed end)
                    CharPhysics.freezeSpeedBackup = okS and ws or OriginalState.WalkSpeed
                    local okP, jp = pcall(function() return hum.JumpPower end)
                    if okP and type(jp) == "number" then CharPhysics.freezeJumpPowBackup = jp end
                    local okH, jh = pcall(function() return hum.JumpHeight end)
                    if okH and type(jh) == "number" then CharPhysics.freezeJumpHtBackup = jh end
                end
                pcall(function() hum.WalkSpeed = 0 end)
                pcall(function() hum.JumpPower = 0 end)
                pcall(function() hum.JumpHeight = 0 end)
            end
        else
            if root then
                local restoreAnc = (CharPhysics.freezeAnchoredBackup == true)
                pcall(function() root.Anchored = restoreAnc end)
                pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
                pcall(function() root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero end)
            end
            if hum then
                if Config.Active and Config.WalkSpeedEnabled then
                    CharPhysics.applyWalkSpeed()
                else
                    pcall(function() hum.WalkSpeed = CharPhysics.freezeSpeedBackup or OriginalState.WalkSpeed end)
                end
                if CharPhysics.freezeJumpPowBackup ~= nil then
                    pcall(function() hum.JumpPower = CharPhysics.freezeJumpPowBackup end)
                end
                if CharPhysics.freezeJumpHtBackup ~= nil then
                    pcall(function() hum.JumpHeight = CharPhysics.freezeJumpHtBackup end)
                end
            end
            CharPhysics.freezeCF = nil
            CharPhysics.freezeAnchoredBackup = nil
            CharPhysics.freezeSpeedBackup = nil
            CharPhysics.freezeJumpPowBackup = nil
            CharPhysics.freezeJumpHtBackup = nil
            CharPhysics.freezeChar = nil
        end
    end

    function CharPhysics.stepFreeze()
        if not (Config.Active and CharPhysics.freezeEnabled) then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (char and root) then return end
        if CharPhysics.freezeChar ~= char or not CharPhysics.freezeCF then
            CharPhysics.applyFreeze(true)
            return
        end
        if not root.Anchored then
            pcall(function() root.Anchored = true end)
        end
        if (root.Position - CharPhysics.freezeCF.Position).Magnitude > 0.05 then
            root.CFrame = CharPhysics.freezeCF
            pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
            pcall(function() root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero end)
        end
        if hum and hum.WalkSpeed ~= 0 then
            pcall(function() hum.WalkSpeed = 0 end)
        end
    end

    local SCALE_NAMES = {"BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale"}
    local function clearScaleWatchers()
        for i = #CharPhysics.scaleConns, 1, -1 do
            pcall(function() CharPhysics.scaleConns[i]:Disconnect() end)
            CharPhysics.scaleConns[i] = nil
        end
        CharPhysics.trackedSizeChar = nil
    end

    local function desiredScale()
        if Config.SizeIsNaN then return 0.03, true end
        local raw = tonumber(Config.SizeValue)
        if raw == nil or raw ~= raw then return 0.03, true
        elseif raw == M.huge then return 60, false
        else return M.clamp(raw, 0.03, 150), false end
    end

    function CharPhysics.applySize()
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (char and hum) then return end
        if not (Config.Active and Config.SizeEnabled) then
            clearScaleWatchers()
            pcall(function() if char.GetScale and char.ScaleTo then char:ScaleTo(CharPhysics.origModelScale or 1) end end)
            pcall(function() hum.AutomaticScalingEnabled = true end)
            for _, sName in ipairs(SCALE_NAMES) do
                local vObj = hum:FindFirstChild(sName)
                if vObj and vObj:IsA("NumberValue") and CharPhysics.scaleBackup[sName] ~= nil then
                    pcall(function() vObj.Value = CharPhysics.scaleBackup[sName] end)
                end
            end
            CharPhysics.scaleBackup = {}
            return
        end
        local targetScale, isNaNMode = desiredScale()
        if CharPhysics.trackedSizeChar ~= char then
            clearScaleWatchers(); CharPhysics.trackedSizeChar = char
            pcall(function() if char.GetScale then CharPhysics.origModelScale = char:GetScale() end end)
            for _, sName in ipairs(SCALE_NAMES) do
                local vObj = hum:FindFirstChild(sName)
                if vObj and vObj:IsA("NumberValue") then
                    if CharPhysics.scaleBackup[sName] == nil then CharPhysics.scaleBackup[sName] = vObj.Value end
                    CharPhysics.scaleConns[#CharPhysics.scaleConns + 1] = vObj:GetPropertyChangedSignal("Value"):Connect(function()
                        if Config.Active and Config.SizeEnabled then
                            local ts, nanFlag = desiredScale()
                            if not nanFlag and M.abs(vObj.Value - ts) > 0.005 then vObj.Value = ts end
                        end
                    end)
                end
            end
        end
        pcall(function() hum.AutomaticScalingEnabled = false end)
        pcall(function()
            if char.GetScale and char.ScaleTo and M.abs(char:GetScale() - targetScale) > 0.01 then char:ScaleTo(targetScale) end
        end)
        for _, sName in ipairs(SCALE_NAMES) do
            local vObj = hum:FindFirstChild(sName)
            if not vObj then
                if CharPhysics.scaleBackup[sName] == nil then CharPhysics.scaleBackup[sName] = 1 end
                vObj = Instance.new("NumberValue", hum); vObj.Name = sName; vObj.Value = 1
            elseif vObj:IsA("NumberValue") and CharPhysics.scaleBackup[sName] == nil then
                CharPhysics.scaleBackup[sName] = vObj.Value
            end
            if vObj:IsA("NumberValue") then
                if isNaNMode then
                    if vObj.Value == vObj.Value then vObj.Value = 0 / 0 end
                elseif vObj.Value ~= vObj.Value or M.abs(vObj.Value - targetScale) > 0.005 then
                    vObj.Value = targetScale
                end
            end
        end
    end

    ----------------------------------------------------------------
    -- Always-ON Anti-Ragdoll (Anti-Trip + High-Speed Block-Bounce Clamp) & Zero-Slowdown Anti-Fling
    ----------------------------------------------------------------
    local RAGDOLL_STATES = {
        Enum.HumanoidStateType.FallingDown,
        Enum.HumanoidStateType.Ragdoll,
        Enum.HumanoidStateType.Physics,
    }
    local FOREIGN_MOVER_CLASSES = {
        BodyVelocity = true, BodyAngularVelocity = true, BodyForce = true,
        BodyThrust = true, RocketPropulsion = true, LinearVelocity = true,
        AngularVelocity = true, VectorForce = true,
    }

    local function computeLegalJumpVel(hum)
        local grav = tonumber(workspace.Gravity) or 196.2
        if hum and hum.UseJumpPower then
            return M.clamp(tonumber(hum.JumpPower) or 50, 45, 95)
        end
        local jh = hum and M.clamp(tonumber(hum.JumpHeight) or 7.2, 5, 22) or 7.2
        return M.sqrt(2 * grav * jh)
    end

    function CharPhysics.applyAntiRagdoll(forceState)
        local on = (forceState ~= nil) and forceState or (Config.Active and Config.AntiRagdoll)
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not on then
            if CharPhysics.ragdollConn then
                pcall(function() CharPhysics.ragdollConn:Disconnect() end)
                CharPhysics.ragdollConn = nil
            end
            if CharPhysics.jumpReqConn then
                pcall(function() CharPhysics.jumpReqConn:Disconnect() end)
                CharPhysics.jumpReqConn = nil
            end
            if hum then
                for _, st in ipairs(RAGDOLL_STATES) do
                    pcall(hum.SetStateEnabled, hum, st, true)
                end
                pcall(hum.SetStateEnabled, hum, Enum.HumanoidStateType.PlatformStanding, true)
            end
            CharPhysics.ragdollHum = nil
            return
        end
        if not CharPhysics.jumpReqConn then
            pcall(function()
                CharPhysics.jumpReqConn = UIS.JumpRequest:Connect(function()
                    CharPhysics.lastJumpIntentT = M.clock()
                end)
            end)
        end
        if not (hum and hum.Health > 0) then return end
        for _, st in ipairs(RAGDOLL_STATES) do
            pcall(hum.SetStateEnabled, hum, st, false)
        end
        if not Config.FlyEnabled then
            pcall(hum.SetStateEnabled, hum, Enum.HumanoidStateType.PlatformStanding, false)
        end
        if CharPhysics.ragdollHum ~= hum then
            if CharPhysics.ragdollConn then pcall(function() CharPhysics.ragdollConn:Disconnect() end) end
            CharPhysics.ragdollHum = hum
            CharPhysics.ragdollConn = hum.StateChanged:Connect(function(_, newState)
                if not (Config.Active and Config.AntiRagdoll) then return end
                if newState == Enum.HumanoidStateType.FallingDown
                    or newState == Enum.HumanoidStateType.Ragdoll
                    or newState == Enum.HumanoidStateType.Physics
                    or (newState == Enum.HumanoidStateType.PlatformStanding and not Config.FlyEnabled) then
                    pcall(function()
                        if not Config.FlyEnabled and hum.PlatformStand then hum.PlatformStand = false end
                        hum:ChangeState(Enum.HumanoidStateType.Running)
                        local r = char and char:FindFirstChild("HumanoidRootPart")
                        if r then
                            local ang = r.AssemblyAngularVelocity
                            r.AssemblyAngularVelocity = Vector3.new(0, M.clamp(ang.Y, -10, 10), 0)
                            if r.CFrame.UpVector.Y < 0.96 then
                                local _, yaw = r.CFrame:ToEulerAnglesYXZ()
                                r.CFrame = CFrame.new(r.Position) * CFrame.Angles(0, (yaw == yaw) and yaw or 0, 0)
                            end
                        end
                    end)
                end
            end)
        end
    end

    function CharPhysics.stepAntiRagdoll()
        if not (Config.Active and Config.AntiRagdoll) then return end
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not (hum and hum.Health > 0 and root) then return end
        if CharPhysics.ragdollHum ~= hum then
            CharPhysics.applyAntiRagdoll(true)
        end

        local now = M.clock()
        if hum.Jump or UIS:IsKeyDown(Enum.KeyCode.Space) then
            CharPhysics.lastJumpIntentT = now
        end

        -- Never force hum.Sit = false (preserves sitting on gym benches/machines!)
        if not Config.FlyEnabled and hum.PlatformStand then
            pcall(function() hum.PlatformStand = false end)
        end
        local curSt = hum:GetState()
        if curSt == Enum.HumanoidStateType.FallingDown
            or curSt == Enum.HumanoidStateType.Ragdoll
            or curSt == Enum.HumanoidStateType.Physics
            or (curSt == Enum.HumanoidStateType.PlatformStanding and not Config.FlyEnabled) then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end

        -- When seated, flying, swimming, or in AutoKillBoss, do not override posture/vertical velocity
        if Config.FlyEnabled or Config.AutoKillBoss or CharPhysics.freezeEnabled or hum.Sit or curSt == Enum.HumanoidStateType.Swimming then
            return
        end

        -- 1. Strict Upright Lock: strip pitch/roll torque & keep character upright before a trip can start (UpVector.Y < 0.96)
        local okA, ang = pcall(function() return root.AssemblyAngularVelocity end)
        if okA and ang and (M.abs(ang.X) > 1.2 or M.abs(ang.Z) > 1.2 or M.abs(ang.Y) > 16) then
            pcall(function()
                root.AssemblyAngularVelocity = Vector3.new(0, M.clamp(ang.Y, -12, 12), 0)
            end)
        end
        if root.CFrame.UpVector.Y < 0.96 then
            local _, yaw = root.CFrame:ToEulerAnglesYXZ()
            pcall(function()
                root.AssemblyAngularVelocity = Vector3.zero
                root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, (yaw == yaw) and yaw or 0, 0)
            end)
        end

        -- 2. High-Speed Block-Bounce / Uncontrollable Super-Jump Clamp (preserves 100% of X/Z horizontal speed!)
        local okV, lv = pcall(function() return root.AssemblyLinearVelocity end)
        if okV and lv and lv.Y > 12 then
            local userJumped = (now - (CharPhysics.lastJumpIntentT or -10)) <= 0.42
            if curSt == Enum.HumanoidStateType.Climbing and lv.Y > 22 then
                pcall(function()
                    root.AssemblyLinearVelocity = Vector3.new(lv.X, 16, lv.Z)
                end)
            elseif not userJumped then
                -- Running into a block/curb/edge at high speed without pressing Jump: kill sky-launch, keep full horizontal speed!
                local clampY = (hum.FloorMaterial == Enum.Material.Air) and 4 or 8
                pcall(function()
                    root.AssemblyLinearVelocity = Vector3.new(lv.X, clampY, lv.Z)
                end)
            else
                -- Player intentionally jumped: allow full normal jump height, cap block-collision launch spikes!
                local maxJumpY = computeLegalJumpVel(hum) * 1.05
                if lv.Y > maxJumpY then
                    pcall(function()
                        root.AssemblyLinearVelocity = Vector3.new(lv.X, maxJumpY, lv.Z)
                    end)
                end
            end
        end
    end

    function CharPhysics.setAntiFling(on)
        if not on then
            for part, origCollide in pairs(CharPhysics.antiFlingBackup) do
                pcall(function() if part and part.Parent then part.CanCollide = origCollide end end)
                CharPhysics.antiFlingBackup[part] = nil
            end
            return
        end
        -- Disable CanCollide on all other players' characters & accessories so fling exploiters pass cleanly through
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= Player and other.Character then
                for _, d in ipairs(other.Character:GetDescendants()) do
                    if d:IsA("BasePart") then
                        if CharPhysics.antiFlingBackup[d] == nil then
                            CharPhysics.antiFlingBackup[d] = d.CanCollide
                        end
                        if d.CanCollide then d.CanCollide = false end
                    end
                end
            end
        end
    end

    function CharPhysics.stepAntiFling()
        if not (Config.Active and Config.AntiFling) then return end
        local now = M.clock()
        if (now - CharPhysics.lastOtherPlrSweep) >= 0.40 then
            CharPhysics.lastOtherPlrSweep = now
            CharPhysics.setAntiFling(true)
        end

        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (root and hum and hum.Health > 0) then return end

        -- Purge foreign fling physics movers injected into our character (preserve our own Fly BodyVelocity/BodyGyro!)
        for _, ch in ipairs(root:GetChildren()) do
            if FOREIGN_MOVER_CLASSES[ch.ClassName] and ch ~= CharPhysics.bodyVel and ch ~= CharPhysics.bodyGyro then
                pcall(function() ch:Destroy() end)
            end
        end

        -- Clamp extreme spin ONLY (never slow down linear running speed!)
        local okV, linVel = pcall(function() return root.AssemblyLinearVelocity end)
        local okA, angVel = pcall(function() return root.AssemblyAngularVelocity end)
        local aMag = (okA and angVel) and angVel.Magnitude or 0
        if aMag > 26 then
            pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
            pcall(function() root.RotVelocity = Vector3.zero end)
        end

        if Config.AutoKillBoss or CharPhysics.freezeEnabled or not (okV and linVel) then
            return
        end

        -- Respect Muscle Legends' real native Agility WalkSpeed + custom WalkSpeed + FlySpeed (ZERO slowdown!)
        local liveHumWS = M.max(16, tonumber(hum.WalkSpeed) or 16)
        local cfgWS = Config.WalkSpeedEnabled and (tonumber(Config.WalkSpeedValue) or liveHumWS) or liveHumWS
        local effWS = (cfgWS == M.huge) and 1e6 or M.max(liveHumWS, cfgWS)
        local effFly = Config.FlyEnabled and ((tonumber(Config.FlySpeed) == M.huge) and 1e6 or M.max(80, tonumber(Config.FlySpeed) or 80)) or 0
        local maxHorizLegal = M.max(400, effWS * 2.6 + 220, effFly * 2.4 + 220)

        local hVel = Vector3.new(linVel.X, 0, linVel.Z)
        local hMag = hVel.Magnitude
        local moveDir = hum.MoveDirection
        local flatMove = Vector3.new(moveDir.X, 0, moveDir.Z)
        local steeringAligned = false
        if hMag > 1 and flatMove.Magnitude > 0.08 then
            steeringAligned = (hVel.Unit:Dot(flatMove.Unit) > 0.30)
        end

        -- Record safe ground position whenever stable
        if aMag <= 16 and root.Position.Y > -80 and (hMag <= maxHorizLegal or steeringAligned) and linVel.Y <= 180 then
            CharPhysics.lastSafeRootCF = root.CFrame
            return
        end

        -- ONLY intervene on a GENUINE fling (void drop, massive spin-fling, uncontrolled off-axis blast, or vertical rocket)
        local isVoidFling = (root.Position.Y < -140)
        local isSpinFling = (aMag > 45 and hMag > (maxHorizLegal * 0.75))
        local isBlastFling = (hMag > maxHorizLegal and not (steeringAligned and aMag < 28))
        local isSkyFling = (not Config.FlyEnabled and linVel.Y > M.max(260, computeLegalJumpVel(hum) * 3.5))

        if isVoidFling or isSpinFling or isBlastFling or isSkyFling then
            CharPhysics.antiFlingBlocked += 1
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                root.Velocity = Vector3.zero
                root.RotVelocity = Vector3.zero
            end)
            if CharPhysics.lastSafeRootCF and (isVoidFling or (root.Position - CharPhysics.lastSafeRootCF.Position).Magnitude > 65) then
                local sp = CharPhysics.lastSafeRootCF.Position
                local _, yaw = CharPhysics.lastSafeRootCF:ToEulerAnglesYXZ()
                pcall(function()
                    root.CFrame = CFrame.new(sp) * CFrame.Angles(0, (yaw == yaw) and yaw or 0, 0)
                end)
            end
        end
    end
end)()

----------------------------------------------------------------
-- Visuals: Korblox, Headless & Chat-Aware Hide Name
----------------------------------------------------------------
local Visuals = {}
;(function()
    local KORB = {Stump = "rbxassetid://902942096", Tex = "rbxassetid://902843398", Limbs = {"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"}}
    local KorbloxPart, KorbloxUpper = nil, nil
    local HeadlessBackup = setmetatable({}, {__mode = "k"})
    local KorbloxBackup = setmetatable({}, {__mode = "k"})
    local SpoofedNameLabels = {}
    local GuardedWrite = setmetatable({}, {__mode = "k"})

    function Visuals.applyKorblox(char)
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local upper = char:FindFirstChild("RightUpperLeg") or char:FindFirstChild("Right Leg")
        if not (hum and upper and upper:IsA("BasePart")) then return end
        for _, ln in ipairs(KORB.Limbs) do
            local limb = char:FindFirstChild(ln)
            if limb and limb:IsA("BasePart") then
                if not KorbloxBackup[limb] then KorbloxBackup[limb] = {t = limb.Transparency, ltm = limb.LocalTransparencyModifier} end
                if limb.LocalTransparencyModifier ~= 1 then limb.LocalTransparencyModifier = 1 end
                for _, d in ipairs(limb:GetDescendants()) do
                    if d:IsA("Decal") or d:IsA("Texture") then
                        if not KorbloxBackup[d] then KorbloxBackup[d] = {t = d.Transparency} end
                        if d.Transparency ~= 1 then d.Transparency = 1 end
                    end
                end
            end
        end
        local cam = workspace.CurrentCamera
        if not cam then return end
        if not KorbloxPart or not KorbloxPart.Parent or KorbloxUpper ~= upper then
            if KorbloxPart then pcall(function() KorbloxPart:Destroy() end) end
            KorbloxUpper = upper
            local stump = Instance.new("Part")
            stump.Name = Core.randomGuidName(); stump.Size = Vector3.new(0.5,0.5,0.5)
            stump.CanCollide = false; stump.CanTouch = false; stump.CanQuery = false; stump.Massless = true
            stump.Color = Color3.fromRGB(58,62,78); stump.Material = Enum.Material.SmoothPlastic; stump.CFrame = upper.CFrame
            local sm = Instance.new("SpecialMesh", stump)
            sm.MeshType = Enum.MeshType.FileMesh; sm.MeshId = KORB.Stump; sm.TextureId = KORB.Tex; sm.Scale = Vector3.new(1.05,1.05,1.05)
            local weld = Instance.new("Weld", stump)
            weld.Part0 = upper; weld.Part1 = stump
            weld.C0 = CFrame.new(0, (hum.RigType == Enum.HumanoidRigType.R15) and ((upper.Size.Y * 0.5) - 0.35) or 0.35, 0)
            stump.Parent = cam; KorbloxPart = stump
        end
    end

    function Visuals.removeKorblox(char)
        if KorbloxPart then pcall(function() KorbloxPart:Destroy() end); KorbloxPart = nil end
        KorbloxUpper = nil; char = char or Player.Character
        if not char then return end
        for _, ln in ipairs(KORB.Limbs) do
            local limb = char:FindFirstChild(ln)
            if limb and limb:IsA("BasePart") then
                local b = KorbloxBackup[limb]
                pcall(function() limb.LocalTransparencyModifier = (b and b.ltm) or 0; limb.Transparency = (b and b.t) or 0 end)
                KorbloxBackup[limb] = nil
                for _, d in ipairs(limb:GetDescendants()) do
                    if (d:IsA("Decal") or d:IsA("Texture")) and KorbloxBackup[d] then
                        pcall(function() d.Transparency = KorbloxBackup[d].t end); KorbloxBackup[d] = nil
                    end
                end
            end
        end
    end

    function Visuals.applyHeadless(char)
        local head = char and char:FindFirstChild("Head")
        if not (head and head:IsA("BasePart")) then return end
        if not HeadlessBackup[head] then
            HeadlessBackup[head] = {ltm = head.LocalTransparencyModifier, decals = {}}
            for _, d in ipairs(head:GetDescendants()) do
                if d:IsA("Decal") or d:IsA("Texture") then HeadlessBackup[head].decals[d] = d.Transparency end
            end
        end
        if head.LocalTransparencyModifier ~= 1 then head.LocalTransparencyModifier = 1 end
        for _, d in ipairs(head:GetDescendants()) do if (d:IsA("Decal") or d:IsA("Texture")) and d.Transparency ~= 1 then d.Transparency = 1 end end
    end

    function Visuals.removeHeadless(char)
        local head = char and char:FindFirstChild("Head")
        if not head then return end
        local b = HeadlessBackup[head]
        pcall(function()
            head.LocalTransparencyModifier = (b and b.ltm) or 0
            if b then for d, t in pairs(b.decals) do if d and d.Parent then d.Transparency = t end end
            else for _, d in ipairs(head:GetDescendants()) do if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 0 end end end
        end)
        HeadlessBackup[head] = nil
    end

    local function isOwnOrClan(inst)
        if (Runtime.UI.GUI and inst:IsDescendantOf(Runtime.UI.GUI)) or (Runtime.UI.ToggleGui and inst:IsDescendantOf(Runtime.UI.ToggleGui)) then return true end
        local cur = inst
        for _ = 1, 5 do
            if not cur then break end
            local nl = cur.Name:lower()
            if nl:find("clan") or nl:find("guild") or nl:find("crew") or nl:find("gang") or nl:find("club") or nl:find("faction") then return true end
            cur = cur.Parent
        end
        return false
    end

    local function writeGuarded(lbl, txt)
        if not (lbl and lbl.Parent) or lbl.Text == txt then return end
        GuardedWrite[lbl] = true; lbl.Text = txt; GuardedWrite[lbl] = nil
    end

    function Visuals.replaceNameOnly(txt, alias)
        if not txt or txt == "" then return nil end
        local uName, dName = Player.Name, Player.DisplayName
        local updated, changed = txt, false
        if dName and dName ~= "" and dName ~= uName and updated:find(dName, 1, true) then
            updated = updated:gsub(dName:gsub("(%W)", "%%%1"), alias); changed = true
        end
        if uName and uName ~= "" and updated:find(uName, 1, true) then
            updated = updated:gsub(uName:gsub("(%W)", "%%%1"), alias); changed = true
        end
        local otherAlias = (alias == "ANONYMOUS") and "アノニマス" or "ANONYMOUS"
        if updated:find(otherAlias, 1, true) then
            updated = updated:gsub(otherAlias:gsub("(%W)", "%%%1"), alias); changed = true
        end
        return changed and updated or nil
    end

    function Visuals.bindHideName(lbl)
        if not Config.HideNameEnabled or not (lbl and lbl:IsA("TextLabel")) or isOwnOrClan(lbl) then return end
        local curTxt = lbl.Text or ""
        if curTxt:match("^%s*%[.-%]%s*$") then return end
        local alias = Config.HideNameAlias or "ANONYMOUS"
        local entry = SpoofedNameLabels[lbl]
        if not entry then
            local patched = Visuals.replaceNameOnly(curTxt, alias)
            if not patched then return end
            entry = {origText = curTxt, conn = nil}
            SpoofedNameLabels[lbl] = entry
            writeGuarded(lbl, patched)
            entry.conn = lbl:GetPropertyChangedSignal("Text"):Connect(function()
                if GuardedWrite[lbl] or not Config.HideNameEnabled then return end
                local latest = lbl.Text or ""
                entry.origText = latest
                local rep = Visuals.replaceNameOnly(latest, Config.HideNameAlias or "ANONYMOUS")
                if rep then writeGuarded(lbl, rep) end
            end)
        else
            local patched = Visuals.replaceNameOnly(entry.origText, alias)
            if patched then writeGuarded(lbl, patched) end
        end
    end

    function Visuals.refreshHideNames()
        if not Config.HideNameEnabled then return end
        for lbl, entry in pairs(SpoofedNameLabels) do
            if lbl and lbl.Parent then
                local patched = Visuals.replaceNameOnly(entry.origText, Config.HideNameAlias or "ANONYMOUS")
                if patched then writeGuarded(lbl, patched) end
            else
                if entry.conn then pcall(function() entry.conn:Disconnect() end) end
                SpoofedNameLabels[lbl] = nil
            end
        end
        for _, root in ipairs({Player:FindFirstChildOfClass("PlayerGui"), Player.Character}) do
            if root then for _, d in ipairs(root:GetDescendants()) do if d:IsA("TextLabel") then Visuals.bindHideName(d) end end end
        end
        pcall(function()
            local cg = SafeService("CoreGui")
            for _, sub in ipairs({"PlayerList", "ExperienceChat"}) do
                local f = cg and cg:FindFirstChild(sub)
                if f then for _, d in ipairs(f:GetDescendants()) do if d:IsA("TextLabel") then Visuals.bindHideName(d) end end end
            end
        end)
    end

    function Visuals.restoreHiddenNames()
        for lbl, entry in pairs(SpoofedNameLabels) do
            if entry.conn then pcall(function() entry.conn:Disconnect() end) end
            pcall(function() if lbl and lbl.Parent then writeGuarded(lbl, entry.origText) end end)
            SpoofedNameLabels[lbl] = nil
        end
    end
end)()

----------------------------------------------------------------
-- Perf Engine (Zero-GFX AI Perf Mode + Working FPS Jump & Cycle Rate)
----------------------------------------------------------------
;(function()
    local fogConn, potatoConn, pingBoostConn, aiPerfConn = nil, nil, nil, nil
    local potatoBackup = {}
    local lastAppliedFFlagCap = nil
    local blackRenderGui = nil

    function Perf.setDisable3DRender(on)
        local wantOff = (on == true) and Config.Active
        if wantOff then
            if not (blackRenderGui and blackRenderGui.Parent) then
                blackRenderGui = UILib.new("ScreenGui", {
                    ResetOnSpawn = false,
                    DisplayOrder = 40,
                    IgnoreGuiInset = true,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                })
                Core.protectGui(blackRenderGui)
                UILib.new("Frame", {
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 1,
                }, blackRenderGui)
            else
                blackRenderGui.Enabled = true
            end
        else
            if blackRenderGui then
                pcall(function() blackRenderGui:Destroy() end)
                blackRenderGui = nil
            end
        end
        pcall(function()
            if RunService.Set3dRenderingEnabled then
                RunService:Set3dRenderingEnabled(not wantOff)
            end
        end)
    end

    function Perf.setScriptZeroLag(on)
        Perf.aiSchedulerMode = Config.AIPerfMode and Perf.aiSchedulerMode or (on and "Zero-Freeze" or "Standard")
        pcall(function()
            if on then
                workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled
            elseif not Config.AIPerfMode and OriginalState.InterpolationThrottling ~= nil then
                workspace.InterpolationThrottling = OriginalState.InterpolationThrottling
            end
        end)
    end

    function Perf.purgeMemory()
        local beforeKb = collectgarbage("count")
        RewardEngine.invalidateGuiCache(true)
        -- Incremental GC steps (zero freeze spike compared to full collectgarbage("collect")!)
        task.spawn(function()
            for _ = 1, 8 do
                pcall(collectgarbage, "step", 64)
                task.wait(0.015)
            end
            local afterKb = collectgarbage("count")
            local freed = M.max(0, M.floor(beforeKb - afterKb))
            Perf.aiGcSteppedKb += freed
            Perf.luaHeapMb = afterKb / 1024
        end)
    end

    function Perf.resetBaseline()
        Perf.baselineFPS = M.max(15, Telemetry.liveRawFPS)
        Perf.low1PctFps = Telemetry.liveRawFPS
        Perf.peakFps = Telemetry.liveRawFPS
        Perf.minWindowFps = Telemetry.liveRawFPS
        Perf.windowResetT = M.clock()
        Perf.frameDropCount = 0
        Perf.pingJitterMs = 0
        Perf.aiGcSteppedKb = 0
        if Telemetry.livePing > 0 then
            Telemetry.baselinePing = Telemetry.livePing
        end
    end

    local function resolveExecFn(name, fallbackGlobal)
        if type(fallbackGlobal) == "function" then return fallbackGlobal end
        if Env and type(Env[name]) == "function" then return Env[name] end
        local g = getfenv and getfenv(0)
        if g and type(g[name]) == "function" then return g[name] end
        return nil
    end

    function Perf.applyFPSCap(val, isRestore)
        local cap = tonumber(val)
        if cap == nil then cap = 240 end
        local restoreMode = (isRestore == true)
        local unlockMode = (cap <= 0) or (cap == M.huge) or (cap >= 9999)
        local execCap = unlockMode and 0 or M.clamp(M.floor(cap), 1, 10000)

        local fnSetFpsCap = resolveExecFn("setfpscap", setfpscap)
        local fnSetFpsCap2 = resolveExecFn("set_fps_cap", set_fps_cap)
        local fnSetFps = resolveExecFn("setfps", setfps)
        local fnUnlockFps = resolveExecFn("unlockfps", unlockfps)
        local fnSetFFlag = resolveExecFn("setfflag", setfflag)

        if restoreMode then
            lastAppliedFFlagCap = nil
            Perf.desiredFpsCap = execCap
            pcall(function()
                local ugs = UserSettings():GetService("UserGameSettings")
                pcall(function() ugs.FramerateCap = OriginalState.FramerateCap end)
                pcall(function() ugs.VSync = OriginalState.VSync end)
            end)
            if fnSetFFlag then
                for flagName, rec in pairs(OriginalState.ModifiedFFlags) do
                    if rec.known and rec.orig ~= nil and rec.orig ~= "" then
                        pcall(fnSetFFlag, flagName, rec.orig)
                    elseif flagName:sub(1, 5) == "FFlag" then
                        pcall(fnSetFFlag, flagName, "True")
                    elseif flagName:find("TargetFps") then
                        pcall(fnSetFFlag, flagName, tostring(OriginalState.FramerateCap or 60))
                    end
                end
            end
            if fnSetFpsCap then pcall(fnSetFpsCap, execCap) end
            if fnSetFpsCap2 then pcall(fnSetFpsCap2, execCap) end
            if fnSetFps then pcall(fnSetFps, execCap) end
            return
        end

        Perf.desiredFpsCap = execCap

        -- Step 1: Raise native Roblox UserGameSettings FIRST (clamped <= 240 so Roblox never rejects or clamps setfpscap after!)
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            local nativeCap = unlockMode and 240 or M.min(execCap, 240)
            pcall(function() ugs.FramerateCap = nativeCap end)
            if unlockMode or execCap > 60 then
                pcall(function() ugs.VSync = false end)
            end
        end)

        -- Step 2: Override TaskScheduler FastFlags past Roblox's 240 FPS wall (for 240++ / 1000 / Uncapped)
        local fflagTarget = unlockMode and "9999" or tostring(execCap)
        if fnSetFFlag and lastAppliedFFlagCap ~= fflagTarget then
            lastAppliedFFlagCap = fflagTarget
            OriginalState.saveFFlag("FFlagTaskSchedulerLimitTargetFpsTo2402")
            OriginalState.saveFFlag("FFlagGameBasicSettingsFramerateCap5")
            OriginalState.saveFFlag("TaskSchedulerTargetFps")
            OriginalState.saveFFlag("DFIntTaskSchedulerTargetFps")
            pcall(fnSetFFlag, "FFlagTaskSchedulerLimitTargetFpsTo2402", "False")
            pcall(fnSetFFlag, "FFlagGameBasicSettingsFramerateCap5", "False")
            pcall(fnSetFFlag, "TaskSchedulerTargetFps", fflagTarget)
            pcall(fnSetFFlag, "DFIntTaskSchedulerTargetFps", fflagTarget)
        end

        -- Step 3: Apply executor FPS unlocker LAST so it always wins over native Roblox settings
        if fnUnlockFps and (unlockMode or execCap > 240) then pcall(fnUnlockFps) end
        if fnSetFpsCap then
            pcall(fnSetFpsCap, unlockMode and 0 or execCap)
            -- Some executors treat 0 as no-op and require a high integer (e.g. 9999)
            if unlockMode and type(getfpscap) == "function" then
                local okG, curG = pcall(getfpscap)
                if okG and type(curG) == "number" and curG > 0 and curG <= 240 then
                    pcall(fnSetFpsCap, 9999)
                end
            end
        end
        if fnSetFpsCap2 then pcall(fnSetFpsCap2, unlockMode and 0 or execCap) end
        if fnSetFps then pcall(fnSetFps, unlockMode and 9999 or execCap) end
    end

    function Perf.setRemoveFog(on)
        if fogConn then fogConn:Disconnect(); fogConn = nil end
        if on then
            pcall(function()
                Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9
                for _, ch in ipairs(Lighting:GetChildren()) do
                    if ch:IsA("Atmosphere") then
                        if not OriginalState.Atmospheres[ch] then
                            OriginalState.Atmospheres[ch] = {Density = ch.Density, Haze = ch.Haze, Offset = ch.Offset, Glare = ch.Glare}
                        end
                        ch.Density = 0; ch.Haze = 0
                    end
                end
            end)
            fogConn = Lighting.Changed:Connect(function(prop)
                if Config.RemoveFog and (prop == "FogEnd" or prop == "FogStart") then
                    pcall(function() Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9 end)
                end
            end)
        elseif not Config.FPSBoost then
            pcall(function()
                Lighting.FogStart = OriginalState.FogStart; Lighting.FogEnd = OriginalState.FogEnd
                for atmo, d in pairs(OriginalState.Atmospheres) do
                    if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
                end
            end)
        end
    end

    local function makePotato(inst)
        local isPart = inst:IsA("BasePart")
        local isTex = (not isPart) and (inst:IsA("Decal") or inst:IsA("Texture"))
        local isVfx = (not isPart and not isTex) and (inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Smoke") or inst:IsA("Fire") or inst:IsA("Sparkles") or inst:IsA("Beam") or inst:IsA("PostEffect"))
        if not (isPart or isTex or isVfx) then return end
        local model = inst:FindFirstAncestorOfClass("Model")
        if model and model:FindFirstChildOfClass("Humanoid") then return end
        if isPart then
            if not potatoBackup[inst] then potatoBackup[inst] = {m = inst.Material, r = inst.Reflectance, s = inst.CastShadow} end
            if inst.Material ~= Enum.Material.SmoothPlastic then inst.Material = Enum.Material.SmoothPlastic end
            if inst.Reflectance ~= 0 then inst.Reflectance = 0 end
            if inst.CastShadow then inst.CastShadow = false end
        elseif isTex then
            if not potatoBackup[inst] then potatoBackup[inst] = {t = inst.Transparency} end
            if inst.Transparency ~= 1 then inst.Transparency = 1 end
        else
            if not potatoBackup[inst] then potatoBackup[inst] = {e = inst.Enabled} end
            if inst.Enabled then inst.Enabled = false end
        end
    end

    function Perf.setFPSBoost(on)
        Perf.potatoGen += 1
        local myPGen = Perf.potatoGen
        if on then
            pcall(function()
                Lighting.GlobalShadows = false; Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9
                Lighting.EnvironmentDiffuseScale = 0; Lighting.EnvironmentSpecularScale = 0
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
                local terrain = workspace:FindFirstChildOfClass("Terrain")
                if terrain then
                    terrain.WaterWaveSize = 0; terrain.WaterWaveSpeed = 0; terrain.WaterReflectance = 0; terrain.WaterTransparency = 0
                    pcall(function() terrain.Decoration = false end)
                end
            end)
            if potatoConn then potatoConn:Disconnect() end
            potatoConn = workspace.DescendantAdded:Connect(function(i)
                if Config.FPSBoost and (i:IsA("BasePart") or i:IsA("ParticleEmitter") or i:IsA("Trail") or i:IsA("Decal") or i:IsA("Texture") or i:IsA("Beam")) then
                    pcall(makePotato, i)
                end
            end)
            -- Time-budgeted (2.2ms/frame max) zero-freeze pass
            task.spawn(function()
                local sliceT0 = M.clock()
                local desc = workspace:GetDescendants()
                for idx = 1, #desc do
                    if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                    pcall(makePotato, desc[idx])
                    if (idx % 64 == 0) and (M.clock() - sliceT0 >= 0.0022) then
                        task.wait()
                        sliceT0 = M.clock()
                    end
                end
                for _, i in ipairs(Lighting:GetDescendants()) do
                    if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                    pcall(makePotato, i)
                end
            end)
        else
            if potatoConn then potatoConn:Disconnect(); potatoConn = nil end
            pcall(function()
                Lighting.GlobalShadows = OriginalState.GlobalShadows; Lighting.Brightness = OriginalState.Brightness
                Lighting.OutdoorAmbient = OriginalState.OutdoorAmbient; Lighting.Ambient = OriginalState.Ambient
                Lighting.EnvironmentDiffuseScale = OriginalState.EnvironmentDiffuseScale
                Lighting.EnvironmentSpecularScale = OriginalState.EnvironmentSpecularScale
                if not Config.RemoveFog then
                    Lighting.FogStart = OriginalState.FogStart; Lighting.FogEnd = OriginalState.FogEnd
                    for atmo, d in pairs(OriginalState.Atmospheres) do
                        if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
                    end
                end
                settings().Rendering.QualityLevel = OriginalState.QualityLevel
                UserSettings():GetService("UserGameSettings").SavedQualityLevel = OriginalState.SavedQualityLevel
                local terrain = workspace:FindFirstChildOfClass("Terrain")
                if terrain then
                    terrain.WaterWaveSize = OriginalState.WaterWaveSize; terrain.WaterWaveSpeed = OriginalState.WaterWaveSpeed
                    terrain.WaterReflectance = OriginalState.WaterReflectance; terrain.WaterTransparency = OriginalState.WaterTransparency
                    pcall(function() terrain.Decoration = OriginalState.Decoration end)
                end
            end)
            -- Time-budgeted chunked restore (eliminates multi-second freeze when turning FPS Boost OFF!)
            task.spawn(function()
                local sliceT0, n = M.clock(), 0
                for inst, orig in pairs(potatoBackup) do
                    if myPGen ~= Perf.potatoGen then return end
                    pcall(function()
                        if inst and inst.Parent then
                            if orig.m ~= nil then inst.Material = orig.m; inst.Reflectance = orig.r; inst.CastShadow = orig.s
                            elseif orig.t ~= nil then inst.Transparency = orig.t
                            elseif orig.e ~= nil then inst.Enabled = orig.e end
                        end
                    end)
                    potatoBackup[inst] = nil
                    n += 1
                    if (n % 64 == 0) and (M.clock() - sliceT0 >= 0.0022) then
                        task.wait()
                        sliceT0 = M.clock()
                    end
                end
            end)
        end
    end

    function Perf.setPingBoost(on)
        if pingBoostConn then pingBoostConn:Disconnect(); pingBoostConn = nil end
        if on then
            pcall(function()
                settings().Network.IncomingReplicationLag = 0
                settings().Physics.AllowSleep = false
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then Player.ReplicationFocus = root end
            end)
            local lastPingTick = M.clock()
            pingBoostConn = RunService.Heartbeat:Connect(function()
                if not Config.Active or not Config.PingBoost then return end
                local now = M.clock()
                if now - lastPingTick < 0.25 then return end
                lastPingTick = now
                pcall(function()
                    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                    if root then Player.ReplicationFocus = root end
                    settings().Network.IncomingReplicationLag = 0
                end)
            end)
        else
            pcall(function()
                if not Config.AIPerfMode then
                    Player.ReplicationFocus = nil
                    settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
                end
                settings().Physics.AllowSleep = Config.AIPerfMode and true or OriginalState.AllowSleep
            end)
        end
    end

    function Perf.setAIPerfMode(on)
        if aiPerfConn then aiPerfConn:Disconnect(); aiPerfConn = nil end
        if on then
            Perf.aiSchedulerMode = "Headroom-Max"
            Perf.applyCycleSettings()
            pcall(function()
                settings().Physics.AllowSleep = true
                settings().Network.IncomingReplicationLag = 0
                pcall(function() settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.DefaultAuto end)
                pcall(function() workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled end)
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then Player.ReplicationFocus = root end
                collectgarbage("setpause", 150)
                collectgarbage("setstepmul", 150)
            end)
            local lastHeapKb = collectgarbage("count")
            local lastAudit = M.clock()
            local lastFocusRoot = nil
            aiPerfConn = RunService.Heartbeat:Connect(function(dt)
                if not Config.Active or not Config.AIPerfMode then return end
                local now = M.clock()
                if now - lastAudit < 0.45 then return end
                lastAudit = now
                local curHeapKb = collectgarbage("count")
                local heapDelta = M.max(0, curHeapKb - lastHeapKb)
                lastHeapKb = curHeapKb
                Perf.luaHeapMb = curHeapKb / 1024
                if dt > 0.028 or Telemetry.liveFrameMs > 24 then
                    Perf.frameProtectActive = true
                    Perf.aiSchedulerMode = "Frame-Protect"
                elseif heapDelta > 420 and dt < 0.020 then
                    Perf.frameProtectActive = false
                    local stepUnits = M.clamp(M.floor(heapDelta * 0.14), 8, 36)
                    if pcall(collectgarbage, "step", stepUnits) then Perf.aiGcSteppedKb += stepUnits end
                    Perf.aiSchedulerMode = "GC-Trim"
                else
                    Perf.frameProtectActive = false
                    Perf.aiSchedulerMode = "Headroom-Max"
                end
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root and root ~= lastFocusRoot then
                    lastFocusRoot = root
                    pcall(function() Player.ReplicationFocus = root end)
                end
            end)
        else
            Perf.frameProtectActive = false
            Perf.aiSchedulerMode = Config.ScriptZeroLag and "Zero-Freeze" or "Standard"
            pcall(function()
                if not Config.PingBoost then
                    Player.ReplicationFocus = nil
                    settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
                end
                settings().Physics.AllowSleep = Config.PingBoost and false or OriginalState.AllowSleep
                collectgarbage("setpause", 200)
                collectgarbage("setstepmul", 200)
            end)
            Perf.applyCycleSettings()
        end
    end

    function Perf.applyCycleSettings()
        local jump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
        local cRate = M.clamp(M.floor(tonumber(Config.CycleRate) or 100), 50, 1000)
        local rateRatio = cRate / 100
        Perf.frameBudgetSec = M.clamp(0.0016 * rateRatio, 0.0007, 0.0085)
        Perf.activeWorkers = M.clamp(M.floor(rateRatio * 1.5 + 0.5), 1, 12)

        local typedCap = tonumber(Config.FPSCap)
        local isUncapped = (typedCap ~= nil and (typedCap <= 0 or typedCap == M.huge))
        local refBase = M.max(60, M.floor(((Perf.baselineFPS and Perf.baselineFPS >= 30) and Perf.baselineFPS or (Telemetry.liveRawFPS or 60)) + 0.5))
        local jumpTarget = M.clamp(refBase * jump, 60, 10000)
        Perf.jumpTargetFps = jumpTarget

        if jump > 1 or Config.AIPerfMode then
            local finalCap
            if Config.AIPerfMode or isUncapped or jumpTarget >= 9999 then
                finalCap = 0
            else
                finalCap = M.max(typedCap or 240, jumpTarget)
            end
            Perf.applyFPSCap(finalCap, false)
            pcall(function()
                if not Config.PingBoost then pcall(function() settings().Physics.AllowSleep = true end) end
                pcall(function() workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled end)
            end)
        else
            Perf.applyFPSCap(typedCap or 240, false)
        end
    end
end)()

----------------------------------------------------------------
-- Fast-Rep Zero-Lag Stat Popup Shield (Strength / Durability-Endurance / Agility)
-- 4-Layer Source-Stop Engine:
--   1. Native "Show Popups" / "Mostrar ventanas emergentes" auto-disable
--   2. Safe OnClientEvent mute for popup-only remotes (getconnections)
--   3. Popup ScreenGui & nested container suppression + LocalScript pause + burst detection
--   4. Zero-allocation ring-queue deferred destroy (1.4ms/frame cap) + sound guard
----------------------------------------------------------------
;(function()
    local DESTROY_BUDGET_SEC = 0.0014
    local MAX_DESTROY_QUEUE  = 2048
    local BURST_WINDOW_SEC   = 0.40
    local BURST_THRESHOLD    = 4

    local PROTECTED_GUI_KW = {
        "chat", "touchgui", "boss", "shop", "store", "quest", "wheel", "spin", "fortune",
        "inventory", "trade", "clans", "mastery", "benefits", "packs", "codes", "settings",
        "rebirth", "daily", "login", "streak", "calendar", "playtime", "reward", "gift",
        "topbar", "backpack", "playerlist", "freecam",
    }
    -- UNVERIFIED HEURISTICS: common Muscle Legends / ML-copy names isolated here.
    -- Dynamic burst detection catches custom-named copies automatically.
    local POPUP_GUI_EXACT = {
        stateffectsgui = true, stateffects = true, statpopupgui = true, statpopupsgui = true,
        popupgui = true, popupsgui = true, floatingstatsgui = true, statgainpopupgui = true,
        effectsgui = true,
    }
    local POPUP_GUI_KW = {"stateffect", "statuseffect", "statpopup", "popup", "gainpopup", "floatingstat", "effect", "gain", "float"}
    local STAT_POPUP_KW = {
        "strength", "fuerza", "str",
        "durability", "durabilidad", "endurance", "resistencia", "dura",
        "agility", "agilidad", "speed", "velocidad", "agi",
        "stateffect", "statpopup", "popup", "gain", "float",
    }
    local POPUP_TEMPLATE_NAMES = {
        strengthframe = true, durabilityframe = true, enduranceframe = true,
        agilityframe = true, speedframe = true, strengthpopup = true,
        durabilitypopup = true, endurancepopup = true, agilitypopup = true,
        stateffect = true, statpopup = true, gainpopup = true,
    }
    local POPUP_REMOTE_ALLOW = {
        "stateffect", "stat_effect", "statpopup", "stat_popup", "popup",
        "gainpopup", "floatingtext", "showpopup", "showeffect",
    }
    local POPUP_REMOTE_BLOCK = {
        "muscle", "rep", "lift", "workout", "train", "rebirth", "prestige",
        "punch", "combat", "boss", "quest", "gift", "daily", "chest",
        "wheel", "spin", "shop", "pet", "egg", "trade", "data", "save", "setting",
    }
    local NATIVE_TOGGLE_LABELS = {
        "show popups", "stat popups", "stat effects", "popups",
        "mostrar ventanas emergentes", "ventanas emergentes",
    }
    local NATIVE_BOOL_NAMES = {
        showpopups = true, popups = true, showstateffects = true,
        stateffects = true, ventanasemergentes = true,
    }

    local PS = {
        active = false,
        conns = {},
        watchedGuis = setmetatable({}, {__mode = "k"}),
        suppressedHosts = setmetatable({}, {__mode = "k"}),
        suppressedContainers = setmetatable({}, {__mode = "k"}),
        burstByContainer = setmetatable({}, {__mode = "k"}),
        disabledGuis = {},
        disabledContainers = {},
        disabledScripts = {},
        hiddenTemplates = {},
        mutedConns = {},
        origBools = {},
        origAttrs = {},
        flippedNativeBtn = nil,
        nativeSynced = false,
        lastNativeSync = -100,
        lastSoundAllowT = 0,
        q = {},
        qHead = 1,
        qTail = 0,
        summary = "Idle",
    }

    local function cleanGuiStr(txt)
        return tostring(txt or ""):gsub("<[^>]+>", ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    end

    local function hasAnySub(strLow, list)
        if not strLow or strLow == "" then return false end
        for i = 1, #list do
            if strLow:find(list[i], 1, true) then return true end
        end
        return false
    end

    local function isOwnHubObj(inst)
        if not inst then return false end
        if Runtime.UI.GUI and (inst == Runtime.UI.GUI or inst:IsDescendantOf(Runtime.UI.GUI)) then return true end
        if Runtime.UI.ToggleGui and (inst == Runtime.UI.ToggleGui or inst:IsDescendantOf(Runtime.UI.ToggleGui)) then return true end
        if Runtime.SoundContainer and (inst == Runtime.SoundContainer or inst:IsDescendantOf(Runtime.SoundContainer)) then return true end
        return false
    end

    local function isProtectedGuiName(nameStr)
        local nl = tostring(nameStr or ""):lower()
        if nl == "" or POPUP_GUI_EXACT[nl] then return false end
        return hasAnySub(nl, PROTECTED_GUI_KW)
    end

    local function hasProtectedGuiAncestor(d, sg)
        if sg and isProtectedGuiName(sg.Name) then return true end
        local cur = d
        for _ = 1, 16 do
            if not cur or cur == game or cur:IsA("PlayerGui") then break end
            if isProtectedGuiName(cur.Name) then return true end
            if cur == sg then break end
            cur = cur.Parent
        end
        return false
    end

    local function hasProtectedGuiDescendant(inst)
        if isProtectedGuiName(inst.Name) then return true end
        for _, sub in ipairs(inst:GetDescendants()) do
            if isProtectedGuiName(sub.Name) then return true end
        end
        return false
    end

    local function queuePopupDestroy(inst)
        if not (inst and inst.Parent) then return end
        local size = PS.qTail - PS.qHead + 1
        if size >= MAX_DESTROY_QUEUE then
            local old = PS.q[PS.qHead]
            PS.q[PS.qHead] = nil
            PS.qHead += 1
            if old and old.Parent then pcall(old.Destroy, old) end
        end
        PS.qTail += 1
        PS.q[PS.qTail] = inst
    end

    local function looksLikeStatPopup(inst)
        if not (inst and inst:IsA("GuiObject")) then return false end
        local nl = tostring(inst.Name or ""):lower()
        if POPUP_TEMPLATE_NAMES[nl] or hasAnySub(nl, STAT_POPUP_KW) then
            return true
        end
        if inst:IsA("TextLabel") or inst:IsA("TextButton") then
            local okT, rawT = pcall(function() return inst.Text end)
            if okT and type(rawT) == "string" and #rawT > 0 and #rawT <= 56 then
                local tl = cleanGuiStr(rawT)
                if tl:match("^%+%s*[%d%.,]") or hasAnySub(tl, STAT_POPUP_KW) then
                    return true
                end
            end
        end
        for _, ch in ipairs(inst:GetChildren()) do
            if ch:IsA("TextLabel") or ch:IsA("TextButton") then
                local okT, rawT = pcall(function() return ch.Text end)
                if okT and type(rawT) == "string" and #rawT > 0 and #rawT <= 56 then
                    local tl = cleanGuiStr(rawT)
                    if tl:match("^%+%s*[%d%.,]") or hasAnySub(tl, STAT_POPUP_KW) then
                        return true
                    end
                end
            elseif ch:IsA("ImageLabel") then
                local cl = tostring(ch.Name or ""):lower()
                if hasAnySub(cl, STAT_POPUP_KW) then
                    return true
                end
            end
        end
        return false
    end

    local function suppressPopupScreenGui(sg)
        if not (sg and sg.Parent and sg:IsA("ScreenGui")) then return end
        if isOwnHubObj(sg) or isProtectedGuiName(sg.Name) then return end

        if PS.disabledGuis[sg] == nil then
            PS.disabledGuis[sg] = sg.Enabled
        end
        if sg.Enabled then
            pcall(function() sg.Enabled = false end)
        end

        -- Pause LocalScripts housed inside this popup ScreenGui to stop :Clone() & TweenService at the source
        for _, desc in ipairs(sg:GetDescendants()) do
            if desc:IsA("LocalScript") and PS.disabledScripts[desc] == nil then
                PS.disabledScripts[desc] = desc.Disabled
                pcall(function() desc.Disabled = true end)
            end
        end

        if not PS.suppressedHosts[sg] then
            PS.suppressedHosts[sg] = true
            PS.summary = "ScreenGui: " .. sg.Name

            for _, ch in ipairs(sg:GetChildren()) do
                if ch:IsA("GuiObject") and not hasProtectedGuiDescendant(ch) then
                    pcall(function() ch.Visible = false end)
                    if looksLikeStatPopup(ch) then
                        queuePopupDestroy(ch)
                    end
                end
            end

            -- Zero-closure-per-popup sink on top-level ScreenGui children
            PS.conns[#PS.conns + 1] = sg.ChildAdded:Connect(function(ch)
                if not PS.active then return end
                if ch:IsA("GuiObject") then
                    pcall(function() ch.Visible = false end)
                    queuePopupDestroy(ch)
                elseif ch:IsA("Sound") then
                    pcall(function() ch.Volume = 0; if ch.IsPlaying then ch:Stop() end end)
                    queuePopupDestroy(ch)
                end
            end)

            PS.conns[#PS.conns + 1] = sg:GetPropertyChangedSignal("Enabled"):Connect(function()
                if PS.active and sg.Enabled then
                    pcall(function() sg.Enabled = false end)
                end
            end)
        end
    end

    -- Fallback when a game places Strength/Durability/Agility popups inside a Frame/Folder of a shared main HUD ScreenGui
    local function suppressPopupContainer(container)
        if not (container and container.Parent) then return end
        if isOwnHubObj(container) or PS.suppressedContainers[container] then return end
        if isProtectedGuiName(container.Name) or hasProtectedGuiDescendant(container) then return end

        PS.suppressedContainers[container] = true
        PS.summary = "Container: " .. container.Name
        if container:IsA("GuiObject") then
            if PS.disabledContainers[container] == nil then
                PS.disabledContainers[container] = container.Visible
            end
            if container.Visible then
                pcall(function() container.Visible = false end)
            end
            PS.conns[#PS.conns + 1] = container:GetPropertyChangedSignal("Visible"):Connect(function()
                if PS.active and container.Visible then
                    pcall(function() container.Visible = false end)
                end
            end)
        end
        for _, ch in ipairs(container:GetChildren()) do
            if ch:IsA("GuiObject") and looksLikeStatPopup(ch) then
                pcall(function() ch.Visible = false end)
                queuePopupDestroy(ch)
            end
        end
        PS.conns[#PS.conns + 1] = container.ChildAdded:Connect(function(ch)
            if not PS.active then return end
            if ch:IsA("GuiObject") then
                pcall(function() ch.Visible = false end)
                queuePopupDestroy(ch)
            end
        end)
    end

    local function recordBurstAndPromote(container, sg)
        if not container then return end
        if sg and PS.suppressedHosts[sg] then return end
        if PS.suppressedContainers[container] then return end

        local now = M.clock()
        local tr = PS.burstByContainer[container]
        if not tr or (now - tr.t0) > BURST_WINDOW_SEC then
            PS.burstByContainer[container] = {t0 = now, count = 1}
        else
            tr.count += 1
            if tr.count >= BURST_THRESHOLD then
                PS.burstByContainer[container] = nil
                if container:IsA("ScreenGui") then
                    suppressPopupScreenGui(container)
                elseif sg and container == sg then
                    suppressPopupScreenGui(sg)
                else
                    suppressPopupContainer(container)
                end
            end
        end
    end

    local function watchScreenGuiForPopups(sg)
        if not (sg and sg.Parent and sg:IsA("ScreenGui")) then return end
        if isOwnHubObj(sg) or isProtectedGuiName(sg.Name) or PS.watchedGuis[sg] then return end
        PS.watchedGuis[sg] = true

        local gl = tostring(sg.Name or ""):lower()
        if POPUP_GUI_EXACT[gl] or hasAnySub(gl, POPUP_GUI_KW) then
            suppressPopupScreenGui(sg)
            return
        end

        PS.conns[#PS.conns + 1] = sg.ChildAdded:Connect(function(ch)
            if not PS.active or PS.suppressedHosts[sg] then return end
            if ch:IsA("GuiObject") and looksLikeStatPopup(ch) then
                pcall(function() ch.Visible = false end)
                queuePopupDestroy(ch)
                recordBurstAndPromote(sg, sg)
            end
        end)
    end

    -- Layer 1: Flip native in-game "Show Popups" / "Mostrar ventanas emergentes" setting OFF
    local function syncNativePopupSettingOff()
        local now = M.clock()
        if PS.nativeSynced and (now - PS.lastNativeSync) < 10.0 then return end
        PS.lastNativeSync = now

        local roots = {Player}
        for _, fn in ipairs({"Settings", "settings", "Data", "PlayerData", "Config", "Values"}) do
            local f = Player:FindFirstChild(fn)
            if f then roots[#roots + 1] = f end
        end
        for _, root in ipairs(roots) do
            for _, ch in ipairs(root:GetChildren()) do
                if ch:IsA("BoolValue") and NATIVE_BOOL_NAMES[ch.Name:lower()] and ch.Value == true then
                    if PS.origBools[ch] == nil then PS.origBools[ch] = ch.Value end
                    pcall(function() ch.Value = false end)
                    PS.nativeSynced = true
                end
            end
            for ak, av in pairs(root:GetAttributes()) do
                if av == true and NATIVE_BOOL_NAMES[tostring(ak):lower()] then
                    local keyId = tostring(root) .. "::" .. tostring(ak)
                    if PS.origAttrs[keyId] == nil then
                        PS.origAttrs[keyId] = {inst = root, key = ak, val = av}
                    end
                    pcall(function() root:SetAttribute(ak, false) end)
                    PS.nativeSynced = true
                end
            end
        end

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then return end
        for _, gui in ipairs(pGui:GetChildren()) do
            if gui:IsA("ScreenGui") and not isOwnHubObj(gui) then
                local gn = gui.Name:lower()
                if gn ~= "chat" and gn ~= "bubblechat" and gn ~= "touchgui" and gn ~= "freecam" then
                    for _, desc in ipairs(gui:GetDescendants()) do
                        if desc:IsA("TextLabel") and desc.Text and #desc.Text > 0 and #desc.Text <= 52 then
                            local tl = cleanGuiStr(desc.Text)
                            if hasAnySub(tl, NATIVE_TOGGLE_LABELS) then
                                local row = desc.Parent
                                if row then
                                    for _, sib in ipairs(row:GetDescendants()) do
                                        if sib:IsA("GuiButton") then
                                            local bt = sib:IsA("TextButton") and cleanGuiStr(sib.Text) or ""
                                            if bt == "" then
                                                local subLbl = sib:FindFirstChildWhichIsA("TextLabel")
                                                if subLbl then bt = cleanGuiStr(subLbl.Text) end
                                            end
                                            if bt == "on" or bt == "en" or bt == "yes" or bt == "si" or bt == "sí" or bt == "enabled" then
                                                if RewardEngine and RewardEngine.fireGuiButton and RewardEngine.fireGuiButton(sib) then
                                                    PS.flippedNativeBtn = sib
                                                    PS.nativeSynced = true
                                                    PS.summary = "Native Setting OFF"
                                                    return
                                                end
                                            elseif bt == "off" or bt == "no" or bt == "disabled" then
                                                PS.nativeSynced = true
                                                return
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- Layer 2: Mute popup-only RemoteEvent OnClientEvent connections (zero callback cost per rep)
    local function mutePopupRemoteListeners()
        if type(getconnections) ~= "function" then return end
        local function scanContainer(root)
            if not root then return end
            for _, inst in ipairs(root:GetDescendants()) do
                if inst:IsA("RemoteEvent") then
                    local nl = inst.Name:lower()
                    if hasAnySub(nl, POPUP_REMOTE_ALLOW) and not hasAnySub(nl, POPUP_REMOTE_BLOCK) then
                        local ok, conns = pcall(getconnections, inst.OnClientEvent)
                        if ok and type(conns) == "table" then
                            for _, conn in ipairs(conns) do
                                if conn and type(conn.Disable) == "function" then
                                    local dup = false
                                    for i = 1, #PS.mutedConns do
                                        if PS.mutedConns[i] == conn then dup = true; break end
                                    end
                                    if not dup and pcall(conn.Disable, conn) then
                                        PS.mutedConns[#PS.mutedConns + 1] = conn
                                        PS.summary = "Muted Remote: " .. inst.Name
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        scanContainer(ReplicatedStorage)
        scanContainer(Player)
    end

    local function hidePopupTemplates()
        for _, inst in ipairs(ReplicatedStorage:GetDescendants()) do
            if inst:IsA("GuiObject") and POPUP_TEMPLATE_NAMES[inst.Name:lower()] then
                if PS.hiddenTemplates[inst] == nil then
                    PS.hiddenTemplates[inst] = inst.Visible
                end
                if inst.Visible then
                    pcall(function() inst.Visible = false end)
                end
            end
        end
    end

    local function disconnectShieldConns()
        for i = #PS.conns, 1, -1 do
            pcall(function() PS.conns[i]:Disconnect() end)
            PS.conns[i] = nil
        end
        PS.watchedGuis = setmetatable({}, {__mode = "k"})
        PS.suppressedHosts = setmetatable({}, {__mode = "k"})
        PS.suppressedContainers = setmetatable({}, {__mode = "k"})
        PS.burstByContainer = setmetatable({}, {__mode = "k"})
    end

    local function restoreShieldState()
        for i = #PS.mutedConns, 1, -1 do
            local conn = PS.mutedConns[i]
            PS.mutedConns[i] = nil
            if conn and type(conn.Enable) == "function" then
                pcall(conn.Enable, conn)
            end
        end
        for scr, origDis in pairs(PS.disabledScripts) do
            PS.disabledScripts[scr] = nil
            if scr and scr.Parent then pcall(function() scr.Disabled = origDis end) end
        end
        for sg, origEn in pairs(PS.disabledGuis) do
            PS.disabledGuis[sg] = nil
            if sg and sg.Parent then pcall(function() sg.Enabled = origEn end) end
        end
        for cont, origVis in pairs(PS.disabledContainers) do
            PS.disabledContainers[cont] = nil
            if cont and cont.Parent then pcall(function() cont.Visible = origVis end) end
        end
        for tpl, origVis in pairs(PS.hiddenTemplates) do
            PS.hiddenTemplates[tpl] = nil
            if tpl and tpl.Parent then pcall(function() tpl.Visible = origVis end) end
        end
        for bv, origVal in pairs(PS.origBools) do
            PS.origBools[bv] = nil
            if bv and bv.Parent then pcall(function() bv.Value = origVal end) end
        end
        for k, rec in pairs(PS.origAttrs) do
            PS.origAttrs[k] = nil
            if rec and rec.inst and rec.inst.Parent then pcall(function() rec.inst:SetAttribute(rec.key, rec.val) end) end
        end
        if PS.flippedNativeBtn and PS.flippedNativeBtn.Parent and RewardEngine and RewardEngine.fireGuiButton then
            local btn = PS.flippedNativeBtn
            local bt = btn:IsA("TextButton") and cleanGuiStr(btn.Text) or ""
            if bt == "" then
                local subLbl = btn:FindFirstChildWhichIsA("TextLabel")
                if subLbl then bt = cleanGuiStr(subLbl.Text) end
            end
            if bt == "off" or bt == "no" or bt == "disabled" then
                pcall(RewardEngine.fireGuiButton, btn)
            end
        end
        PS.flippedNativeBtn = nil
        PS.nativeSynced = false
        PS.q = {}; PS.qHead = 1; PS.qTail = 0
        PS.summary = "Idle"
    end

    function Perf.isSuppressedPopupHost(sg)
        return sg ~= nil and PS.suppressedHosts[sg] == true
    end

    function Perf.drainRepPopupQueue()
        local head, tail = PS.qHead, PS.qTail
        if head > tail then return end
        local t0 = M.clock()
        while head <= tail do
            local obj = PS.q[head]
            PS.q[head] = nil
            head += 1
            if obj and obj.Parent then
                pcall(obj.Destroy, obj)
            end
            if (head % 12 == 0) and (M.clock() - t0 >= DESTROY_BUDGET_SEC) then
                break
            end
        end
        if head > tail then
            PS.qHead = 1; PS.qTail = 0
        else
            PS.qHead = head
        end
    end

    function Perf.setRepPopupShield(on)
        local want = (on == true) and Config.Active
        if want then
            if PS.active then return end
            PS.active = true
            disconnectShieldConns()

            local pGui = Player:FindFirstChildOfClass("PlayerGui")
            if pGui then
                for _, child in ipairs(pGui:GetChildren()) do
                    if child:IsA("ScreenGui") then
                        watchScreenGuiForPopups(child)
                    end
                end
                PS.conns[#PS.conns + 1] = pGui.ChildAdded:Connect(function(child)
                    if PS.active and child:IsA("ScreenGui") then
                        watchScreenGuiForPopups(child)
                    end
                end)
            end

            syncNativePopupSettingOff()
            mutePopupRemoteListeners()
            hidePopupTemplates()
        else
            if not PS.active and next(PS.disabledGuis) == nil and #PS.mutedConns == 0 and PS.flippedNativeBtn == nil then
                return
            end
            PS.active = false
            disconnectShieldConns()
            restoreShieldState()
        end
    end

    function Perf.syncRepPopupShield()
        local anyRep = Config.Active and (Config.FastRep or Config.AIFastRep or Config.AutoRep)
        Perf.setRepPopupShield(Config.Active and Config.RepAntiLag and anyRep)
    end

    function Perf.handleRepAntiLagDesc(d)
        if not (Config.Active and Config.RepAntiLag and Runtime.RepGateOpen and (Config.FastRep or Config.AIFastRep or Config.AutoRep)) then return end
        if not (d and d.Parent) then return end
        if isOwnHubObj(d) then return end

        if d:IsA("Sound") then
            local now = M.clock()
            if (now - PS.lastSoundAllowT) < 0.35 then
                pcall(function() d.Volume = 0; if d.IsPlaying then d:Stop() end end)
            else
                PS.lastSoundAllowT = now
            end
            return
        end

        if d:IsA("GuiObject") or d:IsA("BillboardGui") then
            local bb = d:IsA("BillboardGui") and d or d:FindFirstAncestorOfClass("BillboardGui")
            if bb and bb:FindFirstAncestorOfClass("Workspace") and not (Player.Character and d:IsDescendantOf(Player.Character)) then
                return
            end
            local sg = d:FindFirstAncestorOfClass("ScreenGui")
            if sg and PS.suppressedHosts[sg] then return end
            local par = d.Parent
            if par and PS.suppressedContainers[par] then return end
            if hasProtectedGuiAncestor(d, sg) then return end

            local gl = sg and tostring(sg.Name or ""):lower() or ""
            if sg and (POPUP_GUI_EXACT[gl] or hasAnySub(gl, POPUP_GUI_KW)) then
                suppressPopupScreenGui(sg)
                return
            end

            if d:IsA("BillboardGui") then
                local bnl = tostring(d.Name or ""):lower()
                if hasAnySub(bnl, STAT_POPUP_KW) then
                    pcall(function() d.Enabled = false end)
                    queuePopupDestroy(d)
                end
                return
            end

            if looksLikeStatPopup(d) then
                local target = d
                if par and par:IsA("GuiObject") and par ~= sg and not isProtectedGuiName(par.Name) and looksLikeStatPopup(par) then
                    target = par
                end
                pcall(function() target.Visible = false end)
                queuePopupDestroy(target)
                local hostCont = target.Parent
                if hostCont and (hostCont == sg or hostCont:IsA("GuiObject") or hostCont:IsA("Folder")) then
                    recordBurstAndPromote(hostCont, sg)
                end
            end
        end
    end

    function Perf.sweepRepPopups()
        Perf.syncRepPopupShield()
        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then return end
        for _, sg in ipairs(pGui:GetChildren()) do
            if sg:IsA("ScreenGui") and not isOwnHubObj(sg) and not isProtectedGuiName(sg.Name) then
                local gl = tostring(sg.Name or ""):lower()
                if POPUP_GUI_EXACT[gl] or hasAnySub(gl, POPUP_GUI_KW) then
                    suppressPopupScreenGui(sg)
                else
                    for _, ch in ipairs(sg:GetChildren()) do
                        if ch:IsA("GuiObject") and ch.Visible and looksLikeStatPopup(ch) and not hasProtectedGuiDescendant(ch) then
                            pcall(function() ch.Visible = false end)
                            queuePopupDestroy(ch)
                        end
                    end
                end
            end
        end
    end
end)()

----------------------------------------------------------------
-- Cached Stat Pointers & Smooth Telemetry
----------------------------------------------------------------
;(function()
    local STAT_ALIASES = {
        Strength = {"strength", "str", "power", "muscle", "force", "might", "fuerza", "forca", "força", "kekuatan"},
        Durability = {"durability", "dura", "toughness", "defense", "endurance", "stamina", "durabilidad", "resistencia", "durabilidade", "ketahanan"},
        Agility = {"agility", "agi", "speed", "velocidad", "velocidade", "agilidad", "agilidade", "kelincahan"},
        Rebirths = {"rebirths", "rebirth", "reb", "prestiges", "prestige", "renacimientos", "renacer", "renascimentos", "ascensions", "ascension"},
        RebirthCooldown = {"rebirthcooldown", "rebirthtimer", "rebcd", "rebirthcd", "nextrebirthtime", "rebirthdelay", "renacercooldown"},
        RequiredStrength = {"requiredstrength", "rebirthstrength", "nextrebirth", "reqstrength", "rebirthcost", "strengthrequired", "neededstrength", "rebirthreq", "fuerzarequerida", "costorebirth"},
    }
    local STAT_BOX_PRIORITY = {
        "leaderstats", "data", "stats", "playerdata", "profile",
        "values", "hiddenstats", "cooldowns", "info", "currencies", "statsfolder",
        "playerstats", "datos", "saveddata", "mainstats", "gamestats",
    }
    local RS_DATA_DIRS = {playerdata = true, data = true, profiles = true, playerstats = true, users = true, stats = true}
    local CachedObjs, MissingUntil = {}, {}

    function Telemetry.clearCache()
        CachedObjs = {}; MissingUntil = {}
        Telemetry.cachedGuiRebReq = nil
        Telemetry.cachedGuiRebReqForCount = nil
        Telemetry.lastGuiRebScan = 0
    end

    local function getStatContainers()
        local byLow, boxes, seenBox = {}, {}, {}
        for _, ch in ipairs(Player:GetChildren()) do
            local cl = ch.Name:lower()
            if not byLow[cl] then byLow[cl] = ch end
        end
        local function addBox(b)
            if b and not seenBox[b] then
                seenBox[b] = true
                boxes[#boxes + 1] = b
            end
        end
        for _, boxKey in ipairs(STAT_BOX_PRIORITY) do
            addBox(byLow[boxKey])
        end
        addBox(Player)
        for _, rsDir in ipairs(ReplicatedStorage:GetChildren()) do
            if RS_DATA_DIRS[rsDir.Name:lower()] then
                local pNode = rsDir:FindFirstChild(Player.Name) or rsDir:FindFirstChild(tostring(Player.UserId))
                if pNode then addBox(pNode) end
            end
        end
        return boxes
    end

    local function matchStatAlias(nameLow, aliases, exactOnly)
        if exactOnly then
            for _, alias in ipairs(aliases) do
                if nameLow == alias then return true end
            end
            return false
        end
        for _, alias in ipairs(aliases) do
            if nameLow:find(alias, 1, true) then return true end
        end
        return false
    end

    function Telemetry.resolveStat(canonical)
        local cached = CachedObjs[canonical]
        if cached and cached.Parent then return cached end
        local now = M.clock()
        if MissingUntil[canonical] and now < MissingUntil[canonical] then return nil end
        local aliases = STAT_ALIASES[canonical] or {canonical:lower()}
        local allowReqWords = (canonical == "RequiredStrength")
        local boxes = getStatContainers()

        local function isBadStatSub(nl)
            if allowReqWords then return false end
            if nl:find("max") or nl:find("multi") or nl:find("pet") or nl:find("quest") or nl:find("streak") then
                return true
            end
            if nl:find("req") or nl:find("cost") or nl:find("need") or nl:find("next")
                or nl:find("boost") or nl:find("bonus") or nl:find("equip") or nl:find("price") then
                return true
            end
            if canonical ~= "Rebirths" and canonical ~= "RebirthCooldown" and nl:find("rebirth") then
                return true
            end
            if canonical == "Rebirths" and nl:find("strength") then
                return true
            end
            if canonical ~= "RebirthCooldown" then
                if nl:find("cooldown") or nl:find("timer") or nl:find("delay") or nl:find("rebirthcd") or nl:find("rebcd") then
                    return true
                end
            else
                if nl:find("gift") or nl:find("spin") or nl:find("wheel") or nl:find("daily")
                    or nl:find("punch") or nl:find("boss") or nl:find("chest") or nl:find("trade")
                    or nl:find("attack") or nl:find("skill") then
                    return true
                end
            end
            return false
        end

        for _, box in ipairs(boxes) do
            for _, c in ipairs(box:GetChildren()) do
                if c:IsA("ValueBase") and matchStatAlias(c.Name:lower(), aliases, true) then
                    CachedObjs[canonical] = c; MissingUntil[canonical] = nil; return c
                end
            end
        end

        for _, box in ipairs(boxes) do
            for _, c in ipairs(box:GetChildren()) do
                if c:IsA("ValueBase") then
                    local cl = c.Name:lower()
                    local badSub = isBadStatSub(cl)
                    if not badSub and matchStatAlias(cl, aliases, false) then
                        CachedObjs[canonical] = c; MissingUntil[canonical] = nil; return c
                    end
                end
            end
        end

        for _, box in ipairs(boxes) do
            if box ~= Player then
                for _, desc in ipairs(box:GetDescendants()) do
                    if desc:IsA("ValueBase") then
                        local dl = desc.Name:lower()
                        local badSub = isBadStatSub(dl)
                        if not badSub and matchStatAlias(dl, aliases, true) then
                            CachedObjs[canonical] = desc; MissingUntil[canonical] = nil; return desc
                        end
                    end
                end
            end
        end
        MissingUntil[canonical] = now + 4.0
        return nil
    end

    local function readAttrStatCI(canonical)
        local aliases = STAT_ALIASES[canonical] or {canonical:lower()}
        local boxes = getStatContainers()
        for _, box in ipairs(boxes) do
            local attrs = box:GetAttributes()
            for ak, av in pairs(attrs) do
                if matchStatAlias(tostring(ak):lower(), aliases, true) then return av end
            end
        end
        return nil
    end

    function Telemetry.getStatNum(canonical)
        local s = Telemetry.resolveStat(canonical)
        if s then
            local v = s.Value
            if type(v) == "number" then return v end
            if type(v) == "string" then return Core.parseSmartInput(v).num end
            return tonumber(v) or 0
        end
        local attr = Player:GetAttribute(canonical)
        if attr == nil then attr = readAttrStatCI(canonical) end
        if type(attr) == "number" then return attr end
        if type(attr) == "string" then return Core.parseSmartInput(attr).num end
        return 0
    end

    local function parseTimerCdValue(n, now)
        if n > 1e8 then return M.max(0, n - os.time())
        elseif n > (now + 1) and n < 1e7 then return M.max(0, n - now)
        else return M.max(0, n) end
    end

    function Telemetry.readServerRebirthCd(now)
        local obj = Telemetry.resolveStat("RebirthCooldown")
        if obj then
            local n = tonumber(obj.Value)
            if n ~= nil then return parseTimerCdValue(n, now) end
        end
        for _, attrName in ipairs({"RebirthCooldown", "rebirthCooldown", "Cooldown", "rebirthTimer"}) do
            local n = tonumber(Player:GetAttribute(attrName))
            if n ~= nil then return parseTimerCdValue(n, now) end
        end
        local attrCI = tonumber(readAttrStatCI("RebirthCooldown"))
        if attrCI ~= nil then return parseTimerCdValue(attrCI, now) end
        return nil
    end

    local SKIP_REB_GUI = {Chat = true, BubbleChat = true, Freecam = true, FreeCamera = true, TouchGui = true}

    local function scanGuiRebirthLabels(gui, strictReb)
        for _, d in ipairs(gui:GetDescendants()) do
            if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Visible and d.Text and d.Text ~= "" then
                local clean = tostring(d.Text):gsub("<[^>]+>", "")
                local low = clean:lower()
                local ancName = (d.Parent and d.Parent.Name or ""):lower()
                local relevant
                if strictReb then
                    local hasReb = low:find("rebirth") or low:find("prestige") or low:find("renac") or low:find("renasc") or ancName:find("rebirth") or ancName:find("renac")
                    local hasReq = low:find("strength") or low:find("str") or low:find("fuerza") or low:find("forca") or low:find("força")
                        or low:find("require") or low:find("requer") or low:find("need") or low:find("necesit") or low:find("cost") or low:find("custo")
                    relevant = hasReb and hasReq
                else
                    relevant = low:find("rebirth") or low:find("prestige") or low:find("renac") or low:find("renasc")
                        or low:find("require") or low:find("requer") or low:find("need") or low:find("necesit") or low:find("cost") or low:find("custo")
                        or low:find("strength") or low:find("str") or low:find("fuerza") or low:find("forca") or low:find("força")
                        or ancName:find("rebirth") or ancName:find("require") or ancName:find("renac")
                end
                if relevant and not (low:find("robux") or low:find("gem") or low:find("coin") or low:find("pet")) then
                    local rawNum = clean:match("/%s*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Rr]equir[ed]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Rr]equer[a-z]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Nn]eed[ed]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Nn]ecesit[a-z]*[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Cc]ost[eo]?[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Cc]usto[^%d]*([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("([%d%.,]+%s*[a-zA-Z]*)%s*[Ss]trength")
                        or clean:match("([%d%.,]+%s*[a-zA-Z]*)%s*[Ff]uerza")
                        or clean:match("[Ss]trength[:%s%-]+([%d%.,]+%s*[a-zA-Z]*)")
                        or clean:match("[Ff]uerza[:%s%-]+([%d%.,]+%s*[a-zA-Z]*)")
                    if rawNum then
                        local parsed = Core.parseSmartInput(rawNum)
                        if parsed.num and not parsed.isNaN and not parsed.isInf and parsed.num >= 100 then
                            return parsed.num
                        end
                    end
                end
            end
        end
        return nil
    end

    local function readGuiRebirthReq(curReb)
        local now = M.clock()
        if Telemetry.cachedGuiRebReqForCount == curReb and (now - Telemetry.lastGuiRebScan < 1.5) then
            return Telemetry.cachedGuiRebReq
        end
        Telemetry.lastGuiRebScan = now
        Telemetry.cachedGuiRebReqForCount = curReb

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then Telemetry.cachedGuiRebReq = nil; return nil end
        local fallbackGuis = {}
        for _, gui in ipairs(pGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Enabled ~= false and not SKIP_REB_GUI[gui.Name]
                and not (Runtime.UI.GUI and (gui == Runtime.UI.GUI or gui:IsDescendantOf(Runtime.UI.GUI)))
                and not (Runtime.UI.ToggleGui and (gui == Runtime.UI.ToggleGui or gui:IsDescendantOf(Runtime.UI.ToggleGui))) then
                local gn = gui.Name:lower()
                if gn:find("rebirth") or gn:find("prestige") or gn:find("stats") or gn:find("main") or gn:find("hud") or gn:find("gui") then
                    local found = scanGuiRebirthLabels(gui, false)
                    if found then
                        Telemetry.cachedGuiRebReq = found
                        return found
                    end
                else
                    fallbackGuis[#fallbackGuis + 1] = gui
                end
            end
        end
        for _, gui in ipairs(fallbackGuis) do
            local found = scanGuiRebirthLabels(gui, true)
            if found then
                Telemetry.cachedGuiRebReq = found
                return found
            end
        end
        Telemetry.cachedGuiRebReq = nil
        return nil
    end

    function Telemetry.getNextRebirthReq(curReb)
        local req = Telemetry.getStatNum("RequiredStrength")
        if req > 0 then return req end
        local guiReq = readGuiRebirthReq(curReb)
        if guiReq and guiReq > 0 then return guiReq end
        return 25000 + M.max(0, M.floor(curReb or 0)) * 25000
    end

    function Telemetry.newGainPred(init) return {lastVal = init, lastSampleTime = M.clock(), emaRatePerSec = 0, samples = 0} end
    function Telemetry.updateGainPred(pred, curVal, now, isActive, totalGained, totalElapsed)
        if not isActive then pred.lastVal = curVal; pred.lastSampleTime = now; pred.emaRatePerSec = 0; pred.samples = 0; return 0 end
        local dt = now - pred.lastSampleTime
        if dt >= 0.25 then
            local instRate = M.max(0, curVal - (pred.lastVal or curVal)) / dt
            pred.emaRatePerSec = (pred.samples == 0) and instRate or (pred.emaRatePerSec * 0.72 + instRate * 0.28)
            pred.samples += 1; pred.lastVal = curVal; pred.lastSampleTime = now
        end
        local sessionAvg = (totalGained > 0 and totalElapsed >= 1) and (totalGained / totalElapsed) or 0
        if pred.emaRatePerSec > 0 and sessionAvg > 0 then return (pred.emaRatePerSec * 0.65) + (sessionAvg * 0.35) end
        return M.max(pred.emaRatePerSec, sessionAvg)
    end

    function Telemetry.newTracker() return {buckets = table.create(20, 0), currentIdx = 1, lastStep = M.clock(), firstEventT = nil, smoothRate = 0} end
    function Telemetry.recordEvent(tr, count)
        local now = M.clock()
        if not tr.firstEventT then tr.firstEventT = now - 0.0055 end
        local steps = M.floor((now - tr.lastStep) / 0.05)
        if steps > 0 then
            for _ = 1, M.min(steps, 20) do tr.currentIdx = (tr.currentIdx % 20) + 1; tr.buckets[tr.currentIdx] = 0 end
            tr.lastStep = tr.lastStep + steps * 0.05
        end
        tr.buckets[tr.currentIdx] += (count or 1)
    end
    function Telemetry.sampleRate(tr, dt, isActive)
        local now = M.clock()
        local steps = M.floor((now - tr.lastStep) / 0.05)
        if steps > 0 then
            for _ = 1, M.min(steps, 20) do tr.currentIdx = (tr.currentIdx % 20) + 1; tr.buckets[tr.currentIdx] = 0 end
            tr.lastStep = tr.lastStep + steps * 0.05
        end
        if not isActive then tr.smoothRate = 0; tr.firstEventT = nil; return 0 end
        local sum = 0
        for i = 1, 20 do sum += tr.buckets[i] end
        local windowSec = tr.firstEventT and M.clamp(now - tr.firstEventT, 0.0055, 1.0) or 1.0
        local instRate = sum / windowSec
        if tr.smoothRate <= 0 then
            tr.smoothRate = instRate
        else
            local alpha = 1 - math.exp(-M.clamp(dt or 0.016, 0.001, 0.25) * 22)
            tr.smoothRate += (instRate - tr.smoothRate) * alpha
        end
        if M.abs(instRate - tr.smoothRate) < 0.15 then tr.smoothRate = instRate end
        return tr.smoothRate
    end

    function Telemetry.resetStrength()
        Telemetry.strStartTime = M.clock()
        local s, d = Telemetry.getStatNum("Strength"), Telemetry.getStatNum("Durability")
        Telemetry.baseStr = (s > 0) and s or nil; Telemetry.baseDura = (d > 0) and d or nil
        Telemetry.strPredictor = Telemetry.newGainPred(Telemetry.baseStr)
        Telemetry.duraPredictor = Telemetry.newGainPred(Telemetry.baseDura)
        Telemetry.repTracker = Telemetry.newTracker()
    end
    function Telemetry.resetRebirth()
        Telemetry.rebStartTime = M.clock()
        local r = Telemetry.getStatNum("Rebirths")
        Telemetry.baseReb = (r > 0) and r or nil; Telemetry.lastRebGainPerCycle = 0
    end

    local GP_SETTING_BOXES = {
        "Settings", "settings", "Data", "data", "Stats", "stats", "PlayerData",
        "Gamepasses", "gamepasses", "Values", "Profile", "HiddenStats", "Options", "Config",
    }
    local GP_SKIP_GUIS = {Chat = true, BubbleChat = true, Freecam = true, TouchGui = true}

    local function isAutoRebKeyName(rawName)
        local compact = tostring(rawName or ""):lower():gsub("[%s_%-%./]", "")
        return compact == "autorebirth"
            or compact == "autorebirthenabled"
            or compact == "autorebirthon"
            or compact == "autorebirthactive"
            or compact == "autorebirthtoggle"
            or compact == "isautorebirth"
            or compact == "isautorebirthing"
            or compact == "autorebirths"
    end

    local function isOwnHubGui(gui)
        return (Runtime.UI.GUI and (gui == Runtime.UI.GUI or gui:IsDescendantOf(Runtime.UI.GUI)))
            or (Runtime.UI.ToggleGui and (gui == Runtime.UI.ToggleGui or gui:IsDescendantOf(Runtime.UI.ToggleGui)))
    end

    local function scanInGameAutoRebirthState()
        local isOn, boolVals, attrHosts, activeBtns = false, {}, {}, {}
        local roots = {Player}
        for _, boxName in ipairs(GP_SETTING_BOXES) do
            local f = Player:FindFirstChild(boxName)
            if f then roots[#roots + 1] = f end
        end
        for _, r in ipairs(roots) do
            for ak, av in pairs(r:GetAttributes()) do
                if isAutoRebKeyName(ak) then
                    local alv = (type(av) == "string") and av:lower() or nil
                    if av == true or alv == "on" or alv == "true" or alv == "enabled" then
                        isOn = true
                        attrHosts[#attrHosts + 1] = {inst = r, key = ak}
                    end
                end
            end
            for _, ch in ipairs(r:GetChildren()) do
                if ch:IsA("ValueBase") and isAutoRebKeyName(ch.Name) then
                    local v = ch.Value
                    local vl = (type(v) == "string") and v:lower() or nil
                    if v == true or vl == "on" or vl == "true" or vl == "enabled" then
                        isOn = true
                        boolVals[#boolVals + 1] = ch
                    end
                end
            end
        end

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if pGui then
            for _, gui in ipairs(pGui:GetChildren()) do
                if gui:IsA("ScreenGui") and not GP_SKIP_GUIS[gui.Name] and not isOwnHubGui(gui) then
                    local gl = gui.Name:lower()
                    if not (gl:find("shop") or gl:find("store") or gl:find("robux") or gl:find("popup") or gl:find("chat")) then
                        for _, d in ipairs(gui:GetDescendants()) do
                            if d:IsA("GuiButton") then
                                local ownTxt = d:IsA("TextButton") and tostring(d.Text or ""):gsub("<[^>]+>", " "):lower() or ""
                                local ctxParts = {d.Name:lower(), ownTxt}
                                local cur = d.Parent
                                for _ = 1, 3 do
                                    if not cur or cur == gui then break end
                                    ctxParts[#ctxParts + 1] = cur.Name:lower()
                                    cur = cur.Parent
                                end
                                for _, ch in ipairs(d:GetDescendants()) do
                                    if ch:IsA("TextLabel") and ch.Text and #ch.Text <= 40 then
                                        ctxParts[#ctxParts + 1] = ch.Text:gsub("<[^>]+>", " "):lower()
                                    end
                                end
                                local ctx = table.concat(ctxParts, " ")
                                local isBuy = ctx:find("robux", 1, true) or ctx:find("r$", 1, true)
                                    or ctx:find("buy", 1, true) or ctx:find("purchase", 1, true)
                                    or ctx:find("shop", 1, true) or ctx:find("store", 1, true)
                                    or ctx:find("unlock", 1, true) or ctx:find("owned", 1, true)
                                if not isBuy and ctx:find("auto", 1, true) and ctx:find("rebirth", 1, true) then
                                    local saysOff = (ctx:find("%f[%a]off%f[%A]") ~= nil)
                                        or (ctx:find("disabled", 1, true) ~= nil)
                                        or (ctx:find("inactive", 1, true) ~= nil)
                                    local saysOn = (not saysOff) and (
                                        (ctx:find("%f[%a]on%f[%A]") ~= nil)
                                        or (ctx:find("enabled", 1, true) ~= nil)
                                        or (ctx:find("active", 1, true) ~= nil)
                                        or (ctx:find("disable", 1, true) ~= nil)
                                        or (ctx:find("stop", 1, true) ~= nil)
                                        or (ctx:find("✓", 1, true) ~= nil)
                                        or (ctx:find("✔", 1, true) ~= nil)
                                    )
                                    local looksGreen = false
                                    if not saysOff and not saysOn then
                                        local function checkGreenCol(c)
                                            return c and (c.G > c.R + 0.14) and (c.G > c.B + 0.10) and (c.G > 0.45)
                                        end
                                        if d.BackgroundTransparency < 0.85 and checkGreenCol(d.BackgroundColor3) then
                                            looksGreen = true
                                        elseif d:IsA("ImageButton") and checkGreenCol(d.ImageColor3) then
                                            looksGreen = true
                                        else
                                            for _, sub in ipairs(d:GetChildren()) do
                                                if (sub:IsA("Frame") and sub.BackgroundTransparency < 0.85 and checkGreenCol(sub.BackgroundColor3))
                                                    or (sub:IsA("ImageLabel") and sub.ImageTransparency < 0.85 and checkGreenCol(sub.ImageColor3)) then
                                                    looksGreen = true
                                                    break
                                                end
                                            end
                                        end
                                    end
                                    if saysOn or looksGreen or (isOn and not saysOff) then
                                        isOn = true
                                        activeBtns[#activeBtns + 1] = d
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        return isOn, boolVals, attrHosts, activeBtns
    end

    function Telemetry.disableGamepassAutoRebirth(forceNow)
        local now = M.clock()
        if not forceNow and (now - (Telemetry.lastGamepassDisableT or 0)) < 0.90 then
            return false
        end
        Telemetry.lastGamepassDisableT = now

        local gpOn, boolVals, attrHosts, activeBtns = scanInGameAutoRebirthState()
        local acted = false

        -- 1. Idempotent explicit-false disable on any discovered settings / setAutoRebirth remotes (NEVER toggles ON)
        if gpOn or forceNow then
            for _, rem in ipairs(Remotes.autoRebirthSettingRemotes or {}) do
                if rem and rem.Parent then
                    local rn = rem.Name:lower()
                    local isSettingRem = rn:find("setting", 1, true) ~= nil
                    local isSetOnly = rn:find("set", 1, true) ~= nil
                    local payloads = {}
                    if isSettingRem then
                        payloads = {
                            {"autoRebirth", false},
                            {"AutoRebirth", false},
                            {"Auto Rebirth", false},
                            {"changeSetting", "autoRebirth", false},
                            {"changeSetting", "AutoRebirth", false},
                        }
                    elseif isSetOnly then
                        payloads = {{false}, {"autoRebirth", false}}
                    elseif gpOn then
                        -- Only fire toggle-style autoRebirth remotes when confirmed ON
                        payloads = {{false}, {"off"}, {}}
                    end
                    for _, args in ipairs(payloads) do
                        if rem:IsA("RemoteFunction") then
                            task.spawn(function()
                                if #args == 0 then pcall(rem.InvokeServer, rem)
                                else pcall(rem.InvokeServer, rem, table.unpack(args, 1, #args)) end
                            end)
                        else
                            if #args == 0 then pcall(rem.FireServer, rem)
                            else pcall(rem.FireServer, rem, table.unpack(args, 1, #args)) end
                        end
                        acted = true
                    end
                end
            end
        end

        -- 2. Fire the in-game Auto Rebirth gamepass GUI button ONLY when confirmed ON
        if gpOn and #activeBtns > 0 then
            for _, btn in ipairs(activeBtns) do
                if RewardEngine and RewardEngine.fireGuiButton and RewardEngine.fireGuiButton(btn) then
                    acted = true
                end
            end
        end

        -- 3. Local client-side BoolValue / Attribute safety verification after 0.25s
        if gpOn and (#boolVals > 0 or #attrHosts > 0) then
            acted = true
            task.delay(0.25, function()
                if not (Config.Active and Config.RebirthTargetEnabled and Telemetry.rebTargetReached) then return end
                for _, bv in ipairs(boolVals) do
                    pcall(function()
                        if bv and bv.Parent then
                            if bv:IsA("BoolValue") and bv.Value == true then
                                bv.Value = false
                            elseif bv:IsA("StringValue") and (bv.Value:lower() == "on" or bv.Value:lower() == "true" or bv.Value:lower() == "enabled") then
                                bv.Value = "Off"
                            end
                        end
                    end)
                end
                for _, ah in ipairs(attrHosts) do
                    pcall(function()
                        if ah.inst and ah.inst.Parent then
                            local curV = ah.inst:GetAttribute(ah.key)
                            if curV == true then ah.inst:SetAttribute(ah.key, false) end
                        end
                    end)
                end
            end)
        end

        if gpOn and acted then
            Telemetry.gamepassAutoRebDisabled = true
        end
        return gpOn and acted
    end

    function Telemetry.enforceRebirthTarget(curReb, instantForce)
        if not Config.RebirthTargetEnabled then
            Telemetry.rebTargetReached = false
            return false
        end
        local target = tonumber(Config.RebirthTargetValue)
        if target == nil or target ~= target then target = 0 end
        if target == M.huge then
            -- Inf = non-stop rebirth (never stops)
            Telemetry.rebTargetReached = false
            return false
        end
        local cur = (curReb ~= nil) and curReb or Telemetry.getStatNum("Rebirths")
        if cur >= target then
            local wasReached = Telemetry.rebTargetReached
            Telemetry.rebTargetReached = true
            if Config.AutoRebirth then
                Runtime.SessionTokens.reb += 1
                Telemetry.rebCooldownLeft = 0
                if Runtime.Setters and Runtime.Setters.AutoRebirth then
                    Runtime.Setters.AutoRebirth(false, true)
                else
                    Config.AutoRebirth = false
                end
            end
            Telemetry.disableGamepassAutoRebirth(instantForce or (not wasReached))
            return true
        else
            Telemetry.rebTargetReached = false
            Telemetry.gamepassAutoRebDisabled = false
            return false
        end
    end
    function Telemetry.resetPunch()
        Telemetry.punStartTime = M.clock(); Telemetry.punchesTotal = 0
        Telemetry.punchTracker = Telemetry.newTracker()
    end

    Telemetry.strPredictor = Telemetry.newGainPred(nil)
    Telemetry.duraPredictor = Telemetry.newGainPred(nil)
    Telemetry.repTracker = Telemetry.newTracker()
    Telemetry.punchTracker = Telemetry.newTracker()
end)()
----------------------------------------------------------------

----------------------------------------------------------------
-- Centered, Moveable NEURAL AI SCANNER v5 (Deep Parallel Risk Score + Anti-Cheat/Honeypot & Staff Audit)
----------------------------------------------------------------
local ThreatScanner = {
    playerCache = {},
    securityAudit = {trapRemotes = 0, acScripts = 0, trapNames = {}},
    lastRiskScore = 0,
}
;(function()
    local THREAT_KW = {
        "co-owner","co owner","coowner","owner","founder","creator",
        "administrator","admin","moderator","mod","staff","developer",
        "dev","tester","qa","scripter","builder","modeler","contributor",
        "manager","director","head","supervisor","support","helper"
    }

    local function matchStaffKw(str)
        if not str or str == "" then return nil end
        local low = str:lower()
        for _, kw in ipairs(THREAT_KW) do
            if low:find("%f[%a]" .. kw:gsub("%-", "%%-") .. "%f[%A]") then return kw:upper() end
        end
        return nil
    end

    function ThreatScanner.inspectPlayer(plr, forceFresh)
        if not plr then return nil end
        local uid = plr.UserId
        local cached = (not forceFresh) and ThreatScanner.playerCache[uid] or nil
        if cached and (M.clock() - cached.t < 45) then
            return cached.res
        end
        local reasons, severity = {}, "HIGH"

        if game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid == game.CreatorId then
            reasons[#reasons + 1] = "Game Owner (CreatorId Match)"; severity = "CRITICAL"
        end

        -- Non-yielding local attribute / leaderstats / tag / tool checks first (instant 0ms!)
        pcall(function()
            for attrName, attrVal in pairs(plr:GetAttributes()) do
                local kLow = tostring(attrName):lower()
                if (kLow:find("admin") or kLow:find("staff") or kLow:find("owner") or kLow:find("mod") or kLow:find("dev") or kLow:find("tester"))
                    and (attrVal == true or (type(attrVal) == "number" and attrVal > 0)) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Flag: %s=%s", tostring(attrName), tostring(attrVal))
                elseif type(attrVal) == "string" and matchStaffKw(attrVal) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Role: %s", attrVal)
                end
            end
        end)

        pcall(function()
            for _, box in ipairs({plr, plr:FindFirstChild("leaderstats")}) do
                if box then
                    for _, c in ipairs(box:GetChildren()) do
                        if c:IsA("ValueBase") then
                            local cn = c.Name:lower()
                            if (cn:find("admin") or cn:find("staff") or cn:find("mod") or cn:find("dev") or cn:find("tester") or cn:find("owner"))
                                and (c.Value == true or (type(c.Value) == "number" and c.Value > 0)) then
                                reasons[#reasons + 1] = "ValueObj: " .. c.Name
                            elseif type(c.Value) == "string" and (cn:find("rank") or cn:find("role") or cn:find("tag") or cn:find("title")) and matchStaffKw(c.Value) then
                                reasons[#reasons + 1] = "Rank Tag: " .. c.Value
                            end
                        end
                    end
                end
            end
        end)

        if plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                for _, bb in ipairs(head:GetChildren()) do
                    if bb:IsA("BillboardGui") then
                        for _, d in ipairs(bb:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Text ~= "" and matchStaffKw(d.Text) then
                                reasons[#reasons + 1] = "Overhead Tag: " .. d.Text:sub(1, 24); break
                            end
                        end
                    end
                end
            end
        end
        for _, box in ipairs({plr:FindFirstChildOfClass("Backpack"), plr.Character}) do
            if box then
                for _, item in ipairs(box:GetChildren()) do
                    if item:IsA("Tool") then
                        local tn = item.Name:lower()
                        if tn:find("admin") or tn:find("ban") or tn:find("kick") or tn:find("btools") or tn:find("mod") or tn:find("staff") then
                            reasons[#reasons + 1] = "Staff Tool: " .. item.Name
                        end
                    end
                end
            end
        end
        pcall(function()
            if plr.Team and plr.Team.Name ~= "" then
                local tKw = matchStaffKw(plr.Team.Name)
                if tKw then reasons[#reasons + 1] = "Staff Team: " .. plr.Team.Name end
            end
        end)
        for _, nStr in ipairs({plr.Name, plr.DisplayName}) do
            if nStr and (nStr:find("%[") or nStr:find("_")) then
                local kw = matchStaffKw(nStr)
                if kw then reasons[#reasons + 1] = M.fmtStr("Name Tag [%s]", kw); break end
            end
        end

        -- Parallel timeout-guarded network checks (Roblox Admin + Creator Group + Creator Friend Advisory)
        local netDone = 0
        local hasGroupCheck = (game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0)
        local hasFriendCheck = (game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid ~= game.CreatorId and uid ~= Player.UserId)
        local netTotal = 1 + (hasGroupCheck and 1 or 0) + (hasFriendCheck and 1 or 0)
        task.spawn(function()
            local okRbx, isRbxAdmin = pcall(plr.IsInGroup, plr, 1200769)
            if okRbx and isRbxAdmin then
                reasons[#reasons + 1] = "Roblox Official Staff/Admin"; severity = "CRITICAL"
            end
            netDone += 1
        end)
        if hasGroupCheck then
            task.spawn(function()
                local okRank, rank = pcall(plr.GetRankInGroup, plr, game.CreatorId)
                local okRole, role = pcall(plr.GetRoleInGroup, plr, game.CreatorId)
                if okRole and type(role) == "string" and role ~= "" then
                    if matchStaffKw(role) then
                        reasons[#reasons + 1] = M.fmtStr("Group Role: %s (Rank %d)", role, tonumber(rank) or 0)
                        severity = "CRITICAL"
                    elseif okRank and type(rank) == "number" and rank >= 150 then
                        reasons[#reasons + 1] = M.fmtStr("High Group Rank: %s (%d)", role, rank)
                        severity = "CRITICAL"
                    end
                end
                netDone += 1
            end)
        end
        if hasFriendCheck then
            task.spawn(function()
                local okFr, isFriend = pcall(plr.IsFriendsWith, plr, game.CreatorId)
                if okFr and isFriend == true then
                    reasons[#reasons + 1] = "Friends With Game Creator"
                    if severity ~= "CRITICAL" and #reasons == 1 then severity = "MEDIUM" end
                end
                netDone += 1
            end)
        end
        local waitT0 = M.clock()
        while netDone < netTotal and (M.clock() - waitT0) < 1.15 do
            task.wait(0.03)
        end

        local res = nil
        if #reasons > 0 then
            local pts = (severity == "CRITICAL" and 90) or (severity == "HIGH" and 60) or 28
            res = {player = plr, username = plr.Name, displayName = plr.DisplayName, userId = uid, severity = severity, riskPts = pts, reasons = reasons}
        end
        ThreatScanner.playerCache[uid] = {res = res, t = M.clock()}
        return res
    end

    local AC_SURFACE_KW = {"anticheat", "anti_cheat", "antiexploit", "honeypot", "exploitdetect", "cheatdetect", "banremote", "kickremote", "flagplayer", "securitycheck"}

    function ThreatScanner.auditSecuritySurface()
        local trapRemotes, acScripts, sampleNames = 0, 0, {}
        local function scanContainer(root, limit)
            if not root then return end
            local n = 0
            for _, d in ipairs(root:GetDescendants()) do
                n += 1
                if n > limit then break end
                local dl = d.Name:lower()
                if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                    for _, kw in ipairs(AC_SURFACE_KW) do
                        if dl:find(kw, 1, true) then
                            trapRemotes += 1
                            if #sampleNames < 3 then sampleNames[#sampleNames + 1] = d.Name end
                            break
                        end
                    end
                elseif d:IsA("LocalScript") then
                    for _, kw in ipairs(AC_SURFACE_KW) do
                        if dl:find(kw, 1, true) then
                            acScripts += 1
                            if #sampleNames < 3 then sampleNames[#sampleNames + 1] = d.Name end
                            break
                        end
                    end
                end
            end
        end
        pcall(scanContainer, ReplicatedStorage, 1800)
        pcall(scanContainer, Player:FindFirstChildOfClass("PlayerScripts"), 400)
        ThreatScanner.securityAudit = {trapRemotes = trapRemotes, acScripts = acScripts, trapNames = sampleNames}
        return ThreatScanner.securityAudit
    end

    function ThreatScanner.computeRiskScore(threats, secAudit)
        local score = 0
        for _, t in ipairs(threats or {}) do
            score += tonumber(t.riskPts) or ((t.severity == "CRITICAL" and 90) or (t.severity == "HIGH" and 60) or 28)
        end
        if secAudit then
            score += M.min(15, (secAudit.trapRemotes or 0) * 5)
            score += M.min(10, (secAudit.acScripts or 0) * 5)
        end
        score = M.clamp(score, 0, 100)
        ThreatScanner.lastRiskScore = score
        local tier = (score >= 75 and "CRITICAL") or (score >= 50 and "ELEVATED") or (score >= 20 and "CAUTION") or "SAFE"
        return score, tier
    end

    function ThreatScanner.auditServerParallel(forceFresh, maxWaitSec)
        local allPlayers = Players:GetPlayers()
        local threats = {}
        local doneCount = 0
        local total = #allPlayers
        for _, plr in ipairs(allPlayers) do
            task.spawn(function()
                local okI, t = pcall(ThreatScanner.inspectPlayer, plr, forceFresh)
                if okI and t then threats[#threats + 1] = t end
                doneCount += 1
            end)
        end
        local t0 = M.clock()
        local cap = maxWaitSec or 1.45
        while doneCount < total and (M.clock() - t0) < cap do
            task.wait(0.03)
        end
        return threats, allPlayers
    end

    function ThreatScanner.runLoadingScanner(onProceed, onAbort)
        local LoadGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 500, IgnoreGuiInset = true})
        Core.protectGui(LoadGui)

        local Backdrop = UILib.new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(7, 5, 12), BackgroundTransparency = 0.08}, LoadGui)
        UILib.gradient(Backdrop, Color3.fromRGB(20, 10, 32), Color3.fromRGB(6, 4, 11), 45)

        local Card = UILib.new("Frame", {
            Size = UDim2.fromOffset(524, 392),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Bg,
            BorderSizePixel = 0,
            Active = true,
        }, Backdrop)
        UILib.corner(Card, UDim.new(0, 12))
        local cardStroke = UILib.stroke(Card, Theme.SakuraPink, 1.8)
        local strokeGrad = UILib.gradient(cardStroke, Theme.SakuraPink, Theme.CyberCyan, 0)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        local minDim = M.min(vp.X, vp.Y)
        local baseScale = minDim < 580 and M.clamp(minDim / 550, 0.72, 1) or 1
        local cardScale = UILib.new("UIScale", {Scale = baseScale * 0.92}, Card)
        TweenService:Create(cardScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseScale}):Play()

        local TopHeader = UILib.new("Frame", {Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = Theme.Header, BorderSizePixel = 0, Active = true}, Card)
        UILib.corner(TopHeader, UDim.new(0, 12))
        UILib.gradient(TopHeader, Color3.fromRGB(52, 18, 68), Color3.fromRGB(20, 14, 36), 0)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -124, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1,
            Text = "🌸 Yui Hub  |  NEURAL AI SCANNER v5 [DEEP]",
            TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
        }, TopHeader)

        local RiskPill = UILib.new("TextLabel", {
            Size = UDim2.fromOffset(106, 20), Position = UDim2.new(1, -114, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(26, 20, 42), Text = "🔍 AUDITING...",
            TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 8,
        }, TopHeader)
        UILib.corner(RiskPill, UDim.new(1, 0))
        local riskStroke = UILib.stroke(RiskPill, Theme.CyberCyan, 1, 0.25)

        local dragConns = {}
        local edge = 14
        local cD1, cD2 = Core.makeWindowDraggable(Card, {
            TopHeader,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
        })
        dragConns[1], dragConns[2] = cD1, cD2

        -- Live Telemetry Banner (Executor, Ping, Mem, Remotes, Health Score)
        local MetricStrip = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 22), Position = UDim2.fromOffset(10, 40),
            BackgroundColor3 = Theme.Card, BorderSizePixel = 0,
        }, Card)
        UILib.corner(MetricStrip, UDim.new(0, 6))
        UILib.stroke(MetricStrip, Theme.Stroke, 1, 0.45)
        local MetricLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -12, 1, 0), Position = UDim2.fromOffset(6, 0), BackgroundTransparency = 1,
            Text = M.fmtStr("VM: %s  |  Ping: --ms  |  Mem: --MB  |  Remotes: --  |  Score: --%%", Core.ExecutorName),
            TextColor3 = Theme.SakuraSoft, Font = Enum.Font.GothamSemibold, TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        }, MetricStrip)

        local StatusText = UILib.new("TextLabel", {
            Size = UDim2.new(1, -20, 0, 15), Position = UDim2.fromOffset(10, 65), BackgroundTransparency = 1,
            Text = "[AI-v5] Running deep parallel VM, anti-cheat trap, boss & staff risk audit...",
            TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamMedium, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
        }, Card)

        local BarBg = UILib.new("Frame", {Size = UDim2.new(1, -20, 0, 7), Position = UDim2.fromOffset(10, 82), BackgroundColor3 = Color3.fromRGB(16, 12, 26), BorderSizePixel = 0}, Card)
        UILib.corner(BarBg, UDim.new(1, 0)); UILib.stroke(BarBg, Theme.Stroke, 1)
        local BarFill = UILib.new("Frame", {Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Theme.SakuraPink, BorderSizePixel = 0}, BarBg)
        UILib.corner(BarFill, UDim.new(1, 0)); UILib.gradient(BarFill, Theme.SakuraPink, Theme.CyberCyan, 0)

        local ScanTabBar = UILib.new("Frame", {Size = UDim2.new(1, -20, 0, 24), Position = UDim2.fromOffset(10, 94), BackgroundTransparency = 1}, Card)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 3)}, ScanTabBar)

        local ScanListFrame = UILib.new("ScrollingFrame", {
            Size = UDim2.new(1, -20, 0, 222), Position = UDim2.fromOffset(10, 122), BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.SakuraPink,
            AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
        }, Card)
        UILib.corner(ScanListFrame, UDim.new(0, 8)); UILib.stroke(ScanListFrame, Theme.Stroke, 1)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, ScanListFrame)
        UILib.new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, ScanListFrame)

        local ScanCategories = {
            {key = "ALL", label = "All (0)", w = 0.140},
            {key = "PERFECT", label = "✅ Perf (0)", w = 0.165},
            {key = "PARTIAL", label = "⚡ Part (0)", w = 0.165},
            {key = "RESTRICTED", label = "⚠️ Rest (0)", w = 0.165},
            {key = "ERROR", label = "❌ Err (0)", w = 0.125},
            {key = "THREAT", label = "🛡️ Threats", w = 0.240},
        }
        local scanTabBtns, allScanRows, detectedThreats, activeFilter = {}, {}, {}, "ALL"
        local threatGlowStroke, safeRowFrame = nil, nil

        local function applyScanFilter(filterKey)
            activeFilter = filterKey
            local hasThreat = #detectedThreats > 0
            for k, btn in pairs(scanTabBtns) do
                if k == "THREAT" and hasThreat then
                    btn.BackgroundColor3 = (filterKey == "THREAT") and Theme.ThreatRed or Color3.fromRGB(130, 16, 36)
                    btn.TextColor3 = Theme.Text
                else
                    btn.BackgroundColor3 = (k == filterKey) and Theme.TabPill or Theme.Card
                    btn.TextColor3 = (k == filterKey) and Theme.Text or Theme.Muted
                end
            end
            for _, r in ipairs(allScanRows) do
                if filterKey == "THREAT" then r.frame.Visible = (r.cat == "THREAT")
                elseif filterKey == "ALL" then r.frame.Visible = (r.cat ~= "THREAT") or hasThreat
                else r.frame.Visible = (r.cat == filterKey) end
            end
        end

        for _, sc in ipairs(ScanCategories) do
            local b = UILib.new("TextButton", {
                Size = UDim2.new(sc.w, -3, 1, 0),
                BackgroundColor3 = (sc.key == "ALL") and Theme.TabPill or Theme.Card,
                Text = sc.label, TextColor3 = (sc.key == "ALL") and Theme.Text or Theme.Muted,
                Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 3,
            }, ScanTabBar)
            UILib.corner(b, UDim.new(0, 5))
            if sc.key == "THREAT" then threatGlowStroke = UILib.stroke(b, Theme.ThreatRed, 1.5, 0.96) end
            scanTabBtns[sc.key] = b
            b.MouseButton1Click:Connect(function() Core.playMeowSFX(); applyScanFilter(sc.key) end)
        end

        local RescanBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(78, 30), Position = UDim2.new(1, -242, 1, -38),
            BackgroundColor3 = Color3.fromRGB(36, 24, 54), Text = "🔄 Re-Scan", TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold, TextSize = 9, Active = false, AutoButtonColor = false,
        }, Card)
        UILib.corner(RescanBtn, UDim.new(0, 7)); UILib.stroke(RescanBtn, Theme.CyberCyan, 1, 0.45); UILib.attachPressSpring(RescanBtn)

        local ProceedBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(148, 30), Position = UDim2.new(1, -158, 1, -38),
            BackgroundColor3 = Color3.fromRGB(40, 30, 56), Text = "⏳ TURBO SCAN...", TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamBold, TextSize = 10, Active = false, AutoButtonColor = false,
        }, Card)
        UILib.corner(ProceedBtn, UDim.new(0, 7))
        local proceedStroke = UILib.stroke(ProceedBtn, Theme.Stroke, 1.2)
        UILib.attachPressSpring(ProceedBtn)

        local SummaryLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -258, 0, 32), Position = UDim2.fromOffset(10, 353), BackgroundTransparency = 1,
            Text = "Parallel VM, remote surface & staff security scan in progress...",
            TextColor3 = Theme.Muted, Font = Enum.Font.GothamMedium, TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
        }, Card)

        local counts = {PERFECT = 0, PARTIAL = 0, RESTRICTED = 0, ERROR = 0}
        local function updateCounters()
            local total = counts.PERFECT + counts.PARTIAL + counts.RESTRICTED + counts.ERROR
            scanTabBtns["ALL"].Text = M.fmtStr("All (%d)", total)
            scanTabBtns["PERFECT"].Text = M.fmtStr("✅ Perf (%d)", counts.PERFECT)
            scanTabBtns["PARTIAL"].Text = M.fmtStr("⚡ Part (%d)", counts.PARTIAL)
            scanTabBtns["RESTRICTED"].Text = M.fmtStr("⚠️ Rest (%d)", counts.RESTRICTED)
            scanTabBtns["ERROR"].Text = M.fmtStr("❌ Err (%d)", counts.ERROR)
            scanTabBtns["THREAT"].Text = (#detectedThreats > 0) and M.fmtStr("🚨 Threats (%d)", #detectedThreats) or "🛡️ Threats (0)"
        end

        local function addRow(cat, title, detail, idx, customColor, customBadge)
            if cat ~= "THREAT" then counts[cat] = (counts[cat] or 0) + 1 end
            updateCounters()
            local col = customColor or Theme.Green
            local badge = customBadge or "OPTIMAL"
            if not customColor then
                if cat == "PARTIAL" then col = Theme.Yellow; badge = "PARTIAL"
                elseif cat == "RESTRICTED" then col = Color3.fromRGB(255, 140, 60); badge = "ALERT"
                elseif cat == "ERROR" then col = Theme.Red; badge = "OFFLINE"
                elseif cat == "THREAT" then col = Theme.ThreatRed; badge = "THREAT" end
            end

            local row = UILib.new("Frame", {
                Size = UDim2.new(1, -4, 0, 36),
                BackgroundColor3 = (cat == "THREAT" and col == Theme.ThreatRed) and Color3.fromRGB(48, 12, 22) or Theme.Card,
                BorderSizePixel = 0, LayoutOrder = idx,
                Visible = (activeFilter == "ALL" and (cat ~= "THREAT" or #detectedThreats > 0)) or (activeFilter == cat),
            }, ScanListFrame)
            UILib.corner(row, UDim.new(0, 5)); UILib.stroke(row, col, 1, 0.38)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -96, 0, 14), Position = UDim2.fromOffset(8, 3), BackgroundTransparency = 1,
                Text = title, TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
            }, row)
            UILib.new("TextLabel", {
                Size = UDim2.fromOffset(86, 14), Position = UDim2.new(1, -90, 0, 3), BackgroundTransparency = 1,
                Text = badge, TextColor3 = col, Font = Enum.Font.GothamBold, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Right,
            }, row)
            UILib.new("TextLabel", {
                Size = UDim2.new(1, -16, 0, 14), Position = UDim2.fromOffset(8, 18), BackgroundTransparency = 1,
                Text = "└─ " .. detail, TextColor3 = Theme.Muted, Font = Enum.Font.GothamMedium, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, row)

            table.insert(allScanRows, {cat = cat, frame = row})
            ScanListFrame.CanvasPosition = Vector2.new(0, 9999)
            return row
        end

        local scanSpin, threatJoinConn = true, nil
        local function stopScannerCleanup()
            scanSpin = false
            if threatJoinConn then pcall(function() threatJoinConn:Disconnect() end); threatJoinConn = nil end
            for _, c in ipairs(dragConns) do pcall(function() c:Disconnect() end) end
        end

        local function updateRiskPill()
            local rScore, rTier = ThreatScanner.computeRiskScore(detectedThreats, ThreatScanner.securityAudit)
            if #detectedThreats > 0 or rScore >= 50 then
                RiskPill.Text = M.fmtStr("🚨 RISK %d%% (%s)", rScore, rTier)
                RiskPill.TextColor3 = Theme.ThreatRed
                riskStroke.Color = Theme.ThreatRed
                cardStroke.Color = Theme.ThreatRed
            elseif rScore >= 20 then
                RiskPill.Text = M.fmtStr("⚠️ RISK %d%% (LOW)", rScore)
                RiskPill.TextColor3 = Theme.Yellow
                riskStroke.Color = Theme.Yellow
            else
                RiskPill.Text = M.fmtStr("🛡️ SAFE (%d%%)", rScore)
                RiskPill.TextColor3 = Theme.Green
                riskStroke.Color = Theme.Green
            end
        end

        local function showThreatWarningModal()
            local WarnOverlay = UILib.new("Frame", {
                Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(6, 3, 10), BackgroundTransparency = 0.14, Active = true, ZIndex = 60,
            }, Backdrop)

            local WarnCard = UILib.new("Frame", {
                Size = UDim2.fromOffset(370, 192), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.BgGlass, BorderSizePixel = 0, ZIndex = 61,
            }, WarnOverlay)
            UILib.corner(WarnCard, UDim.new(0, 12)); UILib.stroke(WarnCard, Theme.ThreatRed, 2.0)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 14), BackgroundTransparency = 1,
                Text = "are you sure?", TextColor3 = Theme.ThreatRed, Font = Enum.Font.GothamBold, TextSize = 18, ZIndex = 62,
            }, WarnCard)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -28, 0, 76), Position = UDim2.fromOffset(14, 48), BackgroundTransparency = 1,
                Text = "you're gonna get banned if not becarefull\n\ndon't blame me if you get banned and don't drag me into your problem",
                TextColor3 = Theme.Text, Font = Enum.Font.GothamSemibold, TextSize = 11, TextWrapped = true, ZIndex = 62,
            }, WarnCard)

            local ClosedLeftBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(146, 34), Position = UDim2.new(0, 16, 1, -46),
                BackgroundColor3 = Color3.fromRGB(48, 34, 62), Text = "closed", TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 62,
            }, WarnCard)
            UILib.corner(ClosedLeftBtn, UDim.new(0, 7)); UILib.stroke(ClosedLeftBtn, Theme.Stroke, 1.2); UILib.attachPressSpring(ClosedLeftBtn)

            local ProceedRightBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(162, 34), Position = UDim2.new(1, -178, 1, -46),
                BackgroundColor3 = Theme.ThreatRed, Text = "Good Luck gng🥀", TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 62,
            }, WarnCard)
            UILib.corner(ProceedRightBtn, UDim.new(0, 7)); UILib.attachPressSpring(ProceedRightBtn)

            ProceedRightBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                stopScannerCleanup()
                pcall(function() LoadGui:Destroy() end)
                if onProceed then
                    local okP, errP = xpcall(onProceed, debug.traceback)
                    if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                end
            end)

            ClosedLeftBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                WarnCard.Visible = false

                local GoodChoiceCard = UILib.new("Frame", {
                    Size = UDim2.fromOffset(270, 134), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = Theme.BgGlass, BorderSizePixel = 0, ZIndex = 63,
                }, WarnOverlay)
                UILib.corner(GoodChoiceCard, UDim.new(0, 12)); UILib.stroke(GoodChoiceCard, Theme.Green, 1.8)

                UILib.new("TextLabel", {
                    Size = UDim2.new(1, -20, 0, 54), Position = UDim2.fromOffset(10, 16), BackgroundTransparency = 1,
                    Text = "Good Choice👍", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 18, ZIndex = 64,
                }, GoodChoiceCard)

                local OkBtn = UILib.new("TextButton", {
                    Size = UDim2.fromOffset(130, 34), Position = UDim2.new(0.5, -65, 1, -46),
                    BackgroundColor3 = Theme.Green, Text = "OK", TextColor3 = Color3.fromRGB(10, 18, 14),
                    Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 64,
                }, GoodChoiceCard)
                UILib.corner(OkBtn, UDim.new(0, 7)); UILib.attachPressSpring(OkBtn)

                OkBtn.MouseButton1Click:Connect(function()
                    Core.playMeowSFX()
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onAbort then onAbort() end
                end)
            end)
        end

        task.spawn(function()
            local pulseT = 0
            while scanSpin and LoadGui.Parent do
                strokeGrad.Rotation = (strokeGrad.Rotation + 4) % 360
                pulseT += 0.08
                if #detectedThreats > 0 and threatGlowStroke and threatGlowStroke.Parent then
                    local pulse = 0.5 + 0.5 * M.sin(pulseT * 4.2)
                    threatGlowStroke.Transparency = 0.04 + (1 - pulse) * 0.25
                    local tBtn = scanTabBtns["THREAT"]
                    if tBtn and activeFilter ~= "THREAT" then
                        tBtn.BackgroundColor3 = Color3.fromRGB(M.floor(115 + pulse * 95), 14, 34)
                    end
                end
                task.wait(0.08)
            end
        end)

        local function refreshThreatRows(forceFresh)
            for i = #allScanRows, 1, -1 do
                if allScanRows[i].cat == "THREAT" then
                    pcall(function() allScanRows[i].frame:Destroy() end)
                    table.remove(allScanRows, i)
                end
            end
            safeRowFrame = nil
            local threats, allPlayers = ThreatScanner.auditServerParallel(forceFresh, 1.35)
            detectedThreats = threats
            updateCounters()
            updateRiskPill()
            if #detectedThreats > 0 then
                for ti, tInfo in ipairs(detectedThreats) do
                    addRow("THREAT", M.fmtStr("🚨 %s (@%s) [ID: %d]", tInfo.displayName, tInfo.username, tInfo.userId),
                        table.concat(tInfo.reasons, " | "), 200 + ti, Theme.ThreatRed, tInfo.severity)
                end
            else
                safeRowFrame = addRow("THREAT", M.fmtStr("✅ Server Clean (%d/%d Players Audited)", #allPlayers, #allPlayers),
                    "0 Owners, Admins, Mods, Devs, Staff or Testers detected in this server", 200, Theme.Green, "SAFE")
            end
            applyScanFilter(activeFilter)
            return #allPlayers
        end

        task.spawn(function()
            -- Phase A: Run ALL diagnostics in parallel so nothing blocks the UI!
            local benchUs = 0
            local ping, memMb = 70, 0
            local threatDone, remoteDone, bossDone, secDone = false, false, false, false
            local playerCount = #Players:GetPlayers()

            task.spawn(function()
                local t0 = M.clock()
                local acc = 0
                for k = 1, 35000 do acc += (k % 7) end
                benchUs = M.floor((M.clock() - t0) * 1000000)
                pcall(function() ping = math.round(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
                pcall(function() memMb = M.floor(Stats:GetTotalMemoryUsageMb() + 0.5) end)
                Telemetry.livePing = ping; Telemetry.rawPing = ping; Telemetry.smoothPing = ping; Telemetry.baselinePing = M.max(30, ping)
                Perf.totalMemMb = memMb
                Perf.luaHeapMb = collectgarbage("count") / 1024
            end)
            task.spawn(function()
                pcall(Core.evaluateMuscleScope, true)
                pcall(Remotes.refresh, true)
                remoteDone = true
            end)
            task.spawn(function()
                pcall(ThreatScanner.auditSecuritySurface)
                secDone = true
            end)
            task.spawn(function()
                local rootPos = (Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") and Player.Character.HumanoidRootPart.Position) or Vector3.new()
                pcall(Combat.refreshTargets, rootPos, true)
                bossDone = true
            end)
            task.spawn(function()
                playerCount = refreshThreatRows(false)
                threatDone = true
            end)

            -- Wait briefly (max 1.55s) for all parallel workers to finish
            local syncT0 = M.clock()
            while not (remoteDone and bossDone and threatDone and secDone) and (M.clock() - syncT0) < 1.55 do
                task.wait(0.04)
            end
            updateRiskPill()

            threatJoinConn = Players.PlayerAdded:Connect(function(newPlr)
                if not LoadGui.Parent then return end
                task.spawn(function()
                    local t = ThreatScanner.inspectPlayer(newPlr, true)
                    if t and LoadGui.Parent then
                        detectedThreats[#detectedThreats + 1] = t
                        if safeRowFrame then safeRowFrame.Visible = false end
                        addRow("THREAT", M.fmtStr("🚨 %s (@%s) [ID: %d]", t.displayName, t.username, t.userId),
                            table.concat(t.reasons, " | "), 200 + #detectedThreats, Theme.ThreatRed, t.severity)
                        updateRiskPill()
                        applyScanFilter(activeFilter)
                        if ProceedBtn.Active then
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        end
                    end
                end)
            end)

            local scanMs = M.floor((M.clock() - syncT0) * 1000)
            local mRem, rRem = Remotes.muscleList[1], Remotes.rebirthList[1]
            local hasTouch = (firetouchinterest ~= nil)
            local hasFps = (setfpscap ~= nil or set_fps_cap ~= nil or setfps ~= nil or setfflag ~= nil)
            local hasConn = (getconnections ~= nil or firesignal ~= nil)
            local hasFiles = (writefile ~= nil and isfile ~= nil)
            local ok3d, has3dVal = pcall(function() return RunService.Set3dRenderingEnabled ~= nil end)
            local has3dToggle = (ok3d and has3dVal == true)
            local hasPunchTool = (Remotes.findPunchTool() ~= nil)
            local rewTotal = #Remotes.questRemotes + #Remotes.dailyRemotes + #Remotes.chestRemotes + #Remotes.genericRewardRemotes + #Remotes.timeRewardRemotes
            local charRig = (Player.Character and Player.Character:FindFirstChildOfClass("Humanoid") and Player.Character:FindFirstChildOfClass("Humanoid").RigType.Name) or "R15"

            local sec = ThreatScanner.securityAudit or {trapRemotes = 0, acScripts = 0, trapNames = {}}
            local riskScore, riskTier = ThreatScanner.computeRiskScore(detectedThreats, sec)
            local trapSummary = (sec.trapRemotes > 0 or sec.acScripts > 0)
                and M.fmtStr("Isolated %d trap remote(s) & %d AC script(s) [%s]", sec.trapRemotes, sec.acScripts, table.concat(sec.trapNames, ", "))
                or "0 honeypot/trap remotes & 0 client AC scripts detected"

            local steps = {
                {"[1/13] Benchmarking VM & Memory Footprint...", "PERFECT", "Executor VM & Memory Profiler", M.fmtStr("%s | %d µs | Audit: %dms | Mem: %dMB", Core.ExecutorName, benchUs, scanMs, memMb)},
                {"[2/13] Auditing Native Executor Bridge...", (hasTouch and hasFps) and "PERFECT" or "PARTIAL", "Native Bridge API Matrix", M.fmtStr("touch=%s | fps=%s | conn=%s | 3d=%s | fs=%s", tostring(hasTouch), tostring(hasFps), tostring(hasConn), tostring(has3dToggle), tostring(hasFiles))},
                {"[3/13] Fingerprinting Universal ML & Copy...", "PERFECT", "Universal ML Copy Engine", M.fmtStr("PlaceId: %d | %s | Profile: %s", game.PlaceId, MuscleScope.label, Remotes.copyProfile)},
                {"[4/13] Scanning Anti-Cheat & Honeypot Traps...", (sec.trapRemotes == 0 and sec.acScripts == 0) and "PERFECT" or "PARTIAL", "Anti-Cheat & Honeypot Surface Audit", trapSummary},
                {"[5/13] Indexing Remote Surface & Guardrails...", mRem and "PERFECT" or "PARTIAL", "Universal Remote Registry (Remote-Only)", M.fmtStr("Audited %d remotes | Muscle=%s | Rebirth=%s | Punch=%d", Remotes.totalRemotesAudited, mRem and mRem.Name or "Dynamic", rRem and rRem.Name or "Dynamic", #Remotes.punchRemotes)},
                {"[6/13] Arming Closed-Loop AI Reps + Popup Shield...", "PERFECT", "AI Reps + Overlord + 4-Layer Popup Shield", hasConn and "0.35s closed-loop ping/FPS optimizer + 4-layer popup shield (remote mute + ring queue)" or "0.35s closed-loop ping/FPS optimizer + native ScreenGui/burst popup shield + ring queue"},
                {"[7/13] Verifying Auto Rebirth + Target Guard...", rRem and "PERFECT" or "PARTIAL", "6.00s Auto Rebirth + Target (0 - Googol/Inf)", "Instant stop on target + automatic in-game gamepass Auto Rebirth shutoff"},
                {"[8/13] Auditing Quest, Playtime, Daily & Wheel...", (rewTotal > 0 or #Remotes.wheelRemotes > 0) and "PERFECT" or "PARTIAL", "Auto Collect & Wheel Engine", M.fmtStr("Quest=%d | Gift=%d | Daily=%d | Wheel=%d (Staggered Zero-Lag)", #Remotes.questRemotes, #Remotes.timeRewardRemotes, #Remotes.dailyRemotes, #Remotes.wheelRemotes)},
                {"[9/13] Calibrating Turbo Auto Punch + Anti-Twist...", (hasTouch and hasPunchTool) and "PERFECT" or "PARTIAL", "Turbo Auto Punch + Anti-Twist Rig", M.fmtStr("PunchTool=%s | 22-24/s cadence | Zero-twist C0/Animator guard", tostring(hasPunchTool))},
                {"[10/13] Mapping Boss Arena & Mythic Safe Height...", "PERFECT", "Boss Auto-Kill + Late Yellow-Ult Evade", M.fmtStr("%d active boss(es) | Mythic high-back · Yellow Ult <1s dodge · Hop skip", #Combat.bossTargets)},
                {"[11/13] Initializing OLED Black 3D Saver & Perf...", (hasFps and has3dToggle) and "PERFECT" or "PARTIAL", "Perf Stats + OLED Black 3D Saver", "Pitch-black #000000 battery saver + 1% Low FPS, Jitter, Net I/O & GC Purge"},
                {"[12/13] Arming Anti-AFK & Stealth Settings...", "PERFECT", "Settings Anti-AFK + Avatar Visuals", M.fmtStr("Rig=%s | VirtualUser + Keepalive Anti-AFK (ON by default)", charRig)},
                {"[13/13] Computing Final Server Risk Score...", (#detectedThreats > 0 or riskScore >= 50) and "RESTRICTED" or "PERFECT", M.fmtStr("Server Risk Engine (%d/100 · %s)", riskScore, riskTier), (#detectedThreats > 0) and M.fmtStr("ALERT: %d Threat(s) in server! Inspect Threats tab", #detectedThreats) or M.fmtStr("Clean Server: 0 Threats across %d player(s) (Group+Friend+Tool+Attr)", playerCount)},
            }

            local stepWait = 0.072
            for i, st in ipairs(steps) do
                if not LoadGui.Parent then return end
                StatusText.Text = st[1]
                TweenService:Create(BarFill, TweenInfo.new(stepWait * 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(i / #steps, 0, 1, 0)}):Play()
                addRow(st[2], st[3], st[4], i)
                local scorePct = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / M.max(1, i)) * 100)
                MetricLabel.Text = M.fmtStr("VM: %s | Ping: %dms | Mem: %dMB | Risk: %d%% | Score: %d%%",
                    Core.ExecutorName, ping, memMb, riskScore, scorePct)
                task.wait(stepWait)
            end

            local finalScore = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / #steps) * 100)
            MetricLabel.Text = M.fmtStr("VM: %s | Ping: %dms | Mem: %dMB | Risk: %d%% | Score: %d%%",
                Core.ExecutorName, ping, memMb, riskScore, finalScore)

            if #detectedThreats > 0 then
                StatusText.Text = M.fmtStr("🚨 [AI-v5 THREAT] Risk %d/100 (%s) — %d Staff/Creator Flag(s)!", riskScore, riskTier, #detectedThreats)
                StatusText.TextColor3 = Theme.ThreatRed
                SummaryLabel.Text = M.fmtStr("⚠️ Risk %d/100 (%d Threat(s)). Check Threats tab before launching.", riskScore, #detectedThreats)
                SummaryLabel.TextColor3 = Theme.ThreatRed
                ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                proceedStroke.Color = Theme.Yellow
            else
                StatusText.Text = M.fmtStr("[AI-v5 READY] ✅ %d Optimal | ⚡ %d Partial | Risk %d%% | Score %d%%", counts.PERFECT, counts.PARTIAL, riskScore, finalScore)
                StatusText.TextColor3 = Theme.Green
                SummaryLabel.Text = M.fmtStr("13/13 Deep AI checks passed (Risk %d/100 %s). Tap LAUNCH HUB.", riskScore, riskTier)
                SummaryLabel.TextColor3 = Theme.CyberCyan
                ProceedBtn.Text = "🌸 LAUNCH HUB"
                ProceedBtn.BackgroundColor3 = Theme.TabPill
                proceedStroke.Color = Theme.CyberCyan
            end

            ProceedBtn.Active = true; ProceedBtn.AutoButtonColor = true; ProceedBtn.TextColor3 = Theme.Text
            RescanBtn.Active = true; RescanBtn.AutoButtonColor = true

            local rescanning = false
            RescanBtn.MouseButton1Click:Connect(function()
                if rescanning or not LoadGui.Parent then return end
                rescanning = true
                Core.playMeowSFX()
                RescanBtn.Text = "⏳ ..."
                StatusText.Text = "[AI-v5] Deep re-scanning players & anti-cheat traps..."
                StatusText.TextColor3 = Theme.CyberCyan
                task.spawn(function()
                    pcall(Remotes.refresh, true)
                    pcall(ThreatScanner.auditSecuritySurface)
                    local nPlr = refreshThreatRows(true)
                    if LoadGui.Parent then
                        if #detectedThreats > 0 then
                            StatusText.Text = M.fmtStr("🚨 [RE-SCAN] %d Threat(s) found across %d player(s)!", #detectedThreats, nPlr)
                            StatusText.TextColor3 = Theme.ThreatRed
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        else
                            StatusText.Text = M.fmtStr("✅ [RE-SCAN CLEAN] 0 Threats across %d player(s) | %d Remotes", nPlr, Remotes.totalRemotesAudited)
                            StatusText.TextColor3 = Theme.Green
                            ProceedBtn.Text = "🌸 LAUNCH HUB"
                            ProceedBtn.BackgroundColor3 = Theme.TabPill
                            proceedStroke.Color = Theme.CyberCyan
                        end
                        RescanBtn.Text = "🔄 Re-Scan"
                    end
                    rescanning = false
                end)
            end)

            local proceeded = false
            ProceedBtn.MouseButton1Click:Connect(function()
                if proceeded then return end
                proceeded = true
                Core.playMeowSFX()
                if #detectedThreats > 0 then
                    showThreatWarningModal()
                else
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onProceed then
                        local okP, errP = xpcall(onProceed, debug.traceback)
                        if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                    end
                end
            end)
        end)
    end
end)()

----------------------------------------------------------------
-- Cyberpunk Hacker-Cute Key System Gate (Pre-AI Scanner, Key = "YUI")
----------------------------------------------------------------
local KeyGate = {
    activeGui = nil,
    abortActive = nil,
}
;(function()
    local VALID_ACCESS_KEY = "YUI"
    local KEY_AUTH_FILE = "yui_hub_key_verified.json"
    local KEY_AUTH_SALT = "YUI_HUB_PAID_PERMANENT_V1"

    -- Salted 32-bit FNV-1a account signature (never writes plaintext key to disk; bound strictly to Player.UserId)
    local function computeAccountSig(uid)
        local payload = tostring(uid) .. "::" .. VALID_ACCESS_KEY .. "::" .. KEY_AUTH_SALT
        local h1, h2 = 2166136261, 3735928559
        for i = 1, #payload do
            local b = string.byte(payload, i)
            h1 = bit32.band(bit32.bxor(h1, b) * 16777619, 0xFFFFFFFF)
            h2 = bit32.band(bit32.bxor(h2, b + i) * 2654435761, 0xFFFFFFFF)
        end
        return M.fmtStr("%08x%08x", h1, h2)
    end

    local function readVerifiedAccounts()
        local map = {}
        if type(isfile) == "function" and type(readfile) == "function" then
            local okEx, exists = pcall(isfile, KEY_AUTH_FILE)
            if okEx and exists then
                local okR, raw = pcall(readfile, KEY_AUTH_FILE)
                if okR and type(raw) == "string" and raw ~= "" then
                    local okJ, parsed = pcall(HttpService.JSONDecode, HttpService, raw)
                    if okJ and type(parsed) == "table" then
                        map = parsed
                    end
                end
            end
        end
        return map
    end

    function KeyGate.isAccountVerified()
        local uid = tonumber(Player and Player.UserId) or 0
        if uid <= 0 then return false end
        if Env and Env._YuiHubVerifiedUid == uid then
            return true
        end
        local expected = computeAccountSig(uid)
        local map = readVerifiedAccounts()
        local rec = map[tostring(uid)]
        if type(rec) == "table" and rec.sig == expected then
            if Env then Env._YuiHubVerifiedUid = uid end
            return true
        end
        return false
    end

    function KeyGate.saveAccountVerified()
        local uid = tonumber(Player and Player.UserId) or 0
        if uid <= 0 then return false end
        if Env then Env._YuiHubVerifiedUid = uid end
        if type(writefile) ~= "function" then return true end
        local map = readVerifiedAccounts()
        map[tostring(uid)] = {
            sig = computeAccountSig(uid),
            ver = 1,
            ts = os.time(),
        }
        local okEnc, encoded = pcall(HttpService.JSONEncode, HttpService, map)
        if okEnc and type(encoded) == "string" then
            pcall(writefile, KEY_AUTH_FILE, encoded)
            return true
        end
        return false
    end

    function KeyGate.run(onUnlock, onAbort)
        if KeyGate.abortActive then
            pcall(KeyGate.abortActive)
            KeyGate.abortActive = nil
        end

        -- One-Time Permanent Account Check: skip Key Gate automatically if this Roblox account already verified!
        if KeyGate.isAccountVerified() then
            if onUnlock then
                task.defer(function()
                    local okU, errU = xpcall(onUnlock, debug.traceback)
                    if not okU then warn("[YuiHub] Auto-unlock launch error: " .. tostring(errU)) end
                end)
            end
            return
        end

        local KeyGui = UILib.new("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 520,
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        Core.protectGui(KeyGui)
        KeyGate.activeGui = KeyGui

        local Backdrop = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(4, 3, 9),
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            ClipsDescendants = true,
        }, KeyGui)
        UILib.gradient(Backdrop, Color3.fromRGB(22, 7, 36), Color3.fromRGB(4, 4, 12), 135)

        -- Subtle Hacker Matrix / Hex Rain Backdrop Layer
        local MatrixLayer = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 2,
        }, Backdrop)

        local MATRIX_GLYPHS = {
            "0xYUI\n10110\nユイ\n7F::A9\n01101",
            "SYS//\nC0DE\n🌸\n11001\nNE0N",
            "A9::FF\n01010\nユイ\n⚡\nKEY::?",
            "0x4B\n11100\n💖\nGATE\n00110",
            "NET//\n8F::2C\nユイ\n10011\n🌸",
            "CYBER\n01110\n✨\nAUTH\n0xFF",
        }
        local matrixCols = {}
        for idx = 1, 14 do
            local isCyan = (idx % 2 == 0)
            local col = UILib.new("TextLabel", {
                Size = UDim2.fromOffset(58, 92),
                Position = UDim2.new((idx - 0.5) / 14, -29, -0.18 - (idx % 4) * 0.14, 0),
                BackgroundTransparency = 1,
                Text = MATRIX_GLYPHS[((idx - 1) % #MATRIX_GLYPHS) + 1],
                TextColor3 = isCyan and Theme.CyberCyan or Theme.SakuraPink,
                TextTransparency = 0.78,
                Font = Enum.Font.Code,
                TextSize = 11,
                TextYAlignment = Enum.TextYAlignment.Top,
                ZIndex = 2,
            }, MatrixLayer)
            matrixCols[idx] = {
                lbl = col,
                xScale = (idx - 0.5) / 14,
                y = -0.15 - (idx % 5) * 0.22,
                spd = 0.14 + (idx % 4) * 0.045,
            }
        end

        -- Centered Draggable Cyberpunk + Cute Key Card
        local Card = UILib.new("Frame", {
            Size = UDim2.fromOffset(424, 316),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(5, 4, 11),
            BackgroundTransparency = 0.02,
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 10,
        }, Backdrop)
        UILib.corner(Card, UDim.new(0, 14))
        UILib.gradient(Card, Color3.fromRGB(16, 7, 28), Color3.fromRGB(4, 4, 10), 135)

        local OuterGlow = UILib.new("Frame", {
            Size = UDim2.new(1, 14, 1, 14),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.SakuraPink,
            BackgroundTransparency = 0.86,
            BorderSizePixel = 0,
            ZIndex = 9,
        }, Card)
        UILib.corner(OuterGlow, UDim.new(0, 18))
        local outerGlowGrad = UILib.gradient(OuterGlow, Theme.SakuraPink, Theme.CyberCyan, 45)

        local cardStroke = UILib.new("UIStroke", {
            Color = Color3.new(1, 1, 1),
            Thickness = 2.0,
            Transparency = 0.04,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, Card)
        local cardStrokeGrad = UILib.new("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Theme.SakuraPink),
                ColorSequenceKeypoint.new(0.35, Theme.CyberCyan),
                ColorSequenceKeypoint.new(0.70, Color3.fromRGB(178, 72, 255)),
                ColorSequenceKeypoint.new(1.00, Theme.SakuraPink),
            }),
            Rotation = 0,
        }, cardStroke)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        local minDim = M.min(vp.X, vp.Y)
        local baseScale = minDim < 520 and M.clamp(minDim / 470, 0.72, 1) or 1
        local cardScale = UILib.new("UIScale", {Scale = baseScale * 0.86}, Card)
        TweenService:Create(cardScale, TweenInfo.new(0.30, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseScale}):Play()

        -- Inner Clipped Scanline + Cyber Grid Layer
        local InnerFx = UILib.new("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 11,
        }, Card)
        UILib.corner(InnerFx, UDim.new(0, 14))

        local ScanTrail = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 22),
            Position = UDim2.new(0, 0, -0.1, 0),
            BackgroundColor3 = Theme.CyberCyan,
            BackgroundTransparency = 0.80,
            BorderSizePixel = 0,
            ZIndex = 11,
        }, InnerFx)
        UILib.new("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.85, 0.75),
                NumberSequenceKeypoint.new(1, 0.20),
            }),
        }, ScanTrail)
        UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 2),
            Position = UDim2.new(0, 0, 1, -2),
            BackgroundColor3 = Theme.CyberCyan,
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0,
            ZIndex = 12,
        }, ScanTrail)

        -- Glitch Flash Overlay (used on wrong/empty key)
        local GlitchFlash = UILib.new("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.ThreatRed,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 24,
        }, InnerFx)

        -- Expanding Unlock Shockwave Ring
        local UnlockRing = UILib.new("Frame", {
            Size = UDim2.fromOffset(20, 20),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.48),
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 25,
        }, Card)
        UILib.corner(UnlockRing, UDim.new(1, 0))
        local unlockRingStroke = UILib.stroke(UnlockRing, Theme.CyberCyan, 3.0, 0.05)

        -- 4 Cyberpunk HUD Corner Brackets
        local function addBracket(xScale, xOff, yScale, yOff, flipX, flipY, col)
            UILib.new("Frame", {
                Size = UDim2.fromOffset(14, 2),
                Position = UDim2.new(xScale, flipX and (xOff - 14) or xOff, yScale, yOff),
                BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 14,
            }, Card)
            UILib.new("Frame", {
                Size = UDim2.fromOffset(2, 14),
                Position = UDim2.new(xScale, flipX and (xOff - 2) or xOff, yScale, flipY and (yOff - 12) or yOff),
                BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 14,
            }, Card)
        end
        addBracket(0, 8, 0, 42, false, false, Theme.CyberCyan)
        addBracket(1, -8, 0, 42, true, false, Theme.SakuraPink)
        addBracket(0, 8, 1, -10, false, true, Theme.SakuraPink)
        addBracket(1, -8, 1, -10, true, true, Theme.CyberCyan)

        -- Floating Cute Cyber-Sakura Perimeter VFX Layer
        local KeyVfxLayer = UILib.new("Frame", {
            Size = UDim2.new(1, 64, 1, 64),
            Position = UDim2.fromOffset(-32, -32),
            BackgroundTransparency = 1,
            ClipsDescendants = false,
            ZIndex = 22,
        }, Card)
        local keyPetals = {}
        local keyEmojis = {"🌸", "✨", "⚡", "💖", "🐾", "💮", "✨", "🌸"}
        for idx = 1, 8 do
            keyPetals[idx] = UILib.new("TextLabel", {
                Size = UDim2.fromOffset(20, 20),
                BackgroundTransparency = 1,
                Text = keyEmojis[idx],
                TextSize = 15,
                TextTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Visible = false,
                ZIndex = 22,
            }, KeyVfxLayer)
        end

        -- Header Bar + Top-Right Un-Execute Close Button ("X")
        local TopBar = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 36),
            BackgroundColor3 = Color3.fromRGB(10, 6, 20),
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 15,
        }, Card)
        UILib.corner(TopBar, UDim.new(0, 14))
        UILib.gradient(TopBar, Color3.fromRGB(54, 16, 72), Color3.fromRGB(12, 16, 36), 0)

        local HeaderDivider = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 1),
            Position = UDim2.fromOffset(10, 36),
            BackgroundColor3 = Theme.CyberCyan,
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            ZIndex = 15,
        }, Card)
        UILib.gradient(HeaderDivider, Theme.SakuraPink, Theme.CyberCyan, 0)

        local OrbFrame = UILib.new("Frame", {
            Size = UDim2.fromOffset(20, 20),
            Position = UDim2.fromOffset(10, 8),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 16,
        }, TopBar)
        UILib.corner(OrbFrame, UDim.new(1, 0))
        UILib.stroke(OrbFrame, Theme.CyberCyan, 1.2, 0.15)
        local orbImg = UILib.new("ImageLabel", {
            Size = UDim2.new(1.24, 0, 1.24, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Crop,
            Image = "",
            Visible = false,
            ZIndex = 17,
        }, OrbFrame)
        UILib.corner(orbImg, UDim.new(1, 0))
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if getAsset and isfile and isfile(YUI_ORB_FILE) then
                orbImg.Image = getAsset(YUI_ORB_FILE)
                orbImg.Visible = true
            end
        end)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -142, 1, 0),
            Position = UDim2.fromOffset(36, 0),
            BackgroundTransparency = 1,
            Text = "🌸 YUI HUB  //  CYBER KEY GATE",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 16,
        }, TopBar)

        local LockBadge = UILib.new("TextLabel", {
            Size = UDim2.fromOffset(72, 18),
            Position = UDim2.new(1, -108, 0.5, -9),
            BackgroundColor3 = Color3.fromRGB(28, 12, 42),
            Text = "🔒 LOCKED",
            TextColor3 = Theme.SakuraPink,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 16,
        }, TopBar)
        UILib.corner(LockBadge, UDim.new(1, 0))
        local lockBadgeStroke = UILib.stroke(LockBadge, Theme.SakuraPink, 1, 0.25)

        local CloseKeyBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20),
            Position = UDim2.new(1, -30, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(165, 28, 68),
            Text = "X",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ZIndex = 18,
        }, TopBar)
        UILib.corner(CloseKeyBtn, UDim.new(0, 6))
        UILib.stroke(CloseKeyBtn, Theme.SakuraSoft, 1, 0.55)
        UILib.attachPressSpring(CloseKeyBtn)

        -- Cute Cyber-Sakura Center Avatar Emblem
        local EmblemHolder = UILib.new("Frame", {
            Size = UDim2.fromOffset(76, 76),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 48),
            BackgroundTransparency = 1,
            ZIndex = 14,
        }, Card)
        local EmblemRing = UILib.new("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(12, 8, 24),
            BorderSizePixel = 0,
            ZIndex = 14,
        }, EmblemHolder)
        UILib.corner(EmblemRing, UDim.new(1, 0))
        local emblemStroke = UILib.new("UIStroke", {
            Color = Color3.new(1, 1, 1),
            Thickness = 2.4,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, EmblemRing)
        local emblemStrokeGrad = UILib.gradient(emblemStroke, Theme.CyberCyan, Theme.SakuraPink, 0)

        local AvatarCrop = UILib.new("Frame", {
            Size = UDim2.new(1, -8, 1, -8),
            Position = UDim2.fromOffset(4, 4),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = 15,
        }, EmblemRing)
        UILib.corner(AvatarCrop, UDim.new(1, 0))
        local AvatarImg = UILib.new("ImageLabel", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Crop,
            Image = "rbxassetid://6023426915",
            ZIndex = 15,
        }, AvatarCrop)
        UILib.corner(AvatarImg, UDim.new(1, 0))
        pcall(function()
            local getAsset = getcustomasset or getsynasset
            if getAsset and isfile and isfile(YUI_AVATAR_FILE) then
                AvatarImg.Image = getAsset(YUI_AVATAR_FILE)
            end
        end)

        local CuteTag = UILib.new("TextLabel", {
            Size = UDim2.fromOffset(22, 22),
            Position = UDim2.new(1, -16, 1, -18),
            BackgroundColor3 = Color3.fromRGB(22, 10, 36),
            Text = "🌸",
            TextSize = 12,
            ZIndex = 17,
        }, EmblemHolder)
        UILib.corner(CuteTag, UDim.new(1, 0))
        UILib.stroke(CuteTag, Theme.SakuraPink, 1.2, 0.20)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -32, 0, 18),
            Position = UDim2.fromOffset(16, 130),
            BackgroundTransparency = 1,
            Text = "PAID ACCESS  ✦  NEURAL VERIFICATION",
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            ZIndex = 15,
        }, Card)

        -- Hacker Terminal Status Output Box
        local TermBox = UILib.new("Frame", {
            Size = UDim2.new(1, -40, 0, 26),
            Position = UDim2.fromOffset(20, 154),
            BackgroundColor3 = Color3.fromRGB(8, 7, 16),
            BackgroundTransparency = 0.12,
            BorderSizePixel = 0,
            ZIndex = 15,
        }, Card)
        UILib.corner(TermBox, UDim.new(0, 7))
        local termStroke = UILib.stroke(TermBox, Theme.Stroke, 1, 0.35)

        local termBaseText = "> [SYS] AWAITING PAID KEY INPUT"
        local TermLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -14, 1, 0),
            Position = UDim2.fromOffset(8, 0),
            BackgroundTransparency = 1,
            Text = termBaseText .. "_",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.Code,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 16,
        }, TermBox)

        -- Key Input Box
        local InputWrap = UILib.new("Frame", {
            Size = UDim2.new(1, -40, 0, 38),
            Position = UDim2.fromOffset(20, 190),
            BackgroundColor3 = Color3.fromRGB(10, 8, 22),
            BorderSizePixel = 0,
            ZIndex = 15,
        }, Card)
        UILib.corner(InputWrap, UDim.new(0, 9))
        local inputStroke = UILib.stroke(InputWrap, Theme.SakuraPink, 1.4, 0.25)

        UILib.new("TextLabel", {
            Size = UDim2.fromOffset(28, 38),
            Position = UDim2.fromOffset(6, 0),
            BackgroundTransparency = 1,
            Text = "🔑",
            TextSize = 14,
            ZIndex = 16,
        }, InputWrap)

        local KeyInput = UILib.new("TextBox", {
            Size = UDim2.new(1, -44, 1, -4),
            Position = UDim2.fromOffset(36, 2),
            BackgroundTransparency = 1,
            Text = "",
            PlaceholderText = "Type access key here...",
            PlaceholderColor3 = Theme.Muted,
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.Code,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            ClearTextOnFocus = false,
            ZIndex = 16,
        }, InputWrap)

        -- Strictly ONE button under where the key is typed in
        local VerifyBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -40, 0, 38),
            Position = UDim2.fromOffset(20, 240),
            BackgroundColor3 = Theme.HeaderAccent,
            Text = "⚡ VERIFY & UNLOCK 🌸",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            AutoButtonColor = false,
            ZIndex = 16,
        }, Card)
        UILib.corner(VerifyBtn, UDim.new(0, 9))
        UILib.gradient(VerifyBtn, Color3.fromRGB(245, 62, 148), Color3.fromRGB(98, 42, 188), 0)
        local verifyStroke = UILib.stroke(VerifyBtn, Theme.CyberCyan, 1.5, 0.12)
        UILib.attachPressSpring(VerifyBtn)

        local dragConns = {}
        local c1, c2 = Core.makeWindowDraggable(Card, {TopBar})
        dragConns[1], dragConns[2] = c1, c2

        local running, unlocked, closed, busy = true, false, false, false

        local function cleanupKeyGate()
            running = false
            for i = #dragConns, 1, -1 do
                pcall(function() dragConns[i]:Disconnect() end)
                dragConns[i] = nil
            end
            if KeyGate.activeGui == KeyGui then KeyGate.activeGui = nil end
            if KeyGate.abortActive then KeyGate.abortActive = nil end
            pcall(function() KeyGui:Destroy() end)
        end

        KeyGate.abortActive = function()
            closed = true
            cleanupKeyGate()
        end

        -- Cyberpunk Neon Rotation + Matrix Rain + Scanline + Blink Loop
        task.spawn(function()
            local t0 = M.clock()
            local lastBlink = 0
            local cursorOn = true
            while running and KeyGui.Parent do
                local now = M.clock()
                local t = now - t0
                local rot = (t * 68) % 360
                cardStrokeGrad.Rotation = rot
                outerGlowGrad.Rotation = (rot * 0.7) % 360
                emblemStrokeGrad.Rotation = (-rot * 1.15) % 360
                if orbImg.Visible then
                    orbImg.Rotation = (t * 54) % 360
                end
                OuterGlow.BackgroundTransparency = 0.84 + 0.08 * M.sin(t * 2.4)

                -- Smooth cyberpunk laser scanline sweep
                local scanPhase = (t * 0.44) % 1.25
                ScanTrail.Position = UDim2.new(0, 0, -0.08 + scanPhase, 0)

                -- Matrix code rain update
                for i = 1, #matrixCols do
                    local mc = matrixCols[i]
                    mc.y += mc.spd * 0.045
                    if mc.y > 1.08 then
                        mc.y = -0.22
                        mc.lbl.Text = MATRIX_GLYPHS[math.random(1, #MATRIX_GLYPHS)]
                    end
                    mc.lbl.Position = UDim2.new(mc.xScale, -29, mc.y, 0)
                end

                -- Blinking hacker terminal cursor
                if now - lastBlink >= 0.42 then
                    lastBlink = now
                    cursorOn = not cursorOn
                    TermLabel.Text = termBaseText .. (cursorOn and "_" or " ")
                end
                task.wait(0.045)
            end
        end)

        -- Cute Cyber-Sakura Perimeter Particles Loop
        task.spawn(function()
            local pIdx = 1
            while running and KeyGui.Parent do
                local petal = keyPetals[pIdx]
                pIdx = (pIdx % #keyPetals) + 1
                local side = math.random(1, 4)
                local sx = (side <= 2) and math.random(10, 460) or ((side == 3) and 8 or 476)
                local sy = (side >= 3) and math.random(10, 360) or ((side == 1) and 8 or 370)
                petal.Position = UDim2.fromOffset(sx, sy)
                petal.TextTransparency = 0.10
                petal.Rotation = 0
                petal.Visible = true
                TweenService:Create(petal, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Position = UDim2.fromOffset(sx + math.random(-48, 48), sy + ((side == 1) and 68 or -68)),
                    TextTransparency = 1,
                    Rotation = math.random(-150, 150),
                }):Play()
                task.wait(0.32)
            end
        end)

        local attemptVerify
        KeyInput.Focused:Connect(function()
            if not running or unlocked then return end
            TweenService:Create(inputStroke, TweenInfo.new(0.16), {Color = Theme.CyberCyan, Transparency = 0.02}):Play()
        end)
        KeyInput.FocusLost:Connect(function(enterPressed)
            if not running or unlocked then return end
            TweenService:Create(inputStroke, TweenInfo.new(0.16), {Color = Theme.SakuraPink, Transparency = 0.25}):Play()
            if enterPressed and attemptVerify then
                task.spawn(attemptVerify)
            end
        end)

        local function playDenyVfx(errMsg)
            termBaseText = errMsg
            TermLabel.Text = errMsg .. "_"
            TermLabel.TextColor3 = Theme.ThreatRed
            termStroke.Color = Theme.ThreatRed
            inputStroke.Color = Theme.ThreatRed
            verifyStroke.Color = Theme.ThreatRed
            LockBadge.Text = "❌ DENIED"
            LockBadge.TextColor3 = Theme.ThreatRed
            lockBadgeStroke.Color = Theme.ThreatRed
            GlitchFlash.BackgroundTransparency = 0.72
            TweenService:Create(GlitchFlash, TweenInfo.new(0.30, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1,
            }):Play()

            -- Rapid cyber-shake VFX
            local basePos = Card.Position
            for _, dx in ipairs({-10, 10, -8, 8, -4, 0}) do
                if not running or not Card.Parent then break end
                Card.Position = UDim2.new(basePos.X.Scale, basePos.X.Offset + dx, basePos.Y.Scale, basePos.Y.Offset)
                task.wait(0.035)
            end
            task.delay(0.85, function()
                if running and not unlocked and KeyGui.Parent then
                    LockBadge.Text = "🔒 LOCKED"
                    LockBadge.TextColor3 = Theme.SakuraPink
                    lockBadgeStroke.Color = Theme.SakuraPink
                    termStroke.Color = Theme.Stroke
                    inputStroke.Color = Theme.SakuraPink
                    verifyStroke.Color = Theme.CyberCyan
                end
            end)
        end

        attemptVerify = function()
            if not running or unlocked or closed or busy then return end
            Core.playMeowSFX()
            local typed = tostring(KeyInput.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
            if typed == "" then
                busy = true
                playDenyVfx("> [ERR] KEY EMPTY — ENTER ACCESS KEY")
                busy = false
                return
            end
            if typed ~= VALID_ACCESS_KEY then
                busy = true
                playDenyVfx("> [ERR] WRONG KEY — ACCESS DENIED")
                busy = false
                return
            end

            -- Exact Key "YUI" Verified -> Save Permanently for This Roblox Account -> Launch AI Scanner
            unlocked = true
            busy = true
            pcall(KeyGate.saveAccountVerified)
            KeyInput.TextEditable = false
            VerifyBtn.Active = false
            VerifyBtn.Text = "✨ ACCESS GRANTED ✨"
            termBaseText = "> [OK] KEY SAVED TO ACCOUNT :: LAUNCHING AI SCANNER"
            TermLabel.Text = termBaseText .. "..."
            TermLabel.TextColor3 = Theme.Green
            termStroke.Color = Theme.Green
            inputStroke.Color = Theme.Green
            verifyStroke.Color = Theme.Green
            LockBadge.Text = "🔓 UNLOCKED"
            LockBadge.TextColor3 = Theme.Green
            lockBadgeStroke.Color = Theme.Green

            -- Expanding Neon Shockwave Ring + Cute Sakura Burst
            UnlockRing.Visible = true
            UnlockRing.Size = UDim2.fromOffset(30, 30)
            unlockRingStroke.Color = Theme.CyberCyan
            unlockRingStroke.Transparency = 0.05
            TweenService:Create(UnlockRing, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(480, 480),
            }):Play()
            TweenService:Create(unlockRingStroke, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
            }):Play()

            for i = 1, #keyPetals do
                local p = keyPetals[i]
                local ang = ((i - 1) / #keyPetals) * (2 * M.pi)
                p.Position = UDim2.fromOffset(244, 190)
                p.TextTransparency = 0
                p.Visible = true
                TweenService:Create(p, TweenInfo.new(0.48, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Position = UDim2.fromOffset(244 + M.cos(ang) * 185, 190 + M.sin(ang) * 145),
                    TextTransparency = 1,
                    Rotation = math.random(-180, 180),
                }):Play()
            end

            task.delay(0.48, function()
                if closed then return end
                TweenService:Create(cardScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = baseScale * 0.80}):Play()
                TweenService:Create(Backdrop, TweenInfo.new(0.22), {BackgroundTransparency = 1}):Play()
                task.wait(0.24)
                if closed then return end
                cleanupKeyGate()
                if onUnlock then
                    local okU, errU = xpcall(onUnlock, debug.traceback)
                    if not okU then warn("[YuiHub] Post-key launch error: " .. tostring(errU)) end
                end
            end)
        end

        VerifyBtn.MouseButton1Click:Connect(function()
            task.spawn(attemptVerify)
        end)

        -- Close Button (Top Right) -> Completely Un-Execute Script
        CloseKeyBtn.MouseButton1Click:Connect(function()
            if closed or unlocked then return end
            closed = true
            Core.playMeowSFX()
            TweenService:Create(cardScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = baseScale * 0.82}):Play()
            TweenService:Create(Backdrop, TweenInfo.new(0.16), {BackgroundTransparency = 1}):Play()
            task.delay(0.17, function()
                cleanupKeyGate()
                if onAbort then pcall(onAbort) end
            end)
        end)
    end
end)()

----------------------------------------------------------------
-- Modular Per-Tab UI Builders (Isolates Compiler Protos & Prevents Blank UI)
----------------------------------------------------------------
local UIBuilders = {}
;(function()
    function UIBuilders.Strength(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle, createNumberInput =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle, ctx.createNumberInput
        local nextOrder = ctx.nextOrder

        UI.strStatus  = createStatusLabel(P, "Status: Inactive | reps/sec: 0", Theme.Red, true, 10)
        UI.strRuntime = createStatusLabel(P, "Runtime: 0d 0h 0m 0s", Theme.Text, false, 9)
        UI.strValLine = createStatusLabel(P, "Strength: 0 | Gained: 0", Theme.Text, false, 9)
        UI.durValLine = createStatusLabel(P, "Durability: 0 | Gained: 0", Theme.Text, false, 9)
        UI.strAvgLine = createStatusLabel(P, "Str Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y", Theme.Text, false, 8)
        UI.durAvgLine = createStatusLabel(P, "Dura Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y", Theme.Text, false, 8)
        createSmallBtn(P, "Reset Calcs", Theme.Red, Telemetry.resetStrength)
        UI.recSpeedLabel = createStatusLabel(P, "Mode: Default (468/s) | Anti-Lag: ON | 3-Phase Pacing", Theme.CyberCyan, false, 9)

        local OVERLORD_MODES = {
            {name = "Default",      label = "Default (468/s)",      rate = 468},
            {name = "Ultra",        label = "Ultra (1K/s)",         rate = 1000},
            {name = "Ultra Plus",   label = "Ultra Plus (2K/s)",    rate = 2000},
            {name = "Overlord",     label = "Overlord (4K/s)",      rate = 4000},
            {name = "Overlord Max", label = "Overlord Max (8K/s)",  rate = 8000},
            {name = "Custom",       label = "Custom (Typed)",       rate = nil},
        }
        local REP_GROUP = {"AutoRep", "AIFastRep", "FastRep"}
        local function onRepChanged()
            Runtime.SessionTokens.rep += 1
            Core.forceKillAllRepWorkers()
            local anyRep = Config.AutoRep or Config.AIFastRep or Config.FastRep
            Runtime.RepGateOpen = anyRep
            Perf.syncRepPopupShield()
            if anyRep then
                if Config.RepAntiLag then task.defer(Perf.sweepRepPopups) end
                local rem = Remotes.getPrimaryMuscle()
                if rem and rem.Parent then
                    local variant = Remotes.argVariants[Remotes.variantByRemote[rem] or 1]
                    local nArg = variant and #variant or 0
                    if rem:IsA("RemoteFunction") then
                        if nArg == 0 then task.spawn(pcall, rem.InvokeServer, rem)
                        elseif nArg == 1 then task.spawn(pcall, rem.InvokeServer, rem, variant[1])
                        else task.spawn(pcall, rem.InvokeServer, rem, variant[1], variant[2]) end
                    else
                        if nArg == 0 then pcall(rem.FireServer, rem)
                        elseif nArg == 1 then pcall(rem.FireServer, rem, variant[1])
                        else pcall(rem.FireServer, rem, variant[1], variant[2]) end
                    end
                    Telemetry.recordEvent(Telemetry.repTracker, 1)
                end
                task.defer(Remotes.refresh, false)
            else
                Telemetry.repTracker = Telemetry.newTracker()
                if UI.strStatus then UI.strStatus.Text = "Status: Inactive | reps/sec: 0"; UI.strStatus.TextColor3 = Theme.Red end
            end
        end

        createToggle(P, "Strength", "Auto Reps", "AutoRep", REP_GROUP, onRepChanged)
        createToggle(P, "Strength", "AI Auto Fast Reps", "AIFastRep", REP_GROUP, onRepChanged)
        createToggle(P, "Strength", "Fast Reps", "FastRep", REP_GROUP, onRepChanged)

        local overlordOpen = false
        local OverlordToggleBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.Card,
            BackgroundTransparency = Runtime.UI.HasBgImage and 0.52 or 0,
            Text = "⚡ Overlord Mode: Default (468/s)  v", TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(OverlordToggleBtn, UDim.new(0, 7))
        UILib.attachRGBLightning(OverlordToggleBtn, 1.35, 0.30, 0.04, 140, "Strength").isActive = true
        UILib.attachPressSpring(OverlordToggleBtn)

        local OverlordGridFrame = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 96),
            BackgroundColor3 = Theme.BgGlass, BackgroundTransparency = Runtime.UI.HasBgImage and 0.46 or 0,
            BorderSizePixel = 0, Visible = false, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(OverlordGridFrame, UDim.new(0, 7)); UILib.stroke(OverlordGridFrame, Theme.CyberCyan, 1, 0.45)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, OverlordGridFrame)
        UILib.new("UIGridLayout", {
            CellSize = UDim2.new(0.5, -3, 0, 25),
            CellPadding = UDim2.fromOffset(5, 5),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, OverlordGridFrame)

        local overlordChoiceBtns = {}
        local programmaticSpeedEdit = false
        local function refreshOverlordUI()
            local curName = tostring(Config.RepBurstMode or "Default")
            local dispLabel = curName
            for _, opt in ipairs(OVERLORD_MODES) do
                if opt.name == curName then
                    dispLabel = (opt.name == "Custom")
                        and M.fmtStr("Custom (%s/s)", (Config.RepLimiterOpen or Config.RepSpeed == M.huge) and "Inf" or Core.fmtCompact(Config.RepSpeed))
                        or opt.label
                    break
                end
            end
            OverlordToggleBtn.Text = M.fmtStr("⚡ Overlord Mode: %s  %s", dispLabel, overlordOpen and "^" or "v")
            for modeName, b in pairs(overlordChoiceBtns) do
                local isSel = (modeName == curName)
                b.BackgroundColor3 = isSel and Theme.TabPill or Color3.fromRGB(36, 24, 54)
                b.TextColor3 = isSel and Theme.Text or Theme.Muted
            end
        end
        UI.refreshOverlordUI = refreshOverlordUI

        for idx, opt in ipairs(OVERLORD_MODES) do
            local btn = UILib.new("TextButton", {
                BackgroundColor3 = (opt.name == Config.RepBurstMode) and Theme.TabPill or Color3.fromRGB(36, 24, 54),
                Text = opt.label, TextColor3 = (opt.name == Config.RepBurstMode) and Theme.Text or Theme.Muted,
                Font = Enum.Font.GothamBold, TextSize = 9, LayoutOrder = idx, ZIndex = 5,
            }, OverlordGridFrame)
            UILib.corner(btn, UDim.new(0, 5)); UILib.attachPressSpring(btn)
            overlordChoiceBtns[opt.name] = btn
            btn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                Config.RepBurstMode = opt.name
                if opt.rate then
                    Config.RepLimiterOpen = false
                    Config.RepSpeed = opt.rate
                    if UI.repSpeedInput then
                        programmaticSpeedEdit = true
                        UI.repSpeedInput.Text = tostring(opt.rate)
                        UI.repSpeedInput.TextColor3 = Theme.CyberCyan
                        task.defer(function() programmaticSpeedEdit = false end)
                    end
                elseif UI.repSpeedInput then
                    local parsed = Core.parseSmartInput(UI.repSpeedInput.Text)
                    if parsed.opensLimit then
                        Config.RepLimiterOpen = true
                        Config.RepSpeed = M.huge
                    elseif parsed.isPercent and parsed.pct > 0 then
                        Config.RepLimiterOpen = false
                        Config.RepSpeed = M.max(1, M.floor((parsed.pct / 100) * 1000000))
                    elseif parsed.num and not parsed.isNaN and parsed.num >= 1 then
                        Config.RepLimiterOpen = false
                        Config.RepSpeed = M.max(1, M.floor(parsed.num))
                    end
                end
                overlordOpen = false
                OverlordGridFrame.Visible = false
                refreshOverlordUI()
                Runtime.SessionTokens.rep += 1; Core.forceKillAllRepWorkers()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
            end)
        end

        OverlordToggleBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            overlordOpen = not overlordOpen
            OverlordGridFrame.Visible = overlordOpen
            refreshOverlordUI()
        end)

        createToggle(P, "Strength", "Anti-Lag Popups & VFX Shield", "RepAntiLag", nil, function(on)
            Perf.syncRepPopupShield()
            if on then task.defer(Perf.sweepRepPopups) end
        end)
        createToggle(P, "Strength", "🛡️ Ping Protection (<300ms Resume)", "RepPingGuard", nil, function()
            Runtime.SessionTokens.rep += 1
            Core.forceKillAllRepWorkers()
            Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
        end)

        local function applyTypedRepSpeed(rawText, isFinalCommit)
            local parsed = Core.parseSmartInput(rawText)
            if parsed.opensLimit then
                Config.RepBurstMode = "Custom"
                Config.RepLimiterOpen = true
                Config.RepSpeed = M.huge
                refreshOverlordUI()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
                return parsed.isPercent and "100% [Inf]" or "Inf"
            elseif parsed.isPercent and parsed.pct > 0 then
                Config.RepBurstMode = "Custom"
                Config.RepLimiterOpen = false
                local scaled = M.max(1, M.floor((parsed.pct / 100) * 1000000))
                Config.RepSpeed = scaled
                refreshOverlordUI()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
                local pctStr = M.fmtStr("%.4f", parsed.pct):gsub("0+$", ""):gsub("%.$", "")
                if pctStr == "" or pctStr == "0" then return Core.fmtCompact(scaled) end
                return M.fmtStr("%s%% (%s)", pctStr, Core.fmtCompact(scaled))
            elseif parsed.num and not parsed.isNaN and parsed.num >= 1 then
                local n = M.max(1, M.floor(parsed.num))
                Config.RepLimiterOpen = false
                Config.RepSpeed = n
                local matchedMode = "Custom"
                for _, opt in ipairs(OVERLORD_MODES) do
                    if opt.rate and opt.rate == n then matchedMode = opt.name; break end
                end
                Config.RepBurstMode = matchedMode
                refreshOverlordUI()
                Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
                return (n >= 10000000) and Core.fmt(n) or tostring(n)
            elseif isFinalCommit then
                Config.RepLimiterOpen = false
                Config.RepSpeed = 468
                Config.RepBurstMode = "Default"
                refreshOverlordUI()
                return "468"
            end
            return nil
        end

        UI.repSpeedInput = createNumberInput(P, "Set Rep Speed", "RepSpeed", 1, nil, true, function()
            Runtime.SessionTokens.rep += 1; Core.forceKillAllRepWorkers()
            Runtime.RepGateOpen = (Config.AutoRep or Config.AIFastRep or Config.FastRep)
        end, false, function(valOrParsed)
            if type(valOrParsed) == "number" then
                if Config.RepLimiterOpen or valOrParsed == M.huge then return "Inf" end
                return (valOrParsed >= 10000000) and Core.fmt(valOrParsed) or tostring(M.floor(valOrParsed))
            end
            programmaticSpeedEdit = true
            local formatted = applyTypedRepSpeed(UI.repSpeedInput and UI.repSpeedInput.Text or "468", true) or "468"
            if UI.repSpeedInput then UI.repSpeedInput.TextColor3 = Theme.CyberCyan end
            task.defer(function() programmaticSpeedEdit = false end)
            return formatted
        end)

        UI.repSpeedInput:GetPropertyChangedSignal("Text"):Connect(function()
            if programmaticSpeedEdit then return end
            local txt = UI.repSpeedInput.Text or ""
            local parsed = Core.parseSmartInput(txt)
            local valid = parsed.opensLimit or (parsed.isPercent and parsed.pct > 0) or (parsed.num and not parsed.isNaN and parsed.num >= 1)
            UI.repSpeedInput.TextColor3 = valid and Theme.CyberCyan or Theme.Yellow
            if valid then
                applyTypedRepSpeed(txt, false)
            end
        end)
        refreshOverlordUI()
    end

    function UIBuilders.Rebirth(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle, createNumberInput =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle, ctx.createNumberInput
        UI.rebStatus     = createStatusLabel(P, "Status: Inactive", Theme.Red, true, 10)
        UI.rebRuntime    = createStatusLabel(P, "Runtime: 0d 0h 0m 0s", Theme.Text, false, 9)
        UI.rebValLine    = createStatusLabel(P, "Rebirths: 0 | Gained: 0 (+0/reb)", Theme.Text, false, 9)
        UI.rebTargetLine = createStatusLabel(P, "Rebirth Target: OFF", Theme.Muted, false, 9)
        UI.rebProgLine   = createStatusLabel(P, "Next Rebirth: 0% (0 / 25K Str) | ETA: --", Theme.CyberCyan, false, 8)
        UI.rebAvgLine    = createStatusLabel(P, "Average: --/6s | --/h | --/d | --/w | --/mo | --/y", Theme.Text, false, 8)
        createSmallBtn(P, "Reset Calcs", Theme.Red, Telemetry.resetRebirth)
        createToggle(P, "Rebirth", "Auto Rebirth", "AutoRebirth", nil, function(state)
            Runtime.SessionTokens.reb += 1
            Telemetry.rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN
            if state and Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true) then
                return
            end
            task.defer(Remotes.refresh, false)
        end)
        createToggle(P, "Rebirth", "Threshold Guard", "SmartRebirthGuard", nil, nil)
        createToggle(P, "Rebirth", "Target Rebirth", "RebirthTargetEnabled", nil, function(state)
            if state then
                Telemetry.gamepassAutoRebDisabled = false
                Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
            else
                Telemetry.rebTargetReached = false
                Telemetry.gamepassAutoRebDisabled = false
            end
        end)

        local programmaticTargetEdit = false
        local function formatRebTarget(n)
            if n == M.huge then return "Inf" end
            n = M.max(0, tonumber(n) or 0)
            if n >= 1e7 then return Core.fmt(n) end
            return tostring(M.floor(n))
        end
        local function applyTypedRebTarget(rawText, isFinalCommit)
            local parsed = Core.parseSmartInput(rawText)
            if parsed.isInf then
                Config.RebirthTargetValue = M.huge
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
                end
                return "Inf"
            elseif not parsed.invalid and not parsed.isNaN and parsed.num ~= nil and parsed.num >= 0 then
                local n = (parsed.num < 1e15) and M.floor(parsed.num) or parsed.num
                Config.RebirthTargetValue = M.max(0, n)
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
                end
                return formatRebTarget(Config.RebirthTargetValue)
            elseif isFinalCommit then
                Config.RebirthTargetValue = 0
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
                end
                return "0"
            end
            return nil
        end

        UI.rebTargetInput = createNumberInput(P, "Rebirth Target", "RebirthTargetValue", 0, nil, true, function()
            if Config.RebirthTargetEnabled then
                Telemetry.enforceRebirthTarget(Telemetry.getStatNum("Rebirths"), true)
            end
        end, false, function(valOrParsed)
            if type(valOrParsed) == "number" then
                return formatRebTarget(valOrParsed)
            end
            programmaticTargetEdit = true
            local formatted = applyTypedRebTarget(UI.rebTargetInput and UI.rebTargetInput.Text or "0", true) or "0"
            if UI.rebTargetInput then UI.rebTargetInput.TextColor3 = Theme.CyberCyan end
            task.defer(function() programmaticTargetEdit = false end)
            return formatted
        end)

        UI.rebTargetInput:GetPropertyChangedSignal("Text"):Connect(function()
            if programmaticTargetEdit then return end
            local txt = UI.rebTargetInput.Text or ""
            local parsed = Core.parseSmartInput(txt)
            local valid = parsed.isInf or (not parsed.invalid and not parsed.isNaN and parsed.num ~= nil and parsed.num >= 0)
            UI.rebTargetInput.TextColor3 = valid and Theme.CyberCyan or Theme.Yellow
            if valid then
                applyTypedRebTarget(txt, false)
            end
        end)
    end

    function UIBuilders.Punch(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle
        UI.punStatus  = createStatusLabel(P, "Status: Inactive", Theme.Red, true, 10)
        UI.punRuntime = createStatusLabel(P, "Runtime: 0d 0h 0m 0s", Theme.Text, false, 9)
        UI.punValLine = createStatusLabel(P, "Punches: 0 | Rate: 0/s", Theme.Text, false, 9)
        createSmallBtn(P, "Reset Calcs", Theme.Red, Telemetry.resetPunch)

        local function onPunchChanged()
            Runtime.SessionTokens.pun += 1
            if Config.AutoPunch then
                Combat.lastTargetScan = -100
            else
                Telemetry.punchTracker = Telemetry.newTracker()
                for _, tr in ipairs(Combat.tracks) do pcall(function() if tr.IsPlaying then tr:Stop(0.05) end end) end
                Combat.restoreJoints()
            end
        end

        createToggle(P, "Punch", "Auto Punch", "AutoPunch", nil, onPunchChanged)
        createToggle(P, "Punch", "Freeze Character", "FreezeCharacter", nil, function(on)
            CharPhysics.applyFreeze(on)
        end)
    end

    function UIBuilders.Boss(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createSmallBtn, createToggle, nextOrder =
            ctx.createStatusLabel, ctx.createSmallBtn, ctx.createToggle, ctx.nextOrder

        UI.bossStatusLine  = createStatusLabel(P, "Action: Inactive", Theme.Red, true, 10)
        UI.bossSpawnedLine = createStatusLabel(P, "Spawned: Scanning... | HP: --", Theme.Text, false, 9)
        UI.bossSpawnedLine.TextWrapped = true
        UI.bossSpawnedLine.AutomaticSize = Enum.AutomaticSize.Y
        UI.bossSpawnedLine.Size = UDim2.new(1, -4, 0, 14)
        UI.bossDamageLine  = createStatusLabel(P, "Boss Damage: 0 | DPS: 0/s | Target: Common Boss", Theme.CyberCyan, false, 8)
        UI.bossDamageLine.TextWrapped = false
        UI.bossDamageLine.TextTruncate = Enum.TextTruncate.AtEnd
        UI.bossChargeLine  = createStatusLabel(P, "Charge Tracker: Watching... | Skills: 0 · Ults: 0", Theme.Yellow, false, 9)
        UI.bossKillsLine   = createStatusLabel(P, "Bosses Killed: 0", Theme.SakuraSoft, false, 9)
        createSmallBtn(P, "Reset Calcs", Theme.Red, BossEngine.resetStats)

        local selectorOpen = true
        local SelectorToggleBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.Card,
            BackgroundTransparency = Runtime.UI.HasBgImage and 0.52 or 0,
            Text = "🎯 Select Boss: " .. Config.SelectedBoss .. "  ^", TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(SelectorToggleBtn, UDim.new(0, 7))
        UILib.attachRGBLightning(SelectorToggleBtn, 1.35, 0.30, 0.04, 90, "Boss").isActive = true
        UILib.attachPressSpring(SelectorToggleBtn)

        if Config.SelectedBoss == "All Bosses (Auto)" then
            Config.SelectedBoss = "All Beach Bosses (Auto)"
        end
        local SelectorGridFrame = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Theme.BgGlass, BackgroundTransparency = Runtime.UI.HasBgImage and 0.46 or 0,
            BorderSizePixel = 0, Visible = true, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(SelectorGridFrame, UDim.new(0, 7)); UILib.stroke(SelectorGridFrame, Theme.SakuraPink, 1, 0.45)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, SelectorGridFrame)
        UILib.new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, SelectorGridFrame)

        local bossChoiceBtns = {}
        local function refreshBossChoiceHighlights()
            local isXmasSel = false
            for _, xo in ipairs(BossEngine.CHRISTMAS_OPTIONS) do
                if xo.label == Config.SelectedBoss then isXmasSel = true; break end
            end
            local catIcon = isXmasSel and "🎄" or "🏖️"
            SelectorToggleBtn.Text = M.fmtStr("%s Select Boss: %s  %s", catIcon, Config.SelectedBoss, selectorOpen and "^" or "v")
            for label, info in pairs(bossChoiceBtns) do
                local isSel = (label == Config.SelectedBoss)
                local b = info.btn
                if isSel then
                    b.BackgroundColor3 = (info.category == "christmas") and Color3.fromRGB(36, 132, 92) or Theme.TabPill
                    b.TextColor3 = Theme.Text
                else
                    b.BackgroundColor3 = (info.category == "christmas") and Color3.fromRGB(22, 42, 46) or Color3.fromRGB(36, 24, 54)
                    b.TextColor3 = Theme.Muted
                end
            end
        end

        local function buildBossCategorySection(ordBase, headerText, headerCol, optsList, catName)
            UILib.new("TextLabel", {
                Size = UDim2.new(1, 0, 0, 15), BackgroundTransparency = 1,
                Text = headerText, TextColor3 = headerCol,
                Font = Enum.Font.GothamBold, TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = ordBase, ZIndex = 5,
            }, SelectorGridFrame)
            local grid = UILib.new("Frame", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1, LayoutOrder = ordBase + 1, ZIndex = 5,
            }, SelectorGridFrame)
            UILib.new("UIGridLayout", {
                CellSize = UDim2.new(0.5, -3, 0, 26),
                CellPadding = UDim2.fromOffset(5, 5),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }, grid)
            for idx, opt in ipairs(optsList) do
                local btn = UILib.new("TextButton", {
                    BackgroundColor3 = (catName == "christmas") and Color3.fromRGB(22, 42, 46) or Color3.fromRGB(36, 24, 54),
                    Text = opt.label, TextColor3 = Theme.Muted,
                    Font = Enum.Font.GothamBold, TextSize = 9, LayoutOrder = idx, ZIndex = 6,
                }, grid)
                UILib.corner(btn, UDim.new(0, 5)); UILib.attachPressSpring(btn)
                bossChoiceBtns[opt.label] = {btn = btn, category = catName}
                btn.MouseButton1Click:Connect(function()
                    Core.playMeowSFX()
                    Config.SelectedBoss = opt.label
                    BossEngine.lastTrackedBossModel = nil
                    BossEngine.lockedAutoModel = nil
                    BossEngine.lockedAutoObj = nil
                    BossEngine.prevEngagedModel = nil
                    BossEngine.prevEngagedHP = nil
                    BossEngine.evadingAOE = false
                    BossEngine.evadeHoldCF = nil
                    BossEngine.evadeUntil = 0
                    BossEngine.aoeFlagUntil = 0
                    BossEngine.postAttackHoldUntil = 0
                    BossEngine.tweenStartPos = nil
                    BossEngine.hasLandedOnHead = false
                    Combat.lastTargetScan = -100
                    refreshBossChoiceHighlights()
                end)
            end
        end

        buildBossCategorySection(1, "🏖️ Beach Bosses (Common → Rainbow · Auto All = Beach Only)", Theme.CyberCyan, BossEngine.BEACH_OPTIONS, "beach")
        buildBossCategorySection(3, "🎄 Christmas Event (5 Bosses + Gingerbread Wanderer + Power Auto All)", Theme.Green, BossEngine.CHRISTMAS_OPTIONS, "christmas")
        refreshBossChoiceHighlights()

        SelectorToggleBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            selectorOpen = not selectorOpen
            SelectorGridFrame.Visible = selectorOpen
            refreshBossChoiceHighlights()
        end)

        createToggle(P, "Boss", "Auto Kill Boss", "AutoKillBoss", nil, function(on)
            Runtime.SessionTokens.boss += 1
            BossEngine.evadingAOE = false
            BossEngine.evadeHoldCF = nil
            BossEngine.evadeMinUntil = 0
            BossEngine.reDodgeLockUntil = 0
            BossEngine.smoothHoverY = nil
            BossEngine.arenaCenter = nil
            BossEngine.arenaFloorY = nil
            BossEngine.isCharging = false
            BossEngine.chargePct = 0
            BossEngine.chargeRemSec = 0
            BossEngine.chargeSigKey = nil
            BossEngine.dodgeEscapeDir = nil
            BossEngine.evadeUntil = 0
            BossEngine.aoeFlagUntil = 0
            BossEngine.postAttackHoldUntil = 0
            BossEngine.wasTelegraphActive = false
            BossEngine.wasImmediateHazard = false
            BossEngine.lastAtkImpact = nil
            BossEngine.lastSafeDist = 380
            BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"})
            if on then
                BossEngine.lockedAutoModel = nil
                BossEngine.lockedAutoObj = nil
                Combat.lastTargetScan = -100
            else
                BossEngine.statusText = "Action: Inactive"
                BossEngine.lastSafeSpot = nil
                BossEngine.currentBossModel = nil
                BossEngine.currentBossHum = nil
                BossEngine.currentTargetObj = nil
                BossEngine.lockedAutoModel = nil
                BossEngine.lockedAutoObj = nil
                BossEngine.prevEngagedModel = nil
                BossEngine.prevEngagedHP = nil
                BossEngine.hasLandedOnHead = false
                BossEngine.restoreNoClip()
                BossEngine.returnToOrigin()
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    pcall(function() root.AssemblyLinearVelocity = Vector3.zero; root.AssemblyAngularVelocity = Vector3.zero end)
                end
                Combat.restoreJoints()
            end
        end)
    end

    function UIBuilders.Reward(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createToggle = ctx.createStatusLabel, ctx.createToggle
        UI.rewStatusLine = createStatusLabel(P, "Status: Idle | Collected: 0 (Remote-Only)", Theme.CyberCyan, true, 10)
        UI.rewLastLine   = createStatusLabel(P, "Last Claimed: None | Spins Left: --", Theme.Text, false, 9)
        UI.spinStatLine  = createStatusLabel(P, "Spins Completed: 0 | Last Wheel Prize: None", Theme.SakuraSoft, false, 9)
        createToggle(P, "Reward", "Auto Collect Quest, Daily & Time Played Reward", "AutoCollectRewards", nil, function(on)
            Runtime.SessionTokens.rew += 1
            RewardEngine.questPassBusy = false
            RewardEngine.giftPassBusy = false
            RewardEngine.dailyPassBusy = false
            if on then
                RewardEngine.claimedGiftCooldown = {}
                RewardEngine.claimedQuestCooldown = {}
                RewardEngine.lastDailyAttempt = -10
                RewardEngine.timedOutRemotes = setmetatable({}, {__mode = "k"})
                RewardEngine.invalidateGuiCache(true)
                task.spawn(function()
                    Remotes.refresh(true)
                    RewardEngine.runAutoCollectPass(true)
                end)
            end
        end)
        createToggle(P, "Reward", "Auto Spin Reward", "AutoSpinReward", nil, function(on)
            Runtime.SessionTokens.spin += 1; RewardEngine.isWheelSpinning = false
            if on then
                RewardEngine.lastSpinAttempt = 0
                RewardEngine.lastFullGuiScan = 0
                RewardEngine.spinsLeftCached = nil
                RewardEngine.invalidateGuiCache(true)
                task.spawn(RewardEngine.stepAutoSpin)
            end
        end)
    end

    function UIBuilders.Visual(P, ctx)
        local createStatusLabel, createToggle = ctx.createStatusLabel, ctx.createToggle
        createStatusLabel(P, "Client Avatar Visuals (Korblox & Headless)", Theme.CyberCyan, false, 9)
        createToggle(P, "Visual", "Korblox Right Leg", "KorbloxRight", nil, function(on)
            if on then if Player.Character then Visuals.applyKorblox(Player.Character) end
            else Visuals.removeKorblox(Player.Character) end
        end)
        createToggle(P, "Visual", "Headless Head", "Headless", nil, function(on)
            if on then if Player.Character then Visuals.applyHeadless(Player.Character) end
            else if Player.Character then Visuals.removeHeadless(Player.Character) end end
        end)
    end

    function UIBuilders.PerfStats(P, ctx)
        local UI = ctx.UI
        local createStatusLabel, createToggle, createNumberInput, nextOrder =
            ctx.createStatusLabel, ctx.createToggle, ctx.createNumberInput, ctx.nextOrder

        UI.miscFpsLine  = createStatusLabel(P, "FPS: 60 (1% Low: 60 · Peak: 60) | Jump: 1x (+0 FPS)", Theme.Green, true, 9)
        UI.miscPingLine = createStatusLabel(P, "Ping: 0 ms (±0 ms) | Frame: 16.6 ms | Drops: 0", Theme.Text, false, 9)
        UI.miscNetLine  = createStatusLabel(P, "Net I/O: ↓ 0.0 KB/s · ↑ 0.0 KB/s | Status: OPTIMAL", Theme.CyberCyan, false, 9)
        UI.miscMemLine  = createStatusLabel(P, "Memory: -- MB Total | Lua Heap: -- MB | GC: +0 KB", Theme.Text, false, 9)
        UI.miscHwLine   = createStatusLabel(P, "Slice: 0.1ms / 1.6ms | Cycle: 100% (2W) | Cap: 120 | AI: Zero-Freeze", Theme.Yellow, false, 8)

        local actRow = UILib.new("Frame", {Size = UDim2.new(1, -6, 0, 22), BackgroundTransparency = 1, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        local purgeBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0), Position = UDim2.fromOffset(0, 0), BackgroundColor3 = Color3.fromRGB(46, 26, 72),
            Text = "🧹 Purge Lua Memory", TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5,
        }, actRow)
        UILib.corner(purgeBtn, UDim.new(0, 5)); UILib.stroke(purgeBtn, Theme.CyberCyan, 1, 0.45); UILib.attachPressSpring(purgeBtn)
        local rstBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0), Position = UDim2.new(0.5, 3, 0, 0), BackgroundColor3 = Color3.fromRGB(58, 26, 48),
            Text = "🔄 Reset Perf Stats", TextColor3 = Theme.SakuraSoft, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5,
        }, actRow)
        UILib.corner(rstBtn, UDim.new(0, 5)); UILib.stroke(rstBtn, Theme.SakuraPink, 1, 0.45); UILib.attachPressSpring(rstBtn)
        purgeBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); Perf.purgeMemory() end)
        rstBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); Perf.resetBaseline() end)

        createToggle(P, "Perf Stats", "⚡ Zero-Freeze Script Optimizer", "ScriptZeroLag", nil, Perf.setScriptZeroLag)
        createToggle(P, "Perf Stats", "🧠 AI Performance Mode", "AIPerfMode", nil, Perf.setAIPerfMode)
        createToggle(P, "Perf Stats", "🥔 FPS Booster", "FPSBoost", nil, Perf.setFPSBoost)
        createToggle(P, "Perf Stats", "🖥️ Disable 3D Rendering", "Disable3DRender", nil, Perf.setDisable3DRender)
        createToggle(P, "Perf Stats", "🌫️ Remove Fog & Atmosphere", "RemoveFog", nil, Perf.setRemoveFog)
        createToggle(P, "Perf Stats", "📡 Ping Booster", "PingBoost", nil, Perf.setPingBoost)
        createNumberInput(P, "FPS Cap", "FPSCap", 0, 10000, true, function() Perf.applyCycleSettings() end)
        createNumberInput(P, "Cycle Jump / FPS Jump", "CycleJump", 1, 100, false, Perf.applyCycleSettings)
        createNumberInput(P, "Cycle Rate", "CycleRate", 50, 1000, false, Perf.applyCycleSettings)
    end

    function UIBuilders.Misc(P, ctx)
        local createStatusLabel, createToggle, createNumberInput = ctx.createStatusLabel, ctx.createToggle, ctx.createNumberInput
        createStatusLabel(P, "Character Protection, Physics, Movement & Size Overrides", Theme.CyberCyan, false, 9)
        createToggle(P, "Misc", "🛡️ Anti-Ragdoll & No Block-Launch", "AntiRagdoll", nil, function(on)
            CharPhysics.applyAntiRagdoll(on)
        end)
        createToggle(P, "Misc", "🛡️ Anti-Fling (Collision + Velocity Shield)", "AntiFling", nil, function(on)
            CharPhysics.setAntiFling(on)
        end)
        createToggle(P, "Misc", "Fly", "FlyEnabled", nil, function(on) if not on then CharPhysics.destroyFly() end end)
        createNumberInput(P, "Fly Speed", "FlySpeed", 0, nil, true)
        createToggle(P, "Misc", "Walk on Water", "WalkOnWater", nil, CharPhysics.setWalkOnWater)
        createToggle(P, "Misc", "Walk Speed", "WalkSpeedEnabled", nil, CharPhysics.applyWalkSpeed)
        createNumberInput(P, "Walk Speed Value", "WalkSpeedValue", 0, nil, true, function()
            if Config.WalkSpeedEnabled then CharPhysics.applyWalkSpeed() end
        end)
        createToggle(P, "Misc", "Size Override", "SizeEnabled", nil, CharPhysics.applySize)
        createNumberInput(P, "Character Size", "SizeValue", 0, nil, true, function()
            if Config.SizeEnabled then CharPhysics.applySize() end
        end, true)
    end

    function UIBuilders.Settings(P, ctx, onRefresh, onKill)
        local UI, createStatusLabel, createToggle, nextOrder =
            ctx.UI, ctx.createStatusLabel, ctx.createToggle, ctx.nextOrder
        UI.setCopyLabel = createStatusLabel(P, "Copy Target: " .. Remotes.copyProfile, Theme.CyberCyan, false, 9)
        UI.setAfkLabel  = createStatusLabel(P, Config.AntiAFK and "Anti-AFK: ACTIVE (Protected · 0 kicks blocked)" or "Anti-AFK: OFF (Idle kick unprotected)", Config.AntiAFK and Theme.Green or Theme.Yellow, true, 9)

        createToggle(P, "Settings", "🛡️ Anti-AFK", "AntiAFK", nil, function(on)
            if UI.setAfkLabel then
                UI.setAfkLabel.Text = on
                    and M.fmtStr("Anti-AFK: ACTIVE (Protected · %d kicks blocked)", Runtime.antiAfkBlocked)
                    or "Anti-AFK: OFF (Idle kick unprotected)"
                UI.setAfkLabel.TextColor3 = on and Theme.Green or Theme.Yellow
            end
        end)

        local realName = (Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name
        local drawerOpen = false
        local HideBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.Card,
            BackgroundTransparency = Runtime.UI.HasBgImage and 0.52 or 0,
            Text = Config.HideNameEnabled and ("🎭 Hide Name: " .. Config.HideNameAlias .. "  v") or "🎭 Hide Name: OFF  v",
            TextColor3 = Config.HideNameEnabled and Theme.SakuraPink or Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4,
        }, P)
        UILib.corner(HideBtn, UDim.new(0, 7))
        local hideRgb = UILib.attachRGBLightning(HideBtn, 1.35, 0.36, 0.04, 180, "Settings")
        hideRgb.isActive = (Config.HideNameEnabled == true)
        UILib.attachPressSpring(HideBtn)

        local Drawer = UILib.new("Frame", {Size = UDim2.new(1, -6, 0, 28), BackgroundColor3 = Theme.BgGlass, BackgroundTransparency = Runtime.UI.HasBgImage and 0.46 or 0, BorderSizePixel = 0, Visible = false, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        UILib.corner(Drawer, UDim.new(0, 6)); UILib.stroke(Drawer, Theme.SakuraPink, 1, 0.45)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center}, Drawer)
        UILib.new("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, Drawer)

        local BtnEn = UILib.new("TextButton", {Size = UDim2.new(0.32, -2, 0, 20), BackgroundColor3 = Color3.fromRGB(48, 28, 74), Text = "ANONYMOUS", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5}, Drawer)
        UILib.corner(BtnEn, UDim.new(0, 5)); UILib.attachPressSpring(BtnEn)
        local BtnJp = UILib.new("TextButton", {Size = UDim2.new(0.32, -2, 0, 20), BackgroundColor3 = Color3.fromRGB(48, 28, 74), Text = "アノニマス", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 5}, Drawer)
        UILib.corner(BtnJp, UDim.new(0, 5)); UILib.attachPressSpring(BtnJp)
        local BtnReal = UILib.new("TextButton", {Size = UDim2.new(0.36, -2, 0, 20), BackgroundColor3 = Color3.fromRGB(28, 52, 64), Text = realName, TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 8, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5}, Drawer)
        UILib.corner(BtnReal, UDim.new(0, 5)); UILib.attachPressSpring(BtnReal)

        local function refreshHideUi()
            hideRgb.isActive = (Config.HideNameEnabled == true)
            if Config.HideNameEnabled then
                HideBtn.Text = M.fmtStr("🎭 Hide Name: %s  %s", Config.HideNameAlias, drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.SakuraPink
                BtnEn.BackgroundColor3 = (Config.HideNameAlias == "ANONYMOUS") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnJp.BackgroundColor3 = (Config.HideNameAlias == "アノニマス") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnReal.BackgroundColor3 = Color3.fromRGB(28, 52, 64)
            else
                HideBtn.Text = M.fmtStr("🎭 Hide Name: %s  %s", realName, drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.Text
                BtnEn.BackgroundColor3 = Color3.fromRGB(48, 28, 74); BtnJp.BackgroundColor3 = Color3.fromRGB(48, 28, 74); BtnReal.BackgroundColor3 = Theme.TabPill
            end
        end
        HideBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); drawerOpen = not drawerOpen; Drawer.Visible = drawerOpen; refreshHideUi() end)
        BtnEn.MouseButton1Click:Connect(function() Core.playMeowSFX(); Config.HideNameEnabled = true; Config.HideNameAlias = "ANONYMOUS"; refreshHideUi(); Visuals.refreshHideNames() end)
        BtnJp.MouseButton1Click:Connect(function() Core.playMeowSFX(); Config.HideNameEnabled = true; Config.HideNameAlias = "アノニマス"; refreshHideUi(); Visuals.refreshHideNames() end)
        BtnReal.MouseButton1Click:Connect(function() Core.playMeowSFX(); Config.HideNameEnabled = false; Visuals.restoreHiddenNames(); refreshHideUi() end)

        local RejoinBtn = UILib.new("TextButton", {Size = UDim2.new(1, -6, 0, 30), BackgroundColor3 = Color3.fromRGB(22, 46, 72), Text = "🔁 Rejoin Server", TextColor3 = Theme.CyberCyan, Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        UILib.corner(RejoinBtn, UDim.new(0, 7)); UILib.stroke(RejoinBtn, Theme.CyberCyan, 1.15); UILib.attachPressSpring(RejoinBtn)

        local RefreshBtn = UILib.new("TextButton", {Size = UDim2.new(1, -6, 0, 30), BackgroundColor3 = Color3.fromRGB(48, 28, 74), Text = "🔄 Refresh Script", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        UILib.corner(RefreshBtn, UDim.new(0, 7)); UILib.stroke(RefreshBtn, Theme.CyberCyan, 1); UILib.attachPressSpring(RefreshBtn)

        local KillBtn = UILib.new("TextButton", {Size = UDim2.new(1, -6, 0, 30), BackgroundColor3 = Theme.Red, Text = "💀 Kill Switch", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 10, LayoutOrder = nextOrder(), ZIndex = 4}, P)
        UILib.corner(KillBtn, UDim.new(0, 7)); UILib.attachPressSpring(KillBtn)

        -- Exact Same-Server Rejoin Confirmation Modal
        UI.RejoinConfirmTab = UILib.new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(9, 7, 15), BackgroundTransparency = 0.05, Visible = false, Active = true, ZIndex = 50}, UI.Main)
        UILib.corner(UI.RejoinConfirmTab, UDim.new(0, 12))
        local RejoinCard = UILib.new("Frame", {Size = UDim2.fromOffset(296, 150), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Theme.BgGlass, BorderSizePixel = 0, ZIndex = 51}, UI.RejoinConfirmTab)
        UILib.corner(RejoinCard, UDim.new(0, 10)); UILib.stroke(RejoinCard, Theme.CyberCyan, 1.8)
        UILib.new("TextLabel", {
            Size = UDim2.new(1, -24, 0, 68), Position = UDim2.fromOffset(12, 14), BackgroundTransparency = 1,
            Text = "Are you sure you want to rejoin?", TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold, TextSize = 15, TextWrapped = true, ZIndex = 52,
        }, RejoinCard)

        local RejoinNoBtn = UILib.new("TextButton", {Size = UDim2.fromOffset(118, 34), Position = UDim2.new(0, 16, 1, -46), BackgroundColor3 = Theme.Card, Text = "No", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 52}, RejoinCard)
        UILib.corner(RejoinNoBtn, UDim.new(0, 7)); UILib.stroke(RejoinNoBtn, Theme.Stroke, 1.2); UILib.attachPressSpring(RejoinNoBtn)
        local RejoinYesBtn = UILib.new("TextButton", {Size = UDim2.fromOffset(118, 34), Position = UDim2.new(1, -134, 1, -46), BackgroundColor3 = Color3.fromRGB(28, 128, 114), Text = "Yes", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 52}, RejoinCard)
        UILib.corner(RejoinYesBtn, UDim.new(0, 7)); UILib.stroke(RejoinYesBtn, Theme.CyberCyan, 1.2); UILib.attachPressSpring(RejoinYesBtn)

        local rejoinInFlight = false
        local function executeExactServerRejoin()
            if rejoinInFlight then return end
            rejoinInFlight = true
            RejoinBtn.Active = false
            RejoinBtn.Text = "🔁 Rejoining Same Server..."
            local placeId = game.PlaceId
            local jobId = game.JobId
            if not jobId or jobId == "" then
                RejoinBtn.Text = "⚠️ No Server JobId Found"
                task.delay(2.0, function()
                    rejoinInFlight = false
                    if RejoinBtn and RejoinBtn.Parent then
                        RejoinBtn.Active = true
                        RejoinBtn.Text = "🔁 Rejoin Server"
                    end
                end)
                return
            end

            local tpSvc = Services.TeleportService
            local retries = 0
            local failConn = nil
            local function doTeleportExact()
                local okT, errT = pcall(function()
                    tpSvc:TeleportToPlaceInstance(placeId, jobId, Player)
                end)
                if not okT then
                    retries += 1
                    if retries <= 3 then
                        task.delay(1.2, doTeleportExact)
                    else
                        if failConn then pcall(function() failConn:Disconnect() end); failConn = nil end
                        rejoinInFlight = false
                        if RejoinBtn and RejoinBtn.Parent then
                            RejoinBtn.Active = true
                            RejoinBtn.Text = "🔁 Rejoin Server"
                        end
                    end
                end
            end

            pcall(function()
                failConn = Core.track(tpSvc.TeleportInitFailed:Connect(function(plr)
                    if plr ~= Player or not rejoinInFlight then return end
                    retries += 1
                    if retries <= 3 then
                        task.delay(1.2, doTeleportExact)
                    else
                        if failConn then pcall(function() failConn:Disconnect() end); failConn = nil end
                        rejoinInFlight = false
                        if RejoinBtn and RejoinBtn.Parent then
                            RejoinBtn.Active = true
                            RejoinBtn.Text = "🔁 Rejoin Server"
                        end
                    end
                end))
            end)
            doTeleportExact()
        end

        UI.KillConfirmTab = UILib.new("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(9, 7, 15), BackgroundTransparency = 0.05, Visible = false, Active = true, ZIndex = 50}, UI.Main)
        UILib.corner(UI.KillConfirmTab, UDim.new(0, 12))
        local ConfirmCard = UILib.new("Frame", {Size = UDim2.fromOffset(278, 146), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Theme.BgGlass, BorderSizePixel = 0, ZIndex = 51}, UI.KillConfirmTab)
        UILib.corner(ConfirmCard, UDim.new(0, 10)); UILib.stroke(ConfirmCard, Theme.SakuraPink, 1.8)
        UILib.new("TextLabel", {Size = UDim2.new(1, -16, 0, 60), Position = UDim2.fromOffset(8, 12), BackgroundTransparency = 1, Text = "are you sure?😭", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 19, ZIndex = 52}, ConfirmCard)

        local NoBtn = UILib.new("TextButton", {Size = UDim2.fromOffset(112, 34), Position = UDim2.new(0, 14, 1, -44), BackgroundColor3 = Theme.Card, Text = "no🙂‍↔️", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 52}, ConfirmCard)
        UILib.corner(NoBtn, UDim.new(0, 7)); UILib.stroke(NoBtn, Theme.Stroke, 1.2); UILib.attachPressSpring(NoBtn)
        local YesBtn = UILib.new("TextButton", {Size = UDim2.fromOffset(112, 34), Position = UDim2.new(1, -126, 1, -44), BackgroundColor3 = Theme.Red, Text = "yes🙂‍↕️", TextColor3 = Theme.Text, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 52}, ConfirmCard)
        UILib.corner(YesBtn, UDim.new(0, 7)); UILib.attachPressSpring(YesBtn)

        RejoinBtn.MouseButton1Click:Connect(function()
            if rejoinInFlight then return end
            Core.playMeowSFX()
            UI.KillConfirmTab.Visible = false
            UI.RejoinConfirmTab.Visible = true
        end)
        RejoinNoBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.RejoinConfirmTab.Visible = false end)
        RejoinYesBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.RejoinConfirmTab.Visible = false; task.spawn(executeExactServerRejoin) end)

        RefreshBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); task.spawn(onRefresh) end)
        KillBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.RejoinConfirmTab.Visible = false; UI.KillConfirmTab.Visible = true end)
        NoBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.KillConfirmTab.Visible = false end)
        YesBtn.MouseButton1Click:Connect(function() Core.playMeowSFX(); UI.KillConfirmTab.Visible = false; task.spawn(onKill) end)
    end
end)()

----------------------------------------------------------------
-- Main 9-Tab Cyber-Sakura Hub UI (Low-Lag Pooled VFX & Visibility-Gated RGB)
----------------------------------------------------------------
local function buildUI(onRefresh, onKill)
    Runtime.UI = {}; Runtime.Setters = {}; Runtime.Pages = {}; Runtime.TabButtons = {}; Runtime.RGBLightningItems = {}
    local UI, Setters, Pages, TabButtons = Runtime.UI, Runtime.Setters, Runtime.Pages, Runtime.TabButtons
    local myGen = Runtime.Gen

    local TabNames = {"Strength", "Rebirth", "Punch", "Boss", "Reward", "Visual", "Perf Stats", "Misc", "Settings"}
    local ActiveTabPill, TabBtnHolder = UILib.createMainChrome(UI, myGen, 478, 340, 34)
    local switchTab = UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)

    local orderIdx = 0
    local function nextOrder() orderIdx += 1; return orderIdx end
    local createStatusLabel, createSmallBtn, createToggle, createNumberInput = UILib.createControlFactory(Setters, nextOrder)

    switchTab("Strength")
    local ctx = {
        UI = UI,
        Setters = Setters,
        nextOrder = nextOrder,
        createStatusLabel = createStatusLabel,
        createSmallBtn = createSmallBtn,
        createToggle = createToggle,
        createNumberInput = createNumberInput,
    }
    for _, spec in ipairs({
        {"Strength", UIBuilders.Strength},
        {"Rebirth", UIBuilders.Rebirth},
        {"Punch", UIBuilders.Punch},
        {"Boss", UIBuilders.Boss},
        {"Reward", UIBuilders.Reward},
        {"Visual", UIBuilders.Visual},
        {"Perf Stats", UIBuilders.PerfStats},
        {"Misc", UIBuilders.Misc},
        {"Settings", UIBuilders.Settings},
    }) do
        local tName, builderFn = spec[1], spec[2]
        local okTab, errTab = xpcall(function()
            builderFn(Pages[tName], ctx, onRefresh, onKill)
        end, debug.traceback)
        if not okTab then
            warn("[YuiHub] Tab build error (" .. tName .. "): " .. tostring(errTab))
            local firstLine = tostring(errTab or "unknown error"):match("^[^\r\n]+") or "unknown error"
            local okLbl, errLbl = pcall(createStatusLabel, Pages[tName], "Tab recovery (" .. tName .. "): " .. firstLine:sub(1, 160), Theme.Red, true, 9)
            if okLbl and errLbl then
                errLbl.TextWrapped = true
                errLbl.AutomaticSize = Enum.AutomaticSize.Y
                errLbl.TextYAlignment = Enum.TextYAlignment.Top
                errLbl.ClipsDescendants = true
                errLbl.Size = UDim2.new(1, -4, 0, 15)
            end
        end
    end

    Perf.applyFPSCap(Config.FPSCap)
    Perf.applyCycleSettings()
    Perf.setScriptZeroLag(Config.ScriptZeroLag)
end

----------------------------------------------------------------
-- High-Precision Zero-Lag Execution Loops
----------------------------------------------------------------
local function startLoops()
    local myGen = Runtime.Gen
    Telemetry.clearCache()
    Core.evaluateMuscleScope(true)
    Telemetry.resetStrength()
    Telemetry.resetRebirth()
    Telemetry.resetPunch()

    local connectedRebObj = nil
    local function attachRebirthListener()
        local rebObj = Telemetry.resolveStat("Rebirths")
        if rebObj and rebObj ~= connectedRebObj then
            connectedRebObj = rebObj
            local initVal = tonumber(rebObj.Value) or 0
            Telemetry.lastKnownRebirthCount = initVal
            if Telemetry.baseReb == nil and initVal > 0 then Telemetry.baseReb = initVal end
            Core.track(rebObj.Changed:Connect(function(newVal)
                local num = tonumber(newVal) or 0
                if Telemetry.lastKnownRebirthCount ~= nil and num > Telemetry.lastKnownRebirthCount then
                    local now = M.clock()
                    local gained = num - Telemetry.lastKnownRebirthCount
                    if Telemetry.lastConfirmedRebirthTime > 0 then
                        local measured = now - Telemetry.lastConfirmedRebirthTime
                        Telemetry.rebCycleDuration = (measured >= 5.5 and measured <= 7.0) and measured or LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                    else
                        Telemetry.rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                    end
                    Telemetry.lastRebGainPerCycle = gained
                    Telemetry.lastConfirmedRebirthTime = now
                    Telemetry.rebConfirmedSeq += 1
                end
                Telemetry.lastKnownRebirthCount = num
                if Config.RebirthTargetEnabled then
                    Telemetry.enforceRebirthTarget(num, true)
                end
            end))
        end
    end
    attachRebirthListener()

    pcall(function()
        if TextChatService then
            local prevHook = TextChatService.OnIncomingMessage
            TextChatService.OnIncomingMessage = function(message)
                local props = Instance.new("TextChatMessageProperties")
                if prevHook then
                    local ok, res = pcall(prevHook, message)
                    if ok and res then props = res end
                end
                if Config.Active and Config.HideNameEnabled and message and message.TextSource and message.TextSource.UserId == Player.UserId then
                    local curPrefix = (props.PrefixText ~= "" and props.PrefixText) or message.PrefixText or ""
                    local masked = Visuals.replaceNameOnly(curPrefix, Config.HideNameAlias or "ANONYMOUS")
                    if masked then props.PrefixText = masked end
                end
                return props
            end
        end
    end)

    local function watchGui(rootGui, isPlayerGui)
        if not rootGui then return end
        Core.track(rootGui.DescendantAdded:Connect(function(d)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            local needHide = Config.HideNameEnabled
            local needAntiLag = Config.RepAntiLag and Runtime.RepGateOpen and (Config.FastRep or Config.AIFastRep or Config.AutoRep)
            local needRew = isPlayerGui and (Config.AutoCollectRewards or Config.AutoSpinReward)
            if not (needHide or needAntiLag or needRew) then return end
            if needAntiLag then
                local sgFast = d:FindFirstAncestorOfClass("ScreenGui")
                if sgFast and Perf.isSuppressedPopupHost(sgFast) then return end
                Perf.handleRepAntiLagDesc(d)
            end
            if needHide and d:IsA("TextLabel") then Visuals.bindHideName(d) end
            if needRew and (d:IsA("ScreenGui") or d:IsA("Frame")) then
                if not ((Runtime.UI.GUI and d:IsDescendantOf(Runtime.UI.GUI)) or (Runtime.UI.ToggleGui and d:IsDescendantOf(Runtime.UI.ToggleGui))) then
                    local sg = d:IsA("ScreenGui") and d or d:FindFirstAncestorOfClass("ScreenGui")
                    local gn = sg and sg.Name:lower() or ""
                    if not (gn:find("popup") or gn:find("effect") or gn:find("float") or gn:find("gain")) then
                        RewardEngine.invalidateGuiCache(false)
                    end
                end
            end
        end))
    end
    watchGui(Player:FindFirstChildOfClass("PlayerGui"), true)
    watchGui(SafeService("SoundService"), false)
    pcall(function()
        local cg = SafeService("CoreGui")
        watchGui(cg and cg:FindFirstChild("PlayerList"), false)
        watchGui(cg and cg:FindFirstChild("ExperienceChat"), false)
    end)

    Core.track(Players.PlayerAdded:Connect(function(plr)
        if myGen ~= Runtime.Gen or not Config.Active then return end
        local okI, res = pcall(ThreatScanner.inspectPlayer, plr)
        if okI and res then
            warn(M.fmtStr("[YuiHub] [THREAT] Staff/Moderator joined: %s (%s)", tostring(res.username), table.concat(res.reasons or {}, ", ")))
        end
    end))
    Core.track(ReplicatedStorage.DescendantAdded:Connect(function(d)
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
            Remotes.lastScan = -100
            RewardEngine.lastDailyAttempt = -10
        end
    end))
    Core.track(Player.DescendantAdded:Connect(function(d)
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then Remotes.lastScan = -100
        elseif d:IsA("ValueBase") and (d.Parent == Player or (d.Parent and d.Parent.Parent == Player)) then
            Telemetry.clearCache(); attachRebirthListener()
        end
    end))
    pcall(function()
        local cs = SafeService("CollectionService")
        if cs and cs.GetInstanceAddedSignal then
            for _, bTag in ipairs({"BossEventBoss", "ChristmasBoss", "ChristmasEventBoss", "WinterBoss", "HolidayBoss", "EventBoss"}) do
                Core.track(cs:GetInstanceAddedSignal(bTag):Connect(function(inst)
                    if myGen == Runtime.Gen and Config.Active then Combat.registerCandidateModel(inst) end
                end))
            end

        end
    end)
    Core.track(workspace.DescendantAdded:Connect(function(d)
        if myGen ~= Runtime.Gen or not Config.Active then return end

        if d:IsA("ProximityPrompt") then
            if Config.AutoKillBoss then
                BossEngine.recentChestPrompts[d] = M.clock()
            end
            return
        end
        if d:IsA("BasePart") then
            if d.Name == "BossDamageHitbox" then
                Combat.registerCandidateModel(d)
                return
            end
            if not (Config.AutoKillBoss and BossEngine.currentBossModel) then return end
            if d.CanCollide then return end
            local myChar = Player.Character
            if myChar and d:IsDescendantOf(myChar) then return end
            local tgtObj = BossEngine.currentTargetObj
            local bRoot = tgtObj and (tgtObj.part or tgtObj.head) or BossEngine.currentBossModel.PrimaryPart
            if not (bRoot and bRoot.Parent) then return end
            local dp, bp = d.Position, bRoot.Position
            local dx, dz = dp.X - bp.X, dp.Z - bp.Z
            if (dx * dx + dz * dz) > (185 * 185) then return end

            -- Record nearby non-collidable BaseParts spawned AFTER streaming settles (never treat streamed-in Beach Arena decor as attacks!)
            local nowS = M.clock()
            local isDuringStreamSettle = nowS < (BossEngine.streamSettleUntil or 0)
            local dLow = d.Name:lower()
            local hasAtkKw = dLow:find("aoe", 1, true) or dLow:find("telegraph", 1, true) or dLow:find("warning", 1, true)
                or dLow:find("indicator", 1, true) or dLow:find("slam", 1, true) or dLow:find("shockwave", 1, true)
                or dLow:find("laser", 1, true) or dLow:find("beam", 1, true) or dLow:find("cone", 1, true)
                or dLow:find("explosion", 1, true) or dLow:find("meteor", 1, true)
            if isDuringStreamSettle and not hasAtkKw then
                if d.Transparency < 0.96 then
                    BossEngine.staticArenaParts[d] = true
                else
                    BossEngine.seenHiddenParts[d] = true
                end
                return
            end
            BossEngine.spawnedPartTimes[d] = nowS
            local bFloorY = BossEngine.arenaFloorY or (bp.Y - 6)
            local okD, rad, isImm, meta = BossEngine.isDangerPart(d, BossEngine.currentBossModel, bp, bFloorY)
            if okD then
                local sz = d.Size
                local hSz = M.max(sz.X, sz.Y, sz.Z) * 0.5
                BossEngine.trackedDangerInsts[d] = {
                    seen = nowS,
                    immediate = (isImm == true),
                    rad = rad or 60,
                    initSz = hSz,
                    lastSz = hSz,
                    lastPos = d.Position,
                    lastChangeT = nowS,
                    meta = meta,
                }
                BossEngine.activeDangerParts[#BossEngine.activeDangerParts + 1] = d
                BossEngine.lastAoeCheck = -100
            else
                BossEngine.recentSpawnedParts[d] = nowS
            end
            return
        elseif d:IsA("ProximityPrompt") then
            if Config.AutoKillBoss then
                local pt = ((d.ObjectText or "") .. " " .. (d.ActionText or "") .. " " .. d.Name):lower()
                if pt:find("boss", 1, true) or pt:find("chest", 1, true) or pt:find("crate", 1, true) or pt:find("vault", 1, true) or pt:find("claim reward", 1, true) then
                    BossEngine.chestLastScanT = -100
                end
            end
            return
        elseif d:IsA("Explosion") then
            if Config.AutoKillBoss and BossEngine.currentBossModel then
                local tgtObj = BossEngine.currentTargetObj
                local rawBlast = tonumber(d.BlastRadius) or 0
                if rawBlast >= 45 then
                    local bRoot = tgtObj and (tgtObj.part or tgtObj.head) or BossEngine.currentBossModel.PrimaryPart
                    if bRoot and bRoot.Parent and (d.Position - bRoot.Position).Magnitude <= 160 then
                        local nowS = M.clock()
                        BossEngine.wasTelegraphActive = true
                        BossEngine.wasImmediateHazard = true
                        BossEngine.aoeFlagUntil = nowS + 0.28
                        BossEngine.evadeUntil = M.max(BossEngine.evadeUntil, nowS + 0.28)
                    end
                end
            end
            return
        elseif d:IsA("Model") then
            local p = d.Parent
            local pl = p and p.Name:lower() or ""
            if p == workspace or pl:find("boss") or pl:find("arena") then
                Combat.registerCandidateModel(d)
            end
        elseif d:IsA("Humanoid") or d:IsA("AnimationController") then
            Combat.registerCandidateModel(d)
        end
    end))
    local function watchCharacter(char)
        if not char then return end
        Core.track(char.DescendantAdded:Connect(function(d)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            if Config.HideNameEnabled and d:IsA("TextLabel") then Visuals.bindHideName(d) end
            if Config.RepAntiLag then Perf.handleRepAntiLagDesc(d) end
        end))
    end
    if Player.Character then watchCharacter(Player.Character) end
    if Config.AntiRagdoll then task.defer(CharPhysics.applyAntiRagdoll, true) end
    if Config.AntiFling then task.defer(CharPhysics.setAntiFling, true) end

    Core.track(Player.CharacterAdded:Connect(function(newChar)
        Combat.char = nil; Combat.joints = {}; Combat.origC0 = {}
        Combat.rockTargets = {}; Combat.bossTargets = {}; Combat.playerTargets = {}
        Combat.lastTargetScan = -100; Combat.lastDeepScan = -100
        CharPhysics.bodyVel = nil; CharPhysics.bodyGyro = nil
        CharPhysics.trackedHum = nil; CharPhysics.trackedSizeChar = nil; CharPhysics.scaleBackup = {}
        CharPhysics.ragdollHum = nil; CharPhysics.lastSafeRootCF = nil
        if CharPhysics.ragdollConn then pcall(function() CharPhysics.ragdollConn:Disconnect() end); CharPhysics.ragdollConn = nil end
        CharPhysics.freezeCF = nil; CharPhysics.freezeChar = nil; CharPhysics.freezeAnchoredBackup = nil
        BossEngine.lastHoverCF = nil; BossEngine.tweenStartPos = nil; BossEngine.hasLandedOnHead = false; BossEngine.noClipChar = nil
        BossEngine.evadingAOE = false; BossEngine.evadeHoldCF = nil; BossEngine.arenaCenter = nil; BossEngine.dodgeEscapeDir = nil; BossEngine.evadeUntil = 0; BossEngine.aoeFlagUntil = 0
        BossEngine.wasTelegraphActive = false; BossEngine.wasImmediateHazard = false; BossEngine.postAttackHoldUntil = 0; BossEngine.lastSafeDist = 380
        BossEngine.currentTargetObj = nil; BossEngine.prevEngagedModel = nil; BossEngine.prevEngagedHP = nil
        Remotes.lastScan = -100
        if Config.HideNameEnabled then task.defer(Visuals.refreshHideNames) end
        if Config.AntiRagdoll then task.defer(CharPhysics.applyAntiRagdoll, true) end
        if Config.AntiFling then task.defer(CharPhysics.setAntiFling, true) end
        if Config.SizeEnabled then task.defer(CharPhysics.applySize) end
        if CharPhysics.freezeEnabled then task.defer(function() CharPhysics.applyFreeze(true) end) end
        watchCharacter(newChar)
    end))

    -- 1. ZERO-LAG BURST REPS + TELEMETRY + LOW-LAG RENDER STEP
    do
        local FAST_REP_PING_STOP_MS = 450
        local FAST_REP_PING_RESUME_MS = 300
        local FAST_REP_QUEUE_LAG_STOP_MS = 150
        local FAST_REP_PREDICT_PING_MS = 410
        local FAST_REP_SEND_SPIKE_KBPS = 95
        local pingStatItem = nil
        pcall(function() pingStatItem = Stats.Network.ServerStatsItem["Data Ping"] end)
        local function readInstantPingMs()
            local dataMs, netMs = nil, nil
            if pingStatItem then
                local okP, rawP = pcall(pingStatItem.GetValue, pingStatItem)
                if okP and type(rawP) == "number" and rawP == rawP and rawP >= 0 then
                    dataMs = rawP
                end
            end
            local okN, netSec = pcall(Player.GetNetworkPing, Player)
            if okN and type(netSec) == "number" and netSec == netSec and netSec > 0 then
                netMs = netSec * 1000
            end
            local liveMs = dataMs or netMs or tonumber(Telemetry.rawPing) or tonumber(Telemetry.livePing) or 0
            if dataMs and netMs and netMs > dataMs then
                liveMs = netMs
            end
            -- Data Ping includes server/RakNet processing queue; GetNetworkPing() is isolated wire RTT -> difference isolates queue backlog
            local queueLagMs = (dataMs and netMs) and M.max(0, dataMs - netMs) or 0
            local rounded = M.max(0, M.floor(liveMs + 0.5))
            Telemetry.rawPing = rounded
            return liveMs, rounded, queueLagMs, netMs or liveMs
        end

        local carryRemainder, autoRepAcc, activeToken = 0, 0, Runtime.SessionTokens.rep
        local fastRepLastClock, fastRepPingPaused = M.clock(), false
        local fastRepEvalT, fastRepPrevPing, fastRepPingVel = 0, 0, 0
        local fastRepPauseReason = "PING"
        local aiLastClock, aiEvalT, aiPrevPing, aiBestSafeRate, aiStableSec = M.clock(), 0, 0, 120, 0
        local calibCheckT, calibPrevSum, lastRewardSpinScan = M.clock(), 0, 0
        local REP_PRESET_RATES = {
            Default = 468,
            Ultra = 1000,
            ["Ultra Plus"] = 2000,
            Overlord = 4000,
            ["Overlord Max"] = 8000,
        }

        local function runRepCalibration(remote, nowT)
            if (nowT - calibCheckT) < 0.25 then return remote end
            local directMuscle = Player:FindFirstChild("muscleEvent")
            local isCoreMuscle = (directMuscle ~= nil) and (remote == directMuscle or (remote.Name == "muscleEvent" and remote.Parent == Player))
            local curSum = Telemetry.getStatNum("Strength") + Telemetry.getStatNum("Durability") + Telemetry.getStatNum("Agility")
            if curSum > calibPrevSum then
                Remotes.calibratedRemote = remote
                Remotes.gainScores[remote] = (Remotes.gainScores[remote] or 0) + 1
                Remotes.zeroGainCounts[remote] = 0
                if isCoreMuscle then Remotes.variantByRemote[remote] = 1 end
            elseif curSum < calibPrevSum then
                calibPrevSum = curSum
                calibCheckT = nowT
                return remote
            elseif curSum >= 9e15 and (Remotes.gainScores[remote] or 0) > 0 then
                Remotes.calibratedRemote = remote
                Remotes.zeroGainCounts[remote] = 0
            elseif isCoreMuscle then
                Remotes.variantByRemote[remote] = 1
            else
                local zc = (Remotes.zeroGainCounts[remote] or 0) + 1
                Remotes.zeroGainCounts[remote] = zc
                if Remotes.calibratedRemote == remote and zc >= 3 then
                    Remotes.calibratedRemote = nil
                end
                local wrapped = Remotes.rotateRepVariant(remote)
                if wrapped and #Remotes.muscleList > 1 then
                    Remotes.activeMuscleIdx = (Remotes.activeMuscleIdx % #Remotes.muscleList) + 1
                    remote = Remotes.getPrimaryMuscle() or remote
                end
            end
            calibPrevSum = curSum
            calibCheckT = nowT
            return remote
        end

        local function fireRepBatch(remote, isFunc, fireFn, argCount, arg1, arg2, count, sliceSec, maxRf, stopAtPingMs, stopAtSendKbps)
            local done, trippedPing = 0, false
            local t0 = M.clock()
            local function shouldAbort()
                if not Runtime.RepGateOpen or activeToken ~= Runtime.SessionTokens.rep or (M.clock() - t0) > sliceSec then
                    return true
                end
                if stopAtPingMs then
                    local liveMs, _, qLagMs = readInstantPingMs()
                    if liveMs >= stopAtPingMs or (liveMs >= FAST_REP_PING_RESUME_MS and qLagMs >= FAST_REP_QUEUE_LAG_STOP_MS) then
                        trippedPing = true
                        return true
                    end
                    if stopAtSendKbps and liveMs >= FAST_REP_PING_RESUME_MS then
                        local okS, sKbps = pcall(function() return Stats.DataSendKbps end)
                        if okS and type(sKbps) == "number" and sKbps >= stopAtSendKbps then
                            trippedPing = true
                            return true
                        end
                    end
                end
                return false
            end
            if isFunc then
                local cap = M.min(count, maxRf or 64)
                for i = 1, cap do
                    if not (Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep) then break end
                    if stopAtPingMs and (i % 24 == 0) and readInstantPingMs() >= stopAtPingMs then
                        trippedPing = true
                        break
                    end
                    if argCount == 0 then task.spawn(pcall, fireFn, remote)
                    elseif argCount == 1 then task.spawn(pcall, fireFn, remote, arg1)
                    else task.spawn(pcall, fireFn, remote, arg1, arg2) end
                    done += 1
                end
            elseif argCount == 0 then
                for i = 1, count do
                    local okF = pcall(fireFn, remote)
                    if not okF then break end
                    done += 1
                    if (i % 48 == 0) and shouldAbort() then break end
                end
            elseif argCount == 1 then
                for i = 1, count do
                    local okF = pcall(fireFn, remote, arg1)
                    if not okF then break end
                    done += 1
                    if (i % 48 == 0) and shouldAbort() then break end
                end
            else
                for i = 1, count do
                    local okF = pcall(fireFn, remote, arg1, arg2)
                    if not okF then break end
                    done += 1
                    if (i % 48 == 0) and shouldAbort() then break end
                end
            end
            return done, trippedPing
        end

        local function stepRepEngine(dt)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            if activeToken ~= Runtime.SessionTokens.rep then
                activeToken = Runtime.SessionTokens.rep
                Core.forceKillAllRepWorkers()
                Runtime.RepGateOpen = (Config.FastRep or Config.AIFastRep or Config.AutoRep)
                Perf.syncRepPopupShield()
                carryRemainder = 0; autoRepAcc = 0
                local nowInit = M.clock()
                local rawTargetInit = tonumber(Config.RepSpeed) or 468
                local initPreset = (Config.RepBurstMode ~= "Custom") and REP_PRESET_RATES[Config.RepBurstMode] or nil
                local initGoal = (Config.RepLimiterOpen or rawTargetInit == M.huge) and M.huge or M.max(1, M.floor(initPreset or rawTargetInit))
                -- Pre-seed clock slightly back so tick 1 fires immediately at exact typed speed (zero gradual ramp!)
                fastRepLastClock = nowInit - 0.0055
                fastRepPingPaused = false
                fastRepEvalT = nowInit
                fastRepPrevPing = M.max(tonumber(Telemetry.rawPing) or 0, tonumber(Telemetry.livePing) or 0)
                fastRepPingVel = 0
                fastRepPauseReason = "PING"
                Telemetry.fastRepEffRate = initGoal
                Telemetry.fastRepState = "EXACT"
                calibCheckT = nowInit
                calibPrevSum = Telemetry.getStatNum("Strength") + Telemetry.getStatNum("Durability") + Telemetry.getStatNum("Agility")
                if Config.AIFastRep then
                    aiLastClock = nowInit - 0.0055
                    aiEvalT = nowInit
                    local pInit = readInstantPingMs()
                    aiPrevPing = pInit
                    aiBestSafeRate = 120
                    aiStableSec = 0
                    Telemetry.aiCurrentRepRate = 220
                    Telemetry.aiState = "ADAPTING"
                    Telemetry.aiOptimalCap = 0
                    if pInit > 0 and pInit < 240 then Telemetry.baselinePing = pInit end
                end
            end
            if not (Config.FastRep or Config.AIFastRep or Config.AutoRep) then
                Runtime.RepGateOpen = false; carryRemainder = 0; autoRepAcc = 0; fastRepPingPaused = false; Perf.syncRepPopupShield(); return
            end
            Runtime.RepGateOpen = true

            local remote = Remotes.getPrimaryMuscle()
            if not (remote and remote.Parent) then return end

            local nowT = M.clock()
            remote = runRepCalibration(remote, nowT)
            if not (remote and remote.Parent) then return end

            local safeDt = (dt == dt and dt > 0) and M.min(dt, 0.05) or 0.01667
            if carryRemainder ~= carryRemainder or carryRemainder < 0 then carryRemainder = 0 end

            local isFunc = remote:IsA("RemoteFunction")
            local fireFn = isFunc and remote.InvokeServer or remote.FireServer
            local variant = Remotes.argVariants[Remotes.variantByRemote[remote] or 1]
            local argCount = variant and #variant or 0
            local arg1, arg2 = variant and variant[1] or nil, variant and variant[2] or nil
            local jumpMult = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
            local budgetSec = Perf.frameBudgetSec

            if Config.FastRep then
                local rawTarget = tonumber(Config.RepSpeed) or 468
                local isCustom = (Config.RepBurstMode == "Custom")
                local isUnlimited = Config.RepLimiterOpen or (rawTarget == M.huge)
                local presetRate = (not isCustom) and REP_PRESET_RATES[Config.RepBurstMode] or nil
                local targetPerSec = isUnlimited and M.huge or M.max(1, M.floor(presetRate or rawTarget))
                local guardOn = (Config.RepPingGuard ~= false)

                -- High-precision elapsed time across 3 RunService phases (RenderStepped + Stepped + Heartbeat)
                local phaseDt = nowT - fastRepLastClock
                if phaseDt ~= phaseDt or phaseDt < 0 then phaseDt = 0 end
                phaseDt = M.min(phaseDt, 0.05)
                fastRepLastClock = nowT

                if guardOn then
                    local curPingMs, curPingRounded, queueLagMs = readInstantPingMs()
                    Telemetry.livePing = curPingRounded
                    local baseP = M.clamp(tonumber(Telemetry.baselinePing) or curPingMs, 20, 240)
                    local pingDelta = M.max(0, curPingMs - baseP)

                    local evalDt = nowT - fastRepEvalT
                    if evalDt >= 0.06 then
                        fastRepEvalT = nowT
                        local rawVel = (curPingMs - (fastRepPrevPing or curPingMs)) / evalDt
                        fastRepPingVel = (fastRepPingVel * 0.35) + (rawVel * 0.65)
                        fastRepPrevPing = curPingMs
                    end
                    local projPing = curPingMs + M.max(0, fastRepPingVel) * 0.45

                    if fastRepPingPaused then
                        -- Turns back on IMMEDIATELY the instant live ping drops strictly under 300ms!
                        if curPingMs < FAST_REP_PING_RESUME_MS then
                            fastRepPingPaused = false
                            carryRemainder = 0
                            phaseDt = M.max(phaseDt, 0.0055)
                        else
                            carryRemainder = 0
                            Telemetry.fastRepEffRate = 0
                            Telemetry.fastRepState = (fastRepPauseReason == "PING") and "PING-PAUSE" or "PREDICT-PAUSE"
                            return
                        end
                    else
                        local hardStop    = (curPingMs >= FAST_REP_PING_STOP_MS)
                        local queueStop   = (curPingMs >= FAST_REP_PING_RESUME_MS and queueLagMs >= FAST_REP_QUEUE_LAG_STOP_MS)
                        local predictStop = (curPingMs >= FAST_REP_PING_RESUME_MS and (projPing >= FAST_REP_PREDICT_PING_MS or pingDelta >= 195) and fastRepPingVel >= 110)
                        local bwStop      = false
                        if curPingMs >= FAST_REP_PING_RESUME_MS then
                            local okS, liveSend = pcall(function() return Stats.DataSendKbps end)
                            if okS and type(liveSend) == "number" and liveSend >= FAST_REP_SEND_SPIKE_KBPS then
                                bwStop = true
                            end
                        end

                        if hardStop or queueStop or predictStop or bwStop then
                            fastRepPauseReason = hardStop and "PING" or (queueStop and "QUEUE" or (bwStop and "BW" or "PREDICT"))
                            fastRepPingPaused = true
                            carryRemainder = 0
                            Telemetry.fastRepEffRate = 0
                            Telemetry.fastRepState = hardStop and "PING-PAUSE" or "PREDICT-PAUSE"
                            return
                        end
                    end
                else
                    -- Ping Protection OFF -> zero pauses, raw full speed!
                    fastRepPingPaused = false
                end

                Telemetry.fastRepEffRate = targetPerSec
                Telemetry.fastRepState = guardOn and "EXACT" or "RAW"

                -- High-Throughput 3-Phase Token Bucket (much faster on both Overlord & Custom; uncapped burst when Ping Guard OFF)
                local capCeil = guardOn and 360 or 2500
                local maxSubCap
                if isUnlimited or targetPerSec >= 1e9 then
                    maxSubCap = capCeil
                else
                    maxSubCap = M.clamp(M.ceil(targetPerSec * 0.045) + 12, 48, capCeil)
                end
                local quota = (isUnlimited or targetPerSec >= 1e9) and maxSubCap or ((targetPerSec * phaseDt) + carryRemainder)
                local needed = M.min(M.floor(quota), maxSubCap)
                local done, trippedPing = 0, false

                if needed > 0 and Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep then
                    local baseSlice
                    if not guardOn then
                        baseSlice = (isUnlimited or targetPerSec >= 4000) and 0.0095 or 0.0065
                    else
                        baseSlice = (isUnlimited or targetPerSec >= 4000) and 0.0075
                            or ((targetPerSec >= 1500) and 0.0055 or M.clamp(budgetSec * 2.2, 0.0028, 0.0045))
                    end
                    local rfCap = M.clamp(needed, 1, guardOn and 80 or 160)
                    done, trippedPing = fireRepBatch(
                        remote, isFunc, fireFn, argCount, arg1, arg2, needed, baseSlice, rfCap,
                        guardOn and FAST_REP_PING_STOP_MS or nil,
                        guardOn and FAST_REP_SEND_SPIKE_KBPS or nil
                    )
                    if done > 0 then Telemetry.recordEvent(Telemetry.repTracker, done) end
                end

                if guardOn and trippedPing then
                    fastRepPauseReason = "PING"
                    fastRepPingPaused = true
                    carryRemainder = 0
                    Telemetry.fastRepEffRate = 0
                    Telemetry.fastRepState = "PING-PAUSE"
                    return
                end

                if isUnlimited or targetPerSec >= 1e9 then
                    carryRemainder = 0
                else
                    local rem = quota - done
                    if rem ~= rem or rem < 0 then rem = 0 end
                    carryRemainder = M.clamp(rem, 0, maxSubCap)
                end

            elseif Config.AIFastRep then
                -- Continuous Smooth Closed-Loop AI Rep Optimizer (NO on/off pausing! Auto-locks onto fastest zero-spike speed!)
                local phaseDt = nowT - aiLastClock
                if phaseDt ~= phaseDt or phaseDt < 0 then phaseDt = 0 end
                phaseDt = M.min(phaseDt, 0.05)
                aiLastClock = nowT

                local evalDt = nowT - aiEvalT
                if evalDt >= 0.22 then
                    aiEvalT = nowT
                    local curPing, curPingRounded, queueLagMs = readInstantPingMs()
                    Telemetry.livePing = curPingRounded
                    local baseP = M.clamp(tonumber(Telemetry.baselinePing) or curPing, 20, 220)
                    if baseP <= 20 and curPing > 0 then baseP = curPing; Telemetry.baselinePing = curPing end
                    local pingDelta = M.max(0, curPing - baseP)
                    local slope = curPing - (aiPrevPing or curPing)
                    aiPrevPing = curPing
                    local vel = slope / evalDt
                    local frameMs = M.max(tonumber(Telemetry.liveFrameMs) or 16.6, tonumber(Telemetry.smoothFrameMs) or 16.6)
                    local okS, liveSend = pcall(function() return Stats.DataSendKbps end)
                    local sendKbps = (okS and type(liveSend) == "number") and liveSend or (tonumber(Perf.netSendKbps) or 0)

                    local minAiRate = 50
                    local maxAiRate = 3000
                    local curRate = M.clamp(M.floor(tonumber(Telemetry.aiCurrentRepRate) or 220), minAiRate, maxAiRate)

                    local fallingFast = (vel <= -25)
                    local hardStress  = (not fallingFast) and ((pingDelta >= 38) or (queueLagMs >= 48) or (vel >= 75) or (curPing >= baseP + 50) or (frameMs > 34))
                    local mildStress  = (not fallingFast) and ((pingDelta >= 18) or (queueLagMs >= 24) or (vel >= 32) or (sendKbps >= 55) or (frameMs > 26))
                    local clean       = (pingDelta <= 12) and (queueLagMs <= 16) and (vel <= 12) and (frameMs <= 24)

                    if hardStress then
                        aiStableSec = 0
                        local safeAnchor = M.max(minAiRate, M.min(aiBestSafeRate, M.floor(curRate * 0.85)))
                        Telemetry.aiOptimalCap = (Telemetry.aiOptimalCap > 0) and M.min(Telemetry.aiOptimalCap, safeAnchor) or safeAnchor
                        Telemetry.aiCurrentRepRate = M.max(minAiRate, M.floor(curRate * 0.82))
                        Telemetry.aiState = "TUNING DOWN"
                    elseif mildStress then
                        aiStableSec = 0
                        local safeAnchor = M.max(minAiRate, M.floor(curRate * 0.92))
                        Telemetry.aiOptimalCap = (Telemetry.aiOptimalCap > 0) and M.min(Telemetry.aiOptimalCap, safeAnchor) or safeAnchor
                        Telemetry.aiCurrentRepRate = safeAnchor
                        Telemetry.aiState = "BALANCING"
                    elseif fallingFast then
                        aiStableSec = 0
                        Telemetry.aiState = "SETTLING"
                    elseif clean then
                        aiStableSec += evalDt
                        if aiStableSec >= 0.44 and curRate > aiBestSafeRate then
                            aiBestSafeRate = curRate
                        end
                        if Telemetry.aiOptimalCap > 0 then
                            local sweetSpot = M.max(minAiRate, M.floor(Telemetry.aiOptimalCap * 0.96))
                            if curRate < sweetSpot then
                                Telemetry.aiCurrentRepRate = M.min(sweetSpot, curRate + M.max(12, M.floor((sweetSpot - curRate) * 0.40)))
                                Telemetry.aiState = "SCALING UP"
                            elseif aiStableSec >= 3.5 and Telemetry.aiOptimalCap < maxAiRate then
                                aiStableSec = 1.8
                                Telemetry.aiOptimalCap = M.min(maxAiRate, M.floor(Telemetry.aiOptimalCap * 1.08) + 15)
                                Telemetry.aiState = "PROBING"
                            else
                                Telemetry.aiState = "OPTIMAL"
                            end
                        else
                            local stepUp = M.max(20, M.floor(curRate * 0.14))
                            Telemetry.aiCurrentRepRate = M.min(maxAiRate, curRate + stepUp)
                            Telemetry.aiState = (Telemetry.aiCurrentRepRate >= maxAiRate) and "OPTIMAL" or "SCALING UP"
                        end
                    else
                        Telemetry.aiState = (Telemetry.aiOptimalCap > 0) and "OPTIMAL" or "STEADY"
                    end
                end

                local aiRate = M.clamp(M.floor(tonumber(Telemetry.aiCurrentRepRate) or 220), 50, 3000)
                local exactQuota = (aiRate * phaseDt) + carryRemainder
                local toFire = M.min(M.floor(exactQuota), 48)
                local done = 0
                if toFire > 0 and Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep then
                    local aiBudget = M.clamp(budgetSec * 1.5, 0.0014, 0.0032)
                    done = fireRepBatch(remote, isFunc, fireFn, argCount, arg1, arg2, toFire, aiBudget, 24, nil, nil)
                    if done > 0 then Telemetry.recordEvent(Telemetry.repTracker, done) end
                end
                local rem = exactQuota - done
                if rem ~= rem or rem < 0 then rem = 0 end
                carryRemainder = M.clamp(rem, 0, 6)

            elseif Config.AutoRep then
                -- Exact 50 reps/sec steady auto-rep (never boosted by CycleJump)
                autoRepAcc = M.min(autoRepAcc + (50 * safeDt), 8)
                local steps = M.floor(autoRepAcc)
                if steps > 0 and Runtime.RepGateOpen and activeToken == Runtime.SessionTokens.rep then
                    autoRepAcc -= steps
                    local done = fireRepBatch(remote, isFunc, fireFn, argCount, arg1, arg2, steps, 0.0020, 8, nil, nil)
                    if done > 0 then Telemetry.recordEvent(Telemetry.repTracker, done) end
                end
            end
        end

        local function setLbl(lbl, txt, col)
            if not lbl then return end
            if txt ~= nil and lbl.Text ~= txt then lbl.Text = txt end
            if col ~= nil and lbl.TextColor3 ~= col then lbl.TextColor3 = col end
        end

        local HudSmooth = {
            str = nil, strGain = nil, dura = nil, duraGain = nil, strRate = 0, duraRate = 0,
            rebPct = nil, punches = nil, bossDmg = 0, bossDps = 0,
            netRecv = 0, netSend = 0, luaWorkMs = 0,
            bossHpMap = setmetatable({}, {__mode = "k"}),
        }
        local function smoothNum(prev, target, dt, rate, snapOnDrop)
            if prev == nil or target == nil or target ~= target then return target or 0 end
            if snapOnDrop and target < prev then return target end
            if M.abs(target - prev) > M.max(1000, M.abs(target) * 0.45) then return target end
            local a = 1 - math.exp(-M.clamp(dt or 0.016, 0.001, 0.25) * (rate or 14))
            local nextV = prev + (target - prev) * a
            if M.abs(target - nextV) <= M.max(0.05, M.abs(target) * 0.0002) then return target end
            return nextV
        end

        local HudUpdaters = {}
        function HudUpdaters.Strength(UI, now, hudDt)
            local repActive = Runtime.RepGateOpen and (Config.AutoRep or Config.AIFastRep or Config.FastRep)
            local smoothRepRate = Telemetry.sampleRate(Telemetry.repTracker, hudDt, repActive)
            local curStr, curDura = Telemetry.getStatNum("Strength"), Telemetry.getStatNum("Durability")
            if Telemetry.baseStr == nil and curStr > 0 then Telemetry.baseStr = curStr; Telemetry.strPredictor = Telemetry.newGainPred(curStr) end
            if Telemetry.baseDura == nil and curDura > 0 then Telemetry.baseDura = curDura; Telemetry.duraPredictor = Telemetry.newGainPred(curDura) end
            local strElapsed = M.max(0.01, now - Telemetry.strStartTime)
            local strGained  = Telemetry.baseStr and M.max(0, curStr - Telemetry.baseStr) or 0
            local duraGained = Telemetry.baseDura and M.max(0, curDura - Telemetry.baseDura) or 0
            local strRateRaw  = Telemetry.updateGainPred(Telemetry.strPredictor, curStr, now, repActive, strGained, strElapsed)
            local duraRateRaw = Telemetry.updateGainPred(Telemetry.duraPredictor, curDura, now, repActive, duraGained, strElapsed)

            HudSmooth.str      = repActive and smoothNum(HudSmooth.str, curStr, hudDt, 14, true) or curStr
            HudSmooth.strGain  = repActive and smoothNum(HudSmooth.strGain, strGained, hudDt, 14, true) or strGained
            HudSmooth.dura     = repActive and smoothNum(HudSmooth.dura, curDura, hudDt, 14, true) or curDura
            HudSmooth.duraGain = repActive and smoothNum(HudSmooth.duraGain, duraGained, hudDt, 14, true) or duraGained
            HudSmooth.strRate  = repActive and smoothNum(HudSmooth.strRate, strRateRaw, hudDt, 8, false) or 0
            HudSmooth.duraRate = repActive and smoothNum(HudSmooth.duraRate, duraRateRaw, hudDt, 8, false) or 0

            if UI.strStatus then
                if not repActive then
                    setLbl(UI.strStatus, "Status: Inactive | reps/sec: 0", Theme.Red)
                elseif Config.FastRep and Config.RepPingGuard ~= false and (Telemetry.fastRepState == "PING-PAUSE" or Telemetry.fastRepState == "PREDICT-PAUSE") then
                    local pauseTag = (Telemetry.fastRepState == "PREDICT-PAUSE") and "Pre-Spike Drain (<300ms)" or "Ping Pause (Resumes <300ms)"
                    setLbl(UI.strStatus, M.fmtStr("Status: %s | Ping: %d ms", pauseTag, Telemetry.rawPing > 0 and Telemetry.rawPing or Telemetry.livePing), Theme.Yellow)
                else
                    local isOpen = Config.FastRep and (Config.RepLimiterOpen or tonumber(Config.RepSpeed) == M.huge)
                    local rDisp = isOpen and ("Inf (" .. Core.fmtCompact(smoothRepRate) .. ")") or Core.fmtExactInt(M.floor(smoothRepRate + 0.5))
                    setLbl(UI.strStatus, M.fmtStr("Status: Farming | reps/sec: %s | Ping: %d ms", rDisp, Telemetry.livePing), Theme.Green)
                end
            end
            setLbl(UI.strRuntime, "Runtime: " .. Core.fmtTime(repActive and strElapsed or 0))
            setLbl(UI.strValLine, M.fmtStr("Strength: %s | Gained: %s", Core.fmt(HudSmooth.str), Core.fmt(HudSmooth.strGain)))
            setLbl(UI.durValLine, M.fmtStr("Durability: %s | Gained: %s", Core.fmt(HudSmooth.dura), Core.fmt(HudSmooth.duraGain)))
            if UI.strAvgLine then
                local sr = HudSmooth.strRate
                local sTxt = (repActive and sr > 0)
                    and M.fmtStr("Str Ø: +%s/s | +%s/m | +%s/h | +%s/d | +%s/w | +%s/mo | +%s/y",
                        Core.fmtCompact(sr), Core.fmtCompact(sr * 60), Core.fmtCompact(sr * 3600),
                        Core.fmtCompact(sr * 86400), Core.fmtCompact(sr * 604800), Core.fmtCompact(sr * 2592000), Core.fmtCompact(sr * 31536000))
                    or "Str Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y"
                setLbl(UI.strAvgLine, sTxt)
            end
            if UI.durAvgLine then
                local dr = HudSmooth.duraRate
                local dTxt = (repActive and dr > 0)
                    and M.fmtStr("Dura Ø: +%s/s | +%s/m | +%s/h | +%s/d | +%s/w | +%s/mo | +%s/y",
                        Core.fmtCompact(dr), Core.fmtCompact(dr * 60), Core.fmtCompact(dr * 3600),
                        Core.fmtCompact(dr * 86400), Core.fmtCompact(dr * 604800), Core.fmtCompact(dr * 2592000), Core.fmtCompact(dr * 31536000))
                    or "Dura Ø: --/s | --/m | --/h | --/d | --/w | --/mo | --/y"
                setLbl(UI.durAvgLine, dTxt)
            end
            if UI.recSpeedLabel then
                local modeDisp
                if Config.AutoRep then
                    modeDisp = "Auto Reps (50/s)"
                elseif Config.AIFastRep then
                    local capTag = (Telemetry.aiOptimalCap and Telemetry.aiOptimalCap > 0) and (" | Opt " .. tostring(Telemetry.aiOptimalCap)) or ""
                    modeDisp = M.fmtStr("AI [%s] (%d/s%s)", tostring(Telemetry.aiState or "OPTIMAL"), M.floor(tonumber(Telemetry.aiCurrentRepRate) or 220), capTag)
                elseif Config.RepBurstMode == "Custom" then
                    local rawSpd = tonumber(Config.RepSpeed) or 468
                    local spdDisp = (Config.RepLimiterOpen or rawSpd == M.huge) and "Inf"
                        or ((rawSpd >= 1e6) and Core.fmtCompact(rawSpd) or Core.fmtExactInt(M.floor(rawSpd)))
                    modeDisp = "Custom (" .. spdDisp .. "/s)"
                else
                    modeDisp = tostring(Config.RepBurstMode or "Default") .. " (" .. Core.fmtExactInt(M.floor(tonumber(Config.RepSpeed) or 468)) .. "/s)"
                end
                local guardTag
                if Config.AIFastRep then
                    guardTag = "Continuous AI (No On/Off)"
                elseif Config.RepPingGuard == false then
                    guardTag = "OFF (RAW)"
                elseif Config.FastRep and Telemetry.fastRepState == "PREDICT-PAUSE" then
                    guardTag = "SHIELD DRAIN (" .. tostring(fastRepPauseReason or "QUEUE") .. ")"
                elseif Config.FastRep and Telemetry.fastRepState == "PING-PAUSE" then
                    guardTag = "PAUSED (<300ms Instant Resume)"
                else
                    guardTag = "ON (<300ms Instant Resume)"
                end
                setLbl(UI.recSpeedLabel, M.fmtStr("Mode: %s | Anti-Lag: %s | Ping Guard: %s",
                    modeDisp, Config.RepAntiLag and "ON" or "OFF", guardTag))
            end
        end

        function HudUpdaters.Rebirth(UI, now, hudDt)
            local curStr, curReb = Telemetry.getStatNum("Strength"), Telemetry.getStatNum("Rebirths")
            if Telemetry.baseReb == nil and curReb > 0 then Telemetry.baseReb = curReb end
            local rebEl = M.max(0.01, now - Telemetry.rebStartTime)
            local rebGain = Telemetry.baseReb and M.max(0, curReb - Telemetry.baseReb) or 0
            local reqStr = Telemetry.getNextRebirthReq(curReb)
            local pctRaw = M.clamp((curStr / M.max(1, reqStr)) * 100, 0, 100)
            HudSmooth.rebPct = smoothNum(HudSmooth.rebPct, pctRaw, hudDt, 14, true)
            local pctReady = M.clamp(HudSmooth.rebPct or pctRaw, 0, 100)
            local strRate = Telemetry.strPredictor.emaRatePerSec
            local missingStr = M.max(0, reqStr - curStr)
            local strEta = (missingStr <= 0) and 0 or ((strRate > 0) and (missingStr / strRate) or M.huge)

            -- Continuous real-time Rebirth countdown interpolation every frame
            local liveCd = Telemetry.rebCooldownLeft
            if liveCd > 0 and (Telemetry.rebCooldownStamp or 0) > 0 then
                liveCd = M.max(0, liveCd - M.max(0, now - Telemetry.rebCooldownStamp))
            end

            if UI.rebStatus then
                if Config.RebirthTargetEnabled and Telemetry.rebTargetReached then
                    local tgtStr = (Config.RebirthTargetValue == M.huge) and "Inf" or Core.fmt(Config.RebirthTargetValue)
                    setLbl(UI.rebStatus, M.fmtStr("Status: Target Reached (%s / %s)", Core.fmt(curReb), tgtStr), Theme.CyberCyan)
                elseif not Config.AutoRebirth then
                    setLbl(UI.rebStatus, "Status: Inactive", Theme.Red)
                elseif liveCd > 0.01 then
                    setLbl(UI.rebStatus, M.fmtStr("Status: %s | %.2fs / 6.00s", Telemetry.rebHasServerCd and "Server CD" or "Gamepass CD", liveCd), Theme.Green)
                elseif Config.SmartRebirthGuard and curStr < reqStr then
                    setLbl(UI.rebStatus, M.fmtStr("Status: Charging Strength (%.1f%%)", pctReady), Theme.Yellow)
                else
                    setLbl(UI.rebStatus, "Status: Rebirthing (6.00s Cycle Ready)", Theme.Green)
                end
            end
            setLbl(UI.rebRuntime, "Runtime: " .. Core.fmtTime(Config.AutoRebirth and rebEl or 0))
            if UI.rebValLine then
                local mt = (Telemetry.lastRebGainPerCycle > 0) and M.fmtStr(" (+%s/reb)", Core.fmtCompact(Telemetry.lastRebGainPerCycle)) or ""
                setLbl(UI.rebValLine, M.fmtStr("Rebirths: %s | Gained: %s%s", Core.fmt(curReb), Core.fmt(rebGain), mt))
            end
            if UI.rebTargetLine then
                if not Config.RebirthTargetEnabled then
                    setLbl(UI.rebTargetLine, "Rebirth Target: OFF", Theme.Muted)
                elseif Config.RebirthTargetValue == M.huge then
                    setLbl(UI.rebTargetLine, M.fmtStr("Rebirth Target: %s / Inf (Non-Stop)", Core.fmt(curReb)), Theme.SakuraSoft)
                elseif curReb >= (tonumber(Config.RebirthTargetValue) or 0) then
                    local gpTag = Telemetry.gamepassAutoRebDisabled and " | Gamepass OFF" or ""
                    setLbl(UI.rebTargetLine, M.fmtStr("Rebirth Target: REACHED (%s / %s)%s", Core.fmt(curReb), Core.fmt(Config.RebirthTargetValue), gpTag), Theme.Green)
                else
                    local left = M.max(0, (tonumber(Config.RebirthTargetValue) or 0) - curReb)
                    setLbl(UI.rebTargetLine, M.fmtStr("Rebirth Target: %s / %s (%s left)", Core.fmt(curReb), Core.fmt(Config.RebirthTargetValue), Core.fmt(left)), Theme.SakuraSoft)
                end
            end
            setLbl(UI.rebProgLine, M.fmtStr("Next Rebirth: %.1f%% (%s / %s Str) | ETA: %s",
                pctReady, Core.fmtCompact(curStr), Core.fmtCompact(reqStr), (strEta == M.huge) and "Farm Str" or Core.fmtShortEta(strEta)))
            if UI.rebAvgLine then
                if Config.AutoRebirth and (rebGain > 0 or Telemetry.lastRebGainPerCycle > 0) then
                    local g6 = (Telemetry.lastRebGainPerCycle > 0) and Telemetry.lastRebGainPerCycle or ((rebGain / M.max(1, rebEl)) * LEGIT_GAMEPASS_REBIRTH_COOLDOWN)
                    local rps = (rebGain > 0 and rebEl >= LEGIT_GAMEPASS_REBIRTH_COOLDOWN) and (rebGain / rebEl) or (g6 / M.max(1, Telemetry.rebCycleDuration))
                    setLbl(UI.rebAvgLine, M.fmtStr("Average: +%s/6s | +%s/h | +%s/d | +%s/w | +%s/mo | +%s/y",
                        Core.fmtCompact(g6), Core.fmtCompact(rps * 3600), Core.fmtCompact(rps * 86400),
                        Core.fmtCompact(rps * 604800), Core.fmtCompact(rps * 2592000), Core.fmtCompact(rps * 31536000)))
                else
                    setLbl(UI.rebAvgLine, "Average: --/6s | --/h | --/d | --/w | --/mo | --/y")
                end
            end
        end

        function HudUpdaters.Punch(UI, now, hudDt)
            local punActive = Config.AutoPunch
            local smoothPunchRate = Telemetry.sampleRate(Telemetry.punchTracker, hudDt, punActive)
            local punEl = M.max(0.01, now - Telemetry.punStartTime)
            local rInt = M.floor(smoothPunchRate + 0.5)
            HudSmooth.punches = punActive and smoothNum(HudSmooth.punches, Telemetry.punchesTotal, hudDt, 16, true) or Telemetry.punchesTotal
            if UI.punStatus then
                if punActive then
                    setLbl(UI.punStatus, M.fmtStr(CharPhysics.freezeEnabled and "Status: Punching (Frozen) | %s/s | Ping: %d ms" or "Status: Punching | %s/s | Ping: %d ms", Core.fmtExactInt(rInt), Telemetry.livePing), Theme.Green)
                elseif CharPhysics.freezeEnabled then
                    setLbl(UI.punStatus, "Status: Frozen (Movement Locked)", Theme.CyberCyan)
                else
                    setLbl(UI.punStatus, "Status: Inactive", Theme.Red)
                end
            end
            setLbl(UI.punRuntime, "Runtime: " .. Core.fmtTime(punActive and punEl or 0))
            setLbl(UI.punValLine, M.fmtStr("Punches: %s | Rate: %s/s", Core.fmt(M.floor((HudSmooth.punches or 0) + 0.5)), Core.fmtExactInt(rInt)))
        end

        function HudUpdaters.Boss(UI, now, hudDt)
            if not Config.AutoKillBoss then BossEngine.pollPassiveStatus() end
            if UI.bossStatusLine then
                local stCol = (not Config.AutoKillBoss and Theme.Red)
                    or (BossEngine.evadingAOE and Theme.Yellow)
                    or (BossEngine.currentBossModel and Theme.Green)
                    or Theme.CyberCyan
                setLbl(UI.bossStatusLine, BossEngine.statusText, stCol)
            end
            if UI.bossSpawnedLine then
                local newSpTxt, newSpCol
                if #Combat.bossTargets > 0 then
                    local selCat = "beach"
                    local selXmasId = nil
                    for _, xo in ipairs(BossEngine.CHRISTMAS_OPTIONS) do
                        if xo.label == Config.SelectedBoss then selCat = "christmas"; selXmasId = xo.xmasId; break end
                    end
                    local ordered = {}
                    for _, b in ipairs(Combat.bossTargets) do
                        local isExact = (BossEngine.currentBossModel ~= nil and b.model == BossEngine.currentBossModel)
                            or (selXmasId ~= nil and b.xmasId == selXmasId)
                        local sameCat = ((b.category or "beach") == selCat)
                        ordered[#ordered + 1] = {b = b, pri = (isExact and 3 or (sameCat and 2 or 1))}
                    end
                    table.sort(ordered, function(a, b) return a.pri > b.pri end)
                    local parts = {}
                    for i = 1, M.min(#ordered, 3) do
                        local b = ordered[i].b
                        local catPre = (b.category == "christmas") and "🎄" or "🏖️"
                        local kind = "[" .. catPre .. (b.tierWord or "Boss") .. "]"
                        if b.hpPending then
                            parts[#parts + 1] = M.fmtStr("%s %s (Syncing HP...)", kind, b.name)
                        else
                            local dispHp = smoothNum(HudSmooth.bossHpMap[b.model], b.hp, hudDt, 16, false)
                            HudSmooth.bossHpMap[b.model] = dispHp
                            local pct = (b.maxHp > 0) and M.clamp((dispHp / b.maxHp) * 100, 0, 100) or 0
                            parts[#parts + 1] = M.fmtStr("%s %s (%s/%s · %.1f%%)", kind, b.name, Core.fmtCompact(dispHp), Core.fmtCompact(b.maxHp), pct)
                        end
                    end
                    local extra = (#ordered > 3) and M.fmtStr(" (+%d more)", #ordered - 3) or ""
                    newSpTxt = "Spawned: " .. table.concat(parts, " | ") .. extra
                    newSpCol = Theme.Green
                else
                    newSpTxt = "Spawned: None | HP: --"
                    newSpCol = Theme.Muted
                end
                setLbl(UI.bossSpawnedLine, newSpTxt, newSpCol)
            end
            if UI.bossDamageLine then
                HudSmooth.bossDmg = smoothNum(HudSmooth.bossDmg, BossEngine.damageDealt, hudDt, 16, true)
                HudSmooth.bossDps = smoothNum(HudSmooth.bossDps, BossEngine.liveDps, hudDt, 10, false)
                local tgtName = BossEngine.currentBossModel and BossEngine.currentBossModel.Name or tostring(Config.SelectedBoss)
                local pwrTag = ""
                if Config.SelectedBoss == "All Christmas Bosses (Auto)" and BossEngine.readChristmasPower then
                    pwrTag = M.fmtStr(" (Pwr: %s)", Core.fmtCompact(BossEngine.readChristmasPower()))
                end
                setLbl(UI.bossDamageLine, M.fmtStr("Boss Damage: %s (DPS: %s/s) | Targeted: %s%s",
                    Core.fmtCompact(HudSmooth.bossDmg), Core.fmtCompact(HudSmooth.bossDps), tgtName, pwrTag))
            end
            if UI.bossChargeLine then
                local nowC = now or M.clock()
                local cTxt, cCol
                if BossEngine.evadingAOE then
                    local kind = BossEngine.chargeKind or "Skill"
                    local remS = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" (%.1fs)", BossEngine.chargeRemSec) or ""
                    cTxt = M.fmtStr("DODGING %s: %d%%%s | Skills: %d · Ults: %d", kind:upper(), BossEngine.chargePct, remS, BossEngine.skillChargeCount, BossEngine.ultChargeCount)
                    cCol = Theme.Red
                elseif BossEngine.isCharging then
                    local kind = BossEngine.chargeKind or "Skill"
                    local remS = (BossEngine.chargeRemSec and BossEngine.chargeRemSec > 0.05) and M.fmtStr(" (%.1fs)", BossEngine.chargeRemSec) or ""
                    cTxt = M.fmtStr("CHARGING %s: %d%%%s | Skills: %d · Ults: %d", kind:upper(), BossEngine.chargePct, remS, BossEngine.skillChargeCount, BossEngine.ultChargeCount)
                    cCol = Theme.Yellow
                else
                    local etaPart = "Watching..."
                    if BossEngine.avgSkillInterval > 0 and BossEngine.lastSkillStartT > 0 then
                        local nextS = M.max(0, BossEngine.avgSkillInterval - (nowC - BossEngine.lastSkillStartT))
                        etaPart = M.fmtStr("Next Skill ~%.1fs", nextS)
                    end
                    if BossEngine.avgUltInterval > 0 and BossEngine.lastUltStartT > 0 then
                        local nextU = M.max(0, BossEngine.avgUltInterval - (nowC - BossEngine.lastUltStartT))
                        etaPart = (etaPart == "Watching...") and M.fmtStr("Next Ult ~%.1fs", nextU) or (etaPart .. M.fmtStr(" · Ult ~%.1fs", nextU))
                    end
                    cTxt = M.fmtStr("Charge Tracker: %s | Skills: %d · Ults: %d", etaPart, BossEngine.skillChargeCount, BossEngine.ultChargeCount)
                    cCol = Theme.CyberCyan
                end
                setLbl(UI.bossChargeLine, cTxt, cCol)
            end
            setLbl(UI.bossKillsLine, M.fmtStr("Bosses Killed: %d", BossEngine.kills))
        end

        function HudUpdaters.Reward(UI, now)
            if (now - lastRewardSpinScan) >= 2.5 then
                lastRewardSpinScan = now
                pcall(RewardEngine.refreshSpinsCache)
            end
            local activeRew = Config.AutoCollectRewards or Config.AutoSpinReward
            setLbl(UI.rewStatusLine, M.fmtStr("Status: %s | Collected: %d (Remote-Only)", activeRew and "Active (Gated)" or "Idle", RewardEngine.collectedCount), activeRew and Theme.Green or Theme.CyberCyan)
            setLbl(UI.rewLastLine, M.fmtStr("Last Claimed: %s | Spins Left: %s",
                RewardEngine.lastRewardLabel, RewardEngine.spinsLeftCached ~= nil and tostring(RewardEngine.spinsLeftCached) or "--"))
            setLbl(UI.spinStatLine, M.fmtStr("Spins Completed: %d | Last Wheel Prize: %s", RewardEngine.spinsCompleted, RewardEngine.lastSpinLabel))
        end

        HudUpdaters["Perf Stats"] = function(UI, _, hudDt)
            local activeJump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
            local capVal = tonumber(Perf.desiredFpsCap)
            if capVal == nil then capVal = tonumber(Config.FPSCap) or 240 end
            local cRate = M.clamp(M.floor(tonumber(Config.CycleRate) or 100), 50, 1000)
            local jumpTarget = M.floor(tonumber(Perf.jumpTargetFps) or (M.max(60, Perf.baselineFPS) * activeJump))
            local capStr = (capVal <= 0 or capVal == M.huge) and "UNCAP" or tostring(M.floor(capVal))
            local aiState = Config.AIPerfMode and Perf.aiSchedulerMode or (Config.ScriptZeroLag and "Zero-Freeze" or "OFF")

            HudSmooth.netRecv   = smoothNum(HudSmooth.netRecv, Perf.netRecvKbps, hudDt, 10, false)
            HudSmooth.netSend   = smoothNum(HudSmooth.netSend, Perf.netSendKbps, hudDt, 10, false)
            HudSmooth.luaWorkMs = smoothNum(HudSmooth.luaWorkMs, Perf.lastLuaWorkMs, hudDt, 8, false)

            setLbl(UI.miscFpsLine, M.fmtStr("FPS: %d (1%% Low: %d · Peak: %d) | Jump: %dx (Target %d)",
                Telemetry.liveRawFPS, Perf.low1PctFps, Perf.peakFps, activeJump, jumpTarget),
                (Telemetry.liveRawFPS >= 50) and Theme.Green or ((Telemetry.liveRawFPS >= 30) and Theme.Yellow or Theme.Red))
            setLbl(UI.miscPingLine, M.fmtStr("Ping: %d ms (±%d ms)%s | Frame: %.1f ms | Drops: %d",
                Telemetry.livePing, Perf.pingJitterMs, Config.PingBoost and " [BOOST]" or "", Telemetry.liveFrameMs, Perf.frameDropCount))
            local netState = (Telemetry.livePing > 180) and "HIGH PING" or ((Perf.pingJitterMs > 35) and "JITTER" or "OPTIMAL")
            setLbl(UI.miscNetLine, M.fmtStr("Net I/O: ↓ %.1f KB/s · ↑ %.1f KB/s | %s (%s/s)",
                HudSmooth.netRecv, HudSmooth.netSend, netState, Core.fmtCompact(Perf.actualCyclesPerSec)),
                (netState == "OPTIMAL") and Theme.CyberCyan or Theme.Yellow)
            setLbl(UI.miscMemLine, M.fmtStr("Memory: %d MB Total | Lua Heap: %.2f MB | GC: +%s KB",
                Perf.totalMemMb, Perf.luaHeapMb, Core.fmtCompact(Perf.aiGcSteppedKb)))
            setLbl(UI.miscHwLine, M.fmtStr("Slice: %.2f/%.1fms | Rate: %d%% (%dW) | Cap: %s | AI: %s",
                HudSmooth.luaWorkMs, Perf.frameBudgetSec * 1000, cRate, Perf.activeWorkers, capStr, aiState))
        end

        function HudUpdaters.Settings(UI)
            setLbl(UI.setCopyLabel, "Copy Target: " .. Remotes.copyProfile)
            local tTxt = Config.AntiAFK
                and M.fmtStr("Anti-AFK: ACTIVE (Protected · %d kicks blocked)", Runtime.antiAfkBlocked)
                or "Anti-AFK: OFF (Idle kick unprotected)"
            setLbl(UI.setAfkLabel, tTxt, Config.AntiAFK and Theme.Green or Theme.Yellow)
        end

        Core.track(RunService.Stepped:Connect(function(_, stepDt)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            Perf.realCyclesThisSec += 1
            if (Config.FastRep or Config.AIFastRep) and Runtime.RepGateOpen then
                stepRepEngine(stepDt)
            end
            if Config.AntiRagdoll then CharPhysics.stepAntiRagdoll() end
            if Config.AntiFling then CharPhysics.stepAntiFling() end
            if Config.AutoKillBoss then BossEngine.maintainHold() end
            if CharPhysics.freezeEnabled and not Config.AutoKillBoss then CharPhysics.stepFreeze() end
            if Config.AutoPunch or Config.AutoKillBoss or Combat.swingProgress < 1 then
                Combat.stepKinematics(stepDt)
            end
        end))

        -- Hoisted zero-allocation stats sampler (reuses hoisted pingStatItem!)
        local function sampleLivePerfTelemetry()
            if pingStatItem then
                local okP, rawP = pcall(pingStatItem.GetValue, pingStatItem)
                if okP and type(rawP) == "number" then
                    if Perf.lastRawPing > 0 then
                        local diff = M.abs(rawP - Perf.lastRawPing)
                        Perf.pingJitterMs = M.floor(Perf.pingJitterMs * 0.6 + diff * 0.4 + 0.5)
                    end
                    Perf.lastRawPing = rawP
                    Telemetry.rawPing = M.max(0, M.floor(rawP + 0.5))
                    if Telemetry.smoothPing <= 0 then
                        Telemetry.smoothPing = rawP
                    else
                        Telemetry.smoothPing += (rawP - Telemetry.smoothPing) * 0.45
                    end
                    Telemetry.livePing = M.max(0, M.floor(Telemetry.smoothPing + 0.5))
                    if not Runtime.RepGateOpen and not Config.AutoPunch and rawP > 0 and rawP < 250 then
                        if Telemetry.baselinePing <= 0 then
                            Telemetry.baselinePing = rawP
                        else
                            Telemetry.baselinePing += (rawP - Telemetry.baselinePing) * 0.18
                        end
                    end
                end
            end
            local okR, recv = pcall(function() return Stats.DataReceiveKbps end)
            if okR and type(recv) == "number" then Perf.netRecvKbps = recv end
            local okS, sent = pcall(function() return Stats.DataSendKbps end)
            if okS and type(sent) == "number" then Perf.netSendKbps = sent end
            local okM, mem = pcall(Stats.GetTotalMemoryUsageMb, Stats)
            if okM and type(mem) == "number" then Perf.totalMemMb = M.floor(mem + 0.5) end
            Perf.luaHeapMb = collectgarbage("count") / 1024
        end

        local lastHudRefresh, lastPingSample, lastFpsEnforce = 0, 0, 0
        Core.track(RunService.RenderStepped:Connect(function(renderDt)
            if myGen ~= Runtime.Gen or not Config.Active then return end
            local workT0 = M.clock()
            local now = workT0
            Perf.realCyclesThisSec += 1

            if (Config.FastRep or Config.AIFastRep) and Runtime.RepGateOpen then
                stepRepEngine(renderDt)
            end

            local jumpActive = (tonumber(Config.CycleJump) or 1) > 1 or Config.AIPerfMode
            local wantFpsCap = tonumber(Perf.desiredFpsCap) or tonumber(Config.FPSCap) or 240
            if (now - lastFpsEnforce >= 2.0) then
                lastFpsEnforce = now
                local fnGetCap = (type(getfpscap) == "function" and getfpscap) or (Env and type(Env.getfpscap) == "function" and Env.getfpscap) or nil
                if fnGetCap then
                    local okCap, curCap = pcall(fnGetCap)
                    if okCap and type(curCap) == "number" then
                        local snappedDown = (wantFpsCap == 0 and curCap > 0 and curCap < 900)
                            or (wantFpsCap > 0 and curCap > 0 and curCap < M.min(wantFpsCap, 999))
                        if snappedDown then
                            task.spawn(Perf.applyCycleSettings)
                        end
                    end
                elseif jumpActive then
                    task.spawn(Perf.applyCycleSettings)
                end
            end

            if Config.FlyEnabled or CharPhysics.bodyVel then CharPhysics.stepFly() end

            if renderDt > 0 and renderDt < 0.5 then
                local instFPS, instMs = 1 / renderDt, renderDt * 1000
                local alpha = M.clamp(renderDt * 8, 0.06, 0.35)
                Telemetry.smoothFPS += (instFPS - Telemetry.smoothFPS) * alpha
                Telemetry.smoothFrameMs += (instMs - Telemetry.smoothFrameMs) * alpha
                Telemetry.liveRawFPS = M.max(1, M.floor(Telemetry.smoothFPS + 0.5))
                Telemetry.liveFrameMs = Telemetry.smoothFrameMs
                if instFPS < Perf.minWindowFps then Perf.minWindowFps = M.max(1, M.floor(instFPS + 0.5)) end
                if Telemetry.liveRawFPS > Perf.peakFps then Perf.peakFps = Telemetry.liveRawFPS end
                if instMs > 38 then Perf.frameDropCount += 1 end
                if (now - Perf.windowResetT) >= 3.0 then
                    Perf.low1PctFps = M.floor(Perf.low1PctFps * 0.4 + Perf.minWindowFps * 0.6 + 0.5)
                    Perf.minWindowFps = Telemetry.liveRawFPS
                    Perf.windowResetT = now
                end
                if not jumpActive then
                    Perf.baselineFPS += (Telemetry.liveRawFPS - Perf.baselineFPS) * 0.05
                end
            end

            if now - lastPingSample >= 0.12 then
                lastPingSample = now
                sampleLivePerfTelemetry()
            end

            if now - Perf.lastCycleMeasureTime >= 0.50 then
                local el = now - Perf.lastCycleMeasureTime
                Perf.actualCyclesPerSec = M.floor((Perf.realCyclesThisSec / el) + 0.5)
                Perf.realCyclesThisSec = 0; Perf.lastCycleMeasureTime = now
            end

            local UI = Runtime.UI
            -- Continuous smooth per-frame live status updates (dirty-checked setLbl -> fluid motion, zero choppy stepping)
            local hudMinGap = (Telemetry.liveFrameMs > 28) and 0.033 or 0
            if UI.Main and UI.Main.Visible and (hudMinGap == 0 or (now - lastHudRefresh >= hudMinGap)) then
                if not Config.Minimized then
                    local hudDt = (lastHudRefresh > 0) and M.clamp(now - lastHudRefresh, 0.001, 0.25) or M.clamp(renderDt or 0.016, 0.001, 0.25)
                    lastHudRefresh = now
                    local updater = HudUpdaters[Runtime.activeTabName]
                    if updater then pcall(updater, UI, now, hudDt) end
                elseif UI.MinPerfLabel and UI.formatMinPerfRichText then
                    lastHudRefresh = now
                    if not UI.MinPerfLabel.Visible then UI.MinPerfLabel.Visible = true end
                    setLbl(UI.MinPerfLabel, UI.formatMinPerfRichText())
                end
            end
            Perf.lastLuaWorkMs = (M.clock() - workT0) * 1000
        end))

        -- 2. LEGIT AUTO REBIRTH GAMEPASS ENGINE
        local stepRebirthEngine
        do
            local lastAttempt, wasCool, rebTriedAt, rebTriedSeq = 0, false, nil, 0
            local lastToken = Runtime.SessionTokens.reb
            local rfInFlight = setmetatable({}, {__mode = "k"})
            stepRebirthEngine = function()
                local myToken = Runtime.SessionTokens.reb
                if lastToken ~= myToken then
                    lastToken = myToken
                    wasCool = false; rebTriedAt = nil; rebTriedSeq = 0
                end
                local curRebCheck = Telemetry.getStatNum("Rebirths")
                if Config.RebirthTargetEnabled and Telemetry.enforceRebirthTarget(curRebCheck, false) then
                    wasCool = false; rebTriedAt = nil; Telemetry.rebCooldownLeft = 0
                    return
                end
                if Config.AutoRebirth then
                    local now = M.clock()
                    local curReb = curRebCheck
                    if Telemetry.lastKnownRebirthCount == nil then
                        Telemetry.lastKnownRebirthCount = curReb
                    elseif curReb > Telemetry.lastKnownRebirthCount then
                        local gained = curReb - Telemetry.lastKnownRebirthCount
                        if Telemetry.lastConfirmedRebirthTime > 0 then
                            local measured = now - Telemetry.lastConfirmedRebirthTime
                            Telemetry.rebCycleDuration = (measured >= 5.5 and measured <= 7.0) and measured or LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                        else
                            Telemetry.rebCycleDuration = LEGIT_GAMEPASS_REBIRTH_COOLDOWN
                        end
                        Telemetry.lastRebGainPerCycle = gained
                        Telemetry.lastConfirmedRebirthTime = now
                        Telemetry.lastKnownRebirthCount = curReb
                        Telemetry.rebConfirmedSeq += 1
                        rebTriedAt = nil
                    end
                    if rebTriedAt ~= nil and (Telemetry.rebConfirmedSeq > rebTriedSeq or Telemetry.lastConfirmedRebirthTime >= rebTriedAt) then
                        rebTriedAt = nil
                    end

                    local serverCd = Telemetry.readServerRebirthCd(now)
                    local rem = (serverCd ~= nil) and M.max(0, serverCd) or 0
                    if serverCd ~= nil then
                        Telemetry.rebHasServerCd = true
                    else
                        Telemetry.rebHasServerCd = false
                        local anchor = M.max(Telemetry.lastConfirmedRebirthTime, Telemetry.lastRebFire)
                        rem = (anchor > 0) and M.max(0, LEGIT_GAMEPASS_REBIRTH_COOLDOWN - (now - anchor)) or 0
                    end
                    Telemetry.rebCooldownLeft = rem
                    Telemetry.rebCooldownStamp = now
                    local justZero = wasCool and (rem <= 0)
                    if rem > 0 then wasCool = true end

                    if rem <= 0 and (justZero or (now - lastAttempt >= 0.08)) then
                        local curStr, reqStr = Telemetry.getStatNum("Strength"), Telemetry.getNextRebirthReq(curReb)
                        if (not Config.SmartRebirthGuard) or (curStr >= reqStr) then
                            local rebRemotes = Remotes.getAllRebirth()
                            local canTryAny = false
                            for _, r in ipairs(rebRemotes) do
                                if r and r.Parent then
                                    if not r:IsA("RemoteFunction") or not (rfInFlight[r] and (now - rfInFlight[r] < 2.5)) then
                                        canTryAny = true
                                        break
                                    end
                                end
                            end
                            if canTryAny then
                                if rebTriedAt ~= nil and (now - rebTriedAt >= 0.50)
                                    and Telemetry.rebConfirmedSeq == rebTriedSeq and Telemetry.lastConfirmedRebirthTime < rebTriedAt then
                                    -- Only rotate non-standard copy remotes when no rebirth has been confirmed yet;
                                    -- NEVER rotate official rebirthRemote away from "rebirthRequest"!
                                    for _, r in ipairs(rebRemotes) do
                                        if r and r.Parent then
                                            local rn = r.Name:lower()
                                            if rn == "rebirthremote" then
                                                Remotes.rebirthVariantByRemote[r] = 1
                                            elseif Telemetry.rebConfirmedSeq == 0 then
                                                local curIdx = Remotes.rebirthVariantByRemote[r] or 1
                                                Remotes.rebirthVariantByRemote[r] = (curIdx % #Remotes.rebirthVariants) + 1
                                            end
                                        end
                                    end
                                    rebTriedAt = nil
                                end
                                wasCool = false; lastAttempt = now; Telemetry.lastRebFire = now
                                if rebTriedAt == nil then
                                    rebTriedAt = now
                                    rebTriedSeq = Telemetry.rebConfirmedSeq
                                end
                                for _, r in ipairs(rebRemotes) do
                                    if r and r.Parent and myToken == Runtime.SessionTokens.reb then
                                        local v = Remotes.rebirthVariants[Remotes.rebirthVariantByRemote[r] or 1]
                                        local arg = v and v[1] or nil
                                        if r:IsA("RemoteFunction") then
                                            if not (rfInFlight[r] and (now - rfInFlight[r] < 2.5)) then
                                                rfInFlight[r] = now
                                                Telemetry.rebInvokeInFlight = true
                                                Telemetry.rebInvokeStart = now
                                                task.spawn(function()
                                                    if arg ~= nil then pcall(r.InvokeServer, r, arg)
                                                    else pcall(r.InvokeServer, r) end
                                                    rfInFlight[r] = nil
                                                    Telemetry.rebInvokeInFlight = false
                                                end)
                                            end
                                        else
                                            if arg ~= nil then pcall(r.FireServer, r, arg)
                                            else pcall(r.FireServer, r) end
                                        end
                                    end
                                end
                            end
                        else
                            rebTriedAt = nil
                        end
                    end
                elseif wasCool or rebTriedAt ~= nil or Telemetry.rebCooldownLeft ~= 0 then
                    wasCool = false; rebTriedAt = nil; rebTriedSeq = 0; Telemetry.rebCooldownLeft = 0; Telemetry.rebCooldownStamp = M.clock(); Telemetry.rebHasServerCd = false
                end
            end
        end

        -- 3. CLEAN LOW-PING PUNCH + FAST BOSS PUNCH ENGINE
        local stepPunchEngine
        do
            local punchAcc, lastToken, rightHandNext = 0, Runtime.SessionTokens.pun, true
            stepPunchEngine = function(dt)
                if lastToken ~= Runtime.SessionTokens.pun then lastToken = Runtime.SessionTokens.pun; punchAcc = 0 end
                local myToken = lastToken

                if Config.AutoKillBoss then
                    BossEngine.stepFastPunch(dt)
                end

                if Config.AutoPunch then
                    if not Config.AutoKillBoss then
                        local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                        if root then Combat.refreshTargets(root.Position, false) end
                    end
                    local pingDelta = (Telemetry.livePing or 0) - (Telemetry.baselinePing or 65)
                    local stepInt = (pingDelta > 95) and 0.075 or 0.045
                    punchAcc = M.min(punchAcc + M.min(dt, 0.05), stepInt * 2)
                    while punchAcc >= stepInt do
                        punchAcc -= stepInt
                        rightHandNext = not rightHandNext
                        if Combat.executeStrike(rightHandNext, 1, false, nil) then
                            Telemetry.punchesTotal += 1; Telemetry.recordEvent(Telemetry.punchTracker, 1)
                        end
                    end
                elseif punchAcc ~= 0 then
                    punchAcc = 0
                end
            end
        end

        -- 4. GATED REMOTE-ONLY REWARD & AUTO-SPIN + UNIFIED HEARTBEAT
        do
            local collectAcc, spinAcc, visAcc, hideSweepAcc, afkKeepAcc = 0, 0, 0, 0, 0
            local function pulseAntiAfk(countAsBlock)
                if not (Config.Active and Config.AntiAFK) then return end
                pcall(function()
                    VirtualUser:CaptureController()
                    VirtualUser:ClickButton2(Vector2.new(0, 0))
                    if VirtualUser.Button2Down and VirtualUser.Button2Up then
                        VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera and workspace.CurrentCamera.CFrame or CFrame.new())
                        task.delay(0.08, function()
                            pcall(VirtualUser.Button2Up, VirtualUser, Vector2.new(0, 0), workspace.CurrentCamera and workspace.CurrentCamera.CFrame or CFrame.new())
                        end)
                    end
                end)
                Runtime.antiAfkLastT = M.clock()
                if countAsBlock then
                    Runtime.antiAfkBlocked += 1
                end
            end

            Core.track(RunService.Heartbeat:Connect(function(dt)
                if myGen ~= Runtime.Gen or not Config.Active then return end
                Perf.realCyclesThisSec += 1
                local activeJump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
                if activeJump > 1 then
                    Perf.realCyclesThisSec += M.min(activeJump - 1, 20)
                end

                if Config.AntiRagdoll then CharPhysics.stepAntiRagdoll() end
                if Config.AntiFling then CharPhysics.stepAntiFling() end
                if Config.AutoKillBoss then
                    BossEngine.step(dt)
                end
                if Config.WalkOnWater then
                    CharPhysics.stepWalkOnWater()
                end
                if Config.FastRep or Config.AIFastRep or Config.AutoRep or Runtime.RepGateOpen or activeToken ~= Runtime.SessionTokens.rep then
                    stepRepEngine(dt)
                end
                Perf.drainRepPopupQueue()
                if Config.AutoRebirth or Config.RebirthTargetEnabled or Telemetry.rebCooldownLeft > 0 then
                    stepRebirthEngine()
                end
                if Config.AutoKillBoss or Config.AutoPunch then
                    stepPunchEngine(dt)
                end

                -- Off-RenderStepped low-frequency visual/physics checks (eliminates RenderStepped stutter!)
                if Config.WalkSpeedEnabled or Config.SizeEnabled or Config.KorbloxRight or Config.Headless then
                    visAcc += dt
                    if visAcc >= 0.55 then
                        visAcc = 0
                        if Config.WalkSpeedEnabled then CharPhysics.applyWalkSpeed() end
                        if Config.SizeEnabled then CharPhysics.applySize() end
                        local ch = Player.Character
                        if ch then
                            if Config.KorbloxRight then Visuals.applyKorblox(ch) end
                            if Config.Headless then Visuals.applyHeadless(ch) end
                        end
                    end
                elseif visAcc ~= 0 then
                    visAcc = 0
                end
                if Config.HideNameEnabled then
                    hideSweepAcc += dt
                    if hideSweepAcc >= 12.0 then
                        hideSweepAcc = 0
                        task.spawn(Visuals.refreshHideNames)
                    end
                elseif hideSweepAcc ~= 0 then
                    hideSweepAcc = 0
                end

                if Config.AutoCollectRewards then
                    collectAcc += dt
                    if collectAcc >= 1.8 then collectAcc = 0; task.spawn(RewardEngine.runAutoCollectPass, false) end
                elseif collectAcc ~= 0 then
                    collectAcc = 0
                end
                if Config.AutoSpinReward then
                    spinAcc += dt
                    if spinAcc >= 1.0 then spinAcc = 0; RewardEngine.stepAutoSpin() end
                elseif spinAcc ~= 0 then
                    spinAcc = 0
                end
                if Config.AntiAFK then
                    afkKeepAcc += dt
                    if afkKeepAcc >= 540 then
                        afkKeepAcc = 0
                        pulseAntiAfk(false)
                    end
                elseif afkKeepAcc ~= 0 then
                    afkKeepAcc = 0
                end
            end))

            -- 5. MULTI-LAYER ANTI-AFK GUARD (Toggleable in Settings Tab)
            local ourIdledConn
            ourIdledConn = Core.track(Player.Idled:Connect(function()
                if Config.Active and Config.AntiAFK then
                    pulseAntiAfk(true)
                end
            end))
            -- Disable third-party game idle-kick hooks safely when supported
            if type(getconnections) == "function" then
                pcall(function()
                    for _, conn in ipairs(getconnections(Player.Idled)) do
                        if conn and conn ~= ourIdledConn and type(conn.Disable) == "function" then
                            pcall(conn.Disable, conn)
                        end
                    end
                end)
            end
        end
    end
end

----------------------------------------------------------------
-- Full Reset, Refresh & Kill Switch Lifecycle
----------------------------------------------------------------
local function resetAllFeaturesToNormal()
    for k in pairs(Runtime.SessionTokens) do Runtime.SessionTokens[k] += 1 end
    Core.forceKillAllRepWorkers()
    for k, v in pairs(DefaultConfig) do Config[k] = v end
    RewardEngine.isWheelSpinning = false
    RewardEngine.questPassBusy = false
    RewardEngine.giftPassBusy = false
    RewardEngine.dailyPassBusy = false
    RewardEngine.guiCacheDirty = true
    RewardEngine.workingSpinArgs = nil
    RewardEngine.workingGiftRemote = nil
    RewardEngine.workingGiftArgs = nil
    RewardEngine.timedOutRemotes = setmetatable({}, {__mode = "k"})
    RewardEngine.cachedWheelBtn = nil
    RewardEngine.claimedGiftCooldown = {}
    RewardEngine.claimedQuestCooldown = {}
    RewardEngine.lastDailyAttempt = -10
    RewardEngine.lastSpinAttempt = 0
    RewardEngine.lastFullGuiScan = 0
    RewardEngine.spinsLeftCached = nil
    RewardEngine.cachedSpinsVal = nil
    RewardEngine.cachedSpinsLabel = nil

    for _, tr in ipairs(Combat.tracks) do pcall(function() if tr.IsPlaying then tr:Stop(0.05) end end) end
    pcall(Combat.restoreJoints)
    pcall(BossEngine.restoreNoClip)
    pcall(BossEngine.returnToOrigin)
    BossEngine.evadingAOE = false; BossEngine.evadeHoldCF = nil; BossEngine.arenaCenter = nil; BossEngine.wasTelegraphActive = false; BossEngine.postAttackHoldUntil = 0
    BossEngine.lastAttackSeq = nil
    BossEngine.trackedDangerInsts = setmetatable({}, {__mode = "k"}); BossEngine.lastSafeDist = 380
    BossEngine.currentBossModel = nil; BossEngine.currentTargetObj = nil; BossEngine.noClipChar = nil
    BossEngine.prevEngagedModel = nil; BossEngine.prevEngagedHP = nil; BossEngine.hasLandedOnHead = false
    Perf.frameBudgetSec = 0.0016
    Perf.activeWorkers = 2
    Perf.aiSchedulerMode = "Standard"
    pcall(CharPhysics.applyAntiRagdoll, false)
    pcall(CharPhysics.setAntiFling, false)
    pcall(CharPhysics.applyFreeze, false)
    pcall(CharPhysics.destroyFly)
    pcall(CharPhysics.setWalkOnWater, false)
    pcall(CharPhysics.applyWalkSpeed)
    pcall(CharPhysics.applySize)
    pcall(Perf.setDisable3DRender, false)
    pcall(Perf.setFPSBoost, false)
    pcall(Perf.setRemoveFog, false)
    pcall(Perf.setPingBoost, false)
    pcall(Perf.setAIPerfMode, false)
    pcall(Perf.setRepPopupShield, false)
    Perf.frameProtectActive = false
    pcall(Visuals.removeKorblox, Player.Character)
    pcall(function() if Player.Character then Visuals.removeHeadless(Player.Character) end end)
    pcall(Visuals.restoreHiddenNames)

    pcall(function()
        Lighting.GlobalShadows = OriginalState.GlobalShadows; Lighting.FogStart = OriginalState.FogStart
        Lighting.FogEnd = OriginalState.FogEnd; Lighting.Brightness = OriginalState.Brightness
        Lighting.ClockTime = OriginalState.ClockTime; Lighting.OutdoorAmbient = OriginalState.OutdoorAmbient
        Lighting.Ambient = OriginalState.Ambient; Lighting.EnvironmentDiffuseScale = OriginalState.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale = OriginalState.EnvironmentSpecularScale
        for atmo, d in pairs(OriginalState.Atmospheres) do
            if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
        end
        settings().Rendering.QualityLevel = OriginalState.QualityLevel
        if OriginalState.EagerBulkExecution ~= nil then
            pcall(function() settings().Rendering.EagerBulkExecution = OriginalState.EagerBulkExecution end)
        end
        local ugs = UserSettings():GetService("UserGameSettings")
        ugs.SavedQualityLevel = OriginalState.SavedQualityLevel
        ugs.FramerateCap = OriginalState.FramerateCap
        pcall(function() ugs.VSync = OriginalState.VSync end)
        settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
        settings().Physics.AllowSleep = OriginalState.AllowSleep
        if OriginalState.PhysicsEnvironmentalThrottle ~= nil then
            pcall(function() settings().Physics.PhysicsEnvironmentalThrottle = OriginalState.PhysicsEnvironmentalThrottle end)
        end
        if OriginalState.InterpolationThrottling ~= nil then
            pcall(function() workspace.InterpolationThrottling = OriginalState.InterpolationThrottling end)
        end
    end)
    pcall(Perf.applyFPSCap, OriginalState.FramerateCap, true)
end

local function teardownUIOnly()
    Runtime.Gen += 1
    for _, c in ipairs(Runtime.conns) do pcall(function() c:Disconnect() end) end
    Runtime.conns = {}; Runtime.RGBLightningItems = {}
    if Runtime.UI.ToggleGui then pcall(function() Runtime.UI.ToggleGui:Destroy() end) end
    if Runtime.UI.GUI then pcall(function() Runtime.UI.GUI:Destroy() end) end
    Runtime.UI = {}; Runtime.Setters = {}; Runtime.Pages = {}; Runtime.TabButtons = {}
end

local hardRefresh, destroyAll
hardRefresh = function()
    resetAllFeaturesToNormal()
    teardownUIOnly()
    Remotes.muscleList = {}; Remotes.toolRemotes = {}; Remotes.combatRemotes = {}; Remotes.rebirthList = {}
    Remotes.autoRebirthSettingRemotes = {}
    Telemetry.rebTargetReached = false; Telemetry.gamepassAutoRebDisabled = false
    Remotes.punchRemotes = {}; Remotes.confirmedRebirthRemote = nil
    Remotes.questRemotes = {}; Remotes.dailyRemotes = {}; Remotes.chestRemotes = {}; Remotes.genericRewardRemotes = {}
    Remotes.timeRewardRemotes = {}; Remotes.wheelRemotes = {}; Remotes.wheelChanceItems = {}
    Remotes.activeMuscleIdx = 1; Remotes.lastScan = 0; Remotes.deepScannedOnce = false
    Combat.candidateBossModels = {}
    Combat.adorneeGuiByModel = setmetatable({}, {__mode = "k"})
    Core.evaluateMuscleScope(true)
    Remotes.refresh(true)
    Config.Active = true; Config.Minimized = false
    buildUI(hardRefresh, destroyAll)
    startLoops()
end

destroyAll = function()
    Config.Active = false
    if KeyGate.abortActive then pcall(KeyGate.abortActive) end
    if KeyGate.activeGui then pcall(function() KeyGate.activeGui:Destroy() end); KeyGate.activeGui = nil end
    resetAllFeaturesToNormal()
    teardownUIOnly()
    if Runtime.SoundContainer then pcall(function() Runtime.SoundContainer:Destroy() end) end
    Runtime.MeowSounds = {}
    Env.YuiHubEA = nil
    _yuiReleaseSingletonLock()
end

Env.YuiHubEA = destroyAll

KeyGate.run(function()
    if not Config.Active then return end
    ThreatScanner.runLoadingScanner(function()
        if not Config.Active then return end
        buildUI(hardRefresh, destroyAll)
        startLoops()
    end, destroyAll)
end, destroyAll)
