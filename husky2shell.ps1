<#
.SYNOPSIS
    husky2shell.ps1 - The Husky Hacker's Definitive *2Shell Exploit Framework
    "Every vulnerability leads to shell. Every shell leads to treats."

.DESCRIPTION
    A totally legitimate exploitation framework that leverages every
    *2Shell vulnerability discovered in 2024-2026. Definitely not just
    ASCII art and dog puns.

.AUTHOR
    TheHuskyHacker | AaronLLC
    "If it has 'shell' in the name, I'm already in."

.VERSION
    v4.20.69 (Good Boy Edition)

.LEGAL
    This script is for educational and comedic purposes only.
    No actual exploitation occurs. The only thing getting pwned is your sense of humor.
#>

param(
    [Parameter()]
    [ValidateSet(
        "Log4Howl",
        "Spring4Shed",
        "Kibble4Shell",
        "Text4Bark",
        "Treat4Shell",
        "Zoom4Zoomies",
        "Fetch4Shell",
        "Nap4Shell",
        "Boop4Shell",
        "Coffee4Shell",
        "Oooh4Shell",
        "Hamboning4Shell",
        "Punchies4Shell",
        "ALL"
    )]
    [string]$Exploit = "ALL",

    [string]$Target = "definitely-not-a-real-host.myhuskylabs.com",

    [switch]$Stealth,
    [switch]$LoudBoy,
    [switch]$GoodBoy,
    [switch]$TreatMotivated
)

# ============================================================
#  HUSKY HACKER BANNER
# ============================================================
function Show-HuskyBanner {
    $banner = @"

    __  __           __            _____ __         ____
   / / / /_  _______/ /____  __   / ___// /_  ___  / / /
  / /_/ / / / / ___/ //_/ / / /   \__ \/ __ \/ _ \/ / /
 / __  / /_/ (__  ) ,< / /_/ /   ___/ / / / /  __/ / /
/_/ /_/\__,_/____/_/|_|\__, /   /____/_/ /_/\___/_/_/
                      /____/

   husky2shell v4.20.69 - "Every CVE is a belly rub in disguise"
   Author: TheHuskyHacker | github.com/TheHuskyHacker
   Status: Certified Good Boy | Will hack for treats

   [!] WARNING: This framework is powered by caffeine and spite
   [!] DISCLAIMER: No networks were harmed. Only feelings.

"@
    Write-Host $banner -ForegroundColor Cyan
}

# ============================================================
#  PROGRESS SIMULATION - looks very legit and very hacker
# ============================================================
function Invoke-FakeProgress {
    param([string]$Message, [int]$Steps = 10)

    Write-Host "`n[*] $Message" -ForegroundColor Yellow
    for ($i = 1; $i -le $Steps; $i++) {
        $pct = [math]::Round(($i / $Steps) * 100)
        $bar = ("#" * $i) + ("-" * ($Steps - $i))
        Write-Host "`r    [$bar] $pct% " -NoNewline -ForegroundColor DarkGray
        Start-Sleep -Milliseconds (Get-Random -Minimum 80 -Maximum 300)
    }
    Write-Host ""
}

function Write-Hacker {
    param([string]$Text, [string]$Color = "Green")
    $prefix = "[$(Get-Date -Format 'HH:mm:ss')]"
    Write-Host "$prefix $Text" -ForegroundColor $Color
    Start-Sleep -Milliseconds (Get-Random -Minimum 100 -Maximum 400)
}

# ============================================================
#  THE EXPLOITS
# ============================================================

function Invoke-Log4Howl {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Red
    Write-Host "   LOG4HOWL (CVE-2024-WOOF-1)                " -ForegroundColor Red
    Write-Host "   'Like Log4Shell but with more awoo'        " -ForegroundColor DarkRed
    Write-Host "  ============================================" -ForegroundColor Red

    Write-Hacker 'Crafting malicious JNDI lookup: ${jndi:ldap://husky.hacker/awoo}'
    Write-Hacker "Injecting payload into User-Agent: 'Mozilla/5.0 (Husky; GoodBoy 11.0)'"
    Invoke-FakeProgress "Howling at the LDAP server..."
    Write-Hacker "LDAP server responded with: 'Who's a good boy?'"
    Write-Hacker "Downloading malicious class: TreatDispenser.class"
    Invoke-FakeProgress "Deserializing belly rubs..."
    Write-Hacker "Log4j is now logging every fire hydrant in the network" "Cyan"
    Write-Hacker "Shell obtained! Type: reverse_bork | PID: 1337" "Green"
    Write-Host "    > Husky curls up in /tmp and takes a nap  " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Spring4Shed {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Magenta
    Write-Host "   SPRING4SHED (CVE-2024-FLOOF-2)            " -ForegroundColor Magenta
    Write-Host "   'SpringShell but it's shedding season'     " -ForegroundColor DarkMagenta
    Write-Host "  ============================================" -ForegroundColor Magenta

    Write-Hacker "Targeting Spring Boot endpoint: /api/v1/belly-rubs"
    Write-Hacker "Exploiting ClassLoader via fur parameter injection..."
    Write-Hacker "Payload: class.module.classLoader.furDensity=MAXIMUM"
    Invoke-FakeProgress "Shedding exploit across all endpoints..."
    Write-Hacker "Spring Framework is now 40% fur by volume"
    Write-Hacker "Every HTTP response now includes X-Fur-Level: EXTREME"
    Write-Hacker "WAF bypassed - it sneezed from all the fur" "Yellow"
    Write-Hacker "Shell obtained! Type: fluffy_reverse | Fur Coverage: 100%" "Green"
    Write-Host "    > Admin found fur in the server room again " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Kibble4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Yellow
    Write-Host "   KIBBLE4SHELL (CVE-2025-NOM-3)             " -ForegroundColor Yellow
    Write-Host "   'Buffer overflow via unlimited kibble'     " -ForegroundColor DarkYellow
    Write-Host "  ============================================" -ForegroundColor Yellow

    Write-Hacker "Connecting to kibble dispenser on port 5555..."
    Write-Hacker "Sending payload: AAAA...AAAA (1024 kibble pieces)"
    Write-Hacker "Buffer overflow detected in treat_handler()"
    Invoke-FakeProgress "Overflowing the kibble buffer..."
    Write-Hacker "EIP overwritten with 0xDEADBEEF (the forbidden snack)"
    Write-Hacker "NOP sled replaced with NOM sled: \x4E\x4F\x4D\x4E\x4F\x4D"
    Write-Hacker "Shellcode executing: /bin/bork" "Cyan"
    Write-Hacker "Shell obtained! Kibble level: DANGEROUSLY FULL" "Green"
    Write-Host "    > Husky regrets nothing. Husky never regrets. " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Text4Bark {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Blue
    Write-Host "   TEXT4BARK (CVE-2025-BORK-4)                " -ForegroundColor Blue
    Write-Host "   'Apache Commons Bark - RCE via howling'    " -ForegroundColor DarkBlue
    Write-Host "  ============================================" -ForegroundColor Blue

    Write-Hacker 'Crafting malicious text interpolation: ${{bark:exec(awoo)}}'
    Write-Hacker 'Injecting into email template: Dear ${{bark:os.exec(zoomies)}}'
    Invoke-FakeProgress "Barking at every microservice..."
    Write-Hacker "StringSubstitutor replaced 'sit' with 'RUN AROUND WILDLY'"
    Write-Hacker "Every log entry now reads: 'BORK BORK BORK BORK'"
    Write-Hacker "SIEM is very confused. SOC analyst needs coffee." "Yellow"
    Write-Hacker "Shell obtained! Type: bark_reverse | Decibels: 140" "Green"
    Write-Host "    > Neighbors have filed a noise complaint " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Treat4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Green
    Write-Host "   TREAT4SHELL (CVE-2025-SNACK-5)            " -ForegroundColor Green
    Write-Host "   'Supply chain attack via treat bag'        " -ForegroundColor DarkGreen
    Write-Host "  ============================================" -ForegroundColor Green

    Write-Hacker "Compromising npm package: good-boy-treats@6.6.6"
    Write-Hacker "Injecting postinstall script: 'node -e giveTreats()'"
    Write-Hacker "Package downloaded 4.2M times (huskies are popular)"
    Invoke-FakeProgress "Distributing treats across the supply chain..."
    Write-Hacker "Every CI/CD pipeline now dispenses treats on merge"
    Write-Hacker "GitHub Actions workflow: on: [push, pull_request, treat_time]"
    Write-Hacker "Dependabot alert: 'This is fine. The treats are fine.'" "Yellow"
    Write-Hacker "Shell obtained! Treat bag: COMPROMISED (but delicious)" "Green"
    Write-Host "    > npm audit says everything is fine. It's not fine. " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Zoom4Zoomies {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor DarkYellow
    Write-Host "   ZOOM4ZOOMIES (CVE-2025-FAST-6)            " -ForegroundColor DarkYellow
    Write-Host "   'RCE via uncontrolled zoomie execution'    " -ForegroundColor Yellow
    Write-Host "  ============================================" -ForegroundColor DarkYellow

    Write-Hacker "Intercepting Zoom meeting: 'Weekly Security Standup'"
    Write-Hacker "Injecting virtual background: husky_running_in_circles.gif"
    Write-Hacker "Exploiting screen share via zoomie overflow..."
    Invoke-FakeProgress "Running in circles at 47 mph..."
    Write-Hacker "Meeting participants are dizzy"
    Write-Hacker "Calendar invite replaced with: 'ZOOMIE TIME - MANDATORY'"
    Write-Hacker "All attendees now have the zoomies. Productivity: 0%" "Yellow"
    Write-Hacker "Shell obtained! Speed: MAXIMUM | Direction: ALL OF THEM" "Green"
    Write-Host "    > Security standup canceled due to zoomies " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Fetch4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor White
    Write-Host "   FETCH4SHELL (CVE-2026-BALL-7)             " -ForegroundColor White
    Write-Host "   'SSRF but the server fetches a ball'       " -ForegroundColor Gray
    Write-Host "  ============================================" -ForegroundColor White

    Write-Hacker "Sending SSRF payload: GET /fetch?url=http://169.254.169.254/ball"
    Write-Hacker "Server is now fetching the ball from the metadata endpoint"
    Write-Hacker "Retrieved: AWS credentials (and the ball)"
    Invoke-FakeProgress "Fetching... fetching... still fetching..."
    Write-Hacker "IMDSv2 token bypassed - dog used puppy eyes"
    Write-Hacker "IAM Role: arn:aws:iam::role/GoodBoyFullAccess"
    Write-Hacker "Server won't give the ball back. Classic." "Yellow"
    Write-Hacker "Shell obtained! But the ball is MINE now." "Green"
    Write-Host "    > No take. Only throw. " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Nap4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor DarkCyan
    Write-Host "   NAP4SHELL (CVE-2026-SLEEPY-8)             " -ForegroundColor DarkCyan
    Write-Host "   'DoS via aggressive napping'               " -ForegroundColor Cyan
    Write-Host "  ============================================" -ForegroundColor DarkCyan

    Write-Hacker "Connecting to target service on port 443..."
    Write-Hacker "Sending sleep() payload: Thread.sleep(forever)"
    Write-Hacker "Target service is... *yawns* ...getting drowsy"
    Invoke-FakeProgress "Initiating nap protocol..."
    Write-Hacker "All worker threads are now napping"
    Write-Hacker "Load balancer is also napping"
    Write-Hacker "The entire datacenter is napping" "Yellow"
    Write-Hacker "kubectl get pods: STATUS: Napping (0/47 Ready)" "Yellow"
    Write-Hacker "Shell obtained! But it's asleep. Very cozy though." "Green"
    Write-Host "    > Do not disturb. Dreaming of chasing squirrels. " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Boop4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor DarkMagenta
    Write-Host "   BOOP4SHELL (CVE-2026-SNOOT-9)             " -ForegroundColor DarkMagenta
    Write-Host "   'Zero-click RCE via snoot boop'            " -ForegroundColor Magenta
    Write-Host "  ============================================" -ForegroundColor DarkMagenta

    Write-Hacker "Identifying target snoot... LOCKED ON"
    Write-Hacker "Calculating boop trajectory: angle=45deg force=GENTLE"
    Write-Hacker "Bypassing snoot firewall (it was disabled for pets)"
    Invoke-FakeProgress "Extending boop finger..."
    Write-Hacker "*boop*"
    Start-Sleep -Milliseconds 500
    Write-Hacker "Target response: tail_wag=true, happy=true, vulnerability=CRITICAL"
    Write-Hacker "Defense completely collapsed upon snoot contact" "Yellow"
    Write-Hacker "Shell obtained! Method: BOOP | Tail Wags: infinite" "Green"
    Write-Host "    > The snoot was booped. All defenses are down. " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Coffee4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor DarkYellow
    Write-Host "   COFFEE4SHELL (CVE-2026-CAFF-10)           " -ForegroundColor DarkYellow
    Write-Host "   'RCE when the pentester runs out of coffee'" -ForegroundColor Yellow
    Write-Host "  ============================================" -ForegroundColor DarkYellow

    Write-Hacker "Checking coffee level... CRITICAL: 0%"
    Write-Hacker "Pentester energy level: CATASTROPHICALLY LOW"
    Write-Hacker "Attempting to exploit Keurig API on port 8080..."
    Invoke-FakeProgress "Brewing emergency coffee..."
    Write-Hacker "Coffee machine responded: 418 I'm a Teapot"
    Write-Hacker "ESCALATION: Switched to energy drinks"
    Write-Hacker "Heart rate: 180bpm. Typing speed: 400wpm. Accuracy: 12%" "Yellow"
    Write-Hacker "Accidentally typed the flag while having a caffeine tremor"
    Write-Hacker "Shell obtained! Method: ACCIDENTAL | Coffee Status: NEEDED" "Green"
    Write-Host "    > More coffee. MORE COFFEE. " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Oooh4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Cyan
    Write-Host "   OOOH4SHELL (CVE-2026-RIGBY-13)            " -ForegroundColor Cyan
    Write-Host "   'You know who ELSE has a reverse shell?'   " -ForegroundColor DarkCyan
    Write-Host "  ============================================" -ForegroundColor Cyan

    Write-Hacker "Mordecai: 'Dude, we just need to patch the server.'"
    Write-Hacker "Rigby: 'Ugh, that's so boring. Let me just...'"
    Write-Hacker "Rigby ran: rm -rf / --no-preserve-root"
    Invoke-FakeProgress "Everything is spiraling out of control..."
    Write-Hacker "Benson: 'IF YOU TWO DON'T FIX THIS SERVER YOU'RE FIRED!'" "Red"
    Write-Hacker "Skips: 'I've seen this before. Back in the 80s...'"
    Write-Hacker "Skips wrote a custom kernel module in 30 seconds" "Cyan"
    Write-Hacker "Pops: 'Oh, jolly good show! The shell is quite delightful!'"
    Write-Hacker "Muscle Man: 'You know who ELSE gets reverse shells?'" "Yellow"
    Write-Hacker "Muscle Man: '...MY MOM!'" "Yellow"
    Write-Hacker "Shell obtained! But Benson is still yelling." "Green"
    Write-Host "    > OOOOOOOOHHHHH! " -ForegroundColor DarkCyan
    Write-Host "    > Mordecai and Rigby have been banned from the SOC. " -ForegroundColor DarkGray
    Write-Host ""
}

function Invoke-Hamboning4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Yellow
    Write-Host "   HAMBONING4SHELL (CVE-2026-SLAP-14)        " -ForegroundColor Yellow
    Write-Host "   'RCE via rhythmic body percussion'         " -ForegroundColor DarkYellow
    Write-Host "  ============================================" -ForegroundColor Yellow

    Write-Hacker "Rigby: 'Hamboning will save your life someday!'"
    Write-Hacker "Initiating hamboning sequence on target server..."
    Write-Hacker "Payload delivery: *slap slap slap-slap-slap*"
    Invoke-FakeProgress "Hamboning through the firewall..."
    Write-Hacker "IDS signature: 'ALERT: Rhythmic packet pattern detected'"
    Write-Hacker "WAF confused by polyrhythmic HTTP requests" "Yellow"
    Write-Hacker "Firewall rules rewritten to the beat of the hamboning"
    Write-Hacker "Every packet now arrives with percussive timing" "Cyan"
    Write-Hacker "Rigby was right. Hamboning DID save his life." "Cyan"
    Write-Hacker "Shell obtained! Method: PERCUSSIVE MAINTENANCE" "Green"
    Write-Host "    > If you can't hambone your way past a WAF, " -ForegroundColor DarkCyan
    Write-Host "    > you deserve to get caught. " -ForegroundColor DarkCyan
    Write-Host ""
}

function Invoke-Punchies4Shell {
    Write-Host "`n"
    Write-Host "  ============================================" -ForegroundColor Red
    Write-Host "   PUNCHIES4SHELL (CVE-2026-PUNCH-15)        " -ForegroundColor Red
    Write-Host "   'Brute force, but literally'                " -ForegroundColor DarkRed
    Write-Host "  ============================================" -ForegroundColor Red

    Write-Hacker "Mordecai: 'Two for flinching!'"
    Write-Hacker "Initiating PUNCHIES protocol against login form..."
    Write-Hacker "Brute force attempt 1: admin/password - FLINCH DETECTED"
    Write-Hacker "Brute force attempt 2: admin/admin - TWO FOR FLINCHING"
    Invoke-FakeProgress "Playing punchies with the authentication server..."
    Write-Hacker "Server flinched on attempt 47. Two for flinching!"
    Write-Hacker "Account lockout policy defeated by playground rules" "Yellow"
    Write-Hacker "MFA prompt appeared. Mordecai punched it twice." "Yellow"
    Write-Hacker "Rigby: 'STOP PUNCHIES! STOP PUNCHIES!'" "Cyan"
    Write-Hacker "Server: 'Okay, okay, here's your shell, just stop!'"
    Write-Hacker "Shell obtained! Method: TWO_FOR_FLINCHING | Bruises: 12" "Green"
    Write-Host "    > The server called HR. Punchies is now in the security policy. " -ForegroundColor DarkCyan
    Write-Host ""
}

# ============================================================
#  MAIN EXECUTION
# ============================================================

Clear-Host
Show-HuskyBanner

if ($Stealth) {
    Write-Host "[!] Stealth mode enabled. Tiptoeing on hardwood floors..." -ForegroundColor DarkGray
    Write-Host "    (Stealth failed. Claws on hardwood. Everyone heard.)" -ForegroundColor DarkGray
    Write-Host ""
}

if ($LoudBoy) {
    Write-Host "[!] LOUD BOY MODE: AWOOOOOOOOOOOOOOOO" -ForegroundColor Red
    Write-Host "    (The entire blue team just alt-tabbed to the SIEM)" -ForegroundColor DarkGray
    Write-Host ""
}

if ($GoodBoy) {
    Write-Host "[!] GoodBoy mode: All exploits will ask permission first." -ForegroundColor Green
    Write-Host "    'May I please have a shell? ...Yes? Thank you.'" -ForegroundColor DarkGray
    Write-Host ""
}

if ($TreatMotivated) {
    Write-Host "[!] Treat-Motivated mode: Exploitation speed +200%" -ForegroundColor Yellow
    Write-Host "    (Will work for snacks)" -ForegroundColor DarkGray
    Write-Host ""
}

Write-Host "[*] Target: $Target" -ForegroundColor Cyan
Write-Host "[*] Payload: reverse_bork/husky (staged)" -ForegroundColor Cyan
Write-Host "[*] Encoder: shinobi/tail_wag_xor" -ForegroundColor Cyan
Write-Host "[*] Framework: Metasploof v6.9" -ForegroundColor Cyan
Write-Host ""

$exploits = @{
    "Log4Howl"      = { Invoke-Log4Howl }
    "Spring4Shed"   = { Invoke-Spring4Shed }
    "Kibble4Shell"  = { Invoke-Kibble4Shell }
    "Text4Bark"     = { Invoke-Text4Bark }
    "Treat4Shell"   = { Invoke-Treat4Shell }
    "Zoom4Zoomies"  = { Invoke-Zoom4Zoomies }
    "Fetch4Shell"   = { Invoke-Fetch4Shell }
    "Nap4Shell"     = { Invoke-Nap4Shell }
    "Boop4Shell"    = { Invoke-Boop4Shell }
    "Coffee4Shell"      = { Invoke-Coffee4Shell }
    "Oooh4Shell"        = { Invoke-Oooh4Shell }
    "Hamboning4Shell"   = { Invoke-Hamboning4Shell }
    "Punchies4Shell"    = { Invoke-Punchies4Shell }
}

if ($Exploit -eq "ALL") {
    Write-Host "[!] FULL HUSKY ASSAULT - Deploying all *2Shell exploits!" -ForegroundColor Red
    Write-Host "    (This is what peak performance looks like)" -ForegroundColor DarkGray
    Write-Host ""
    foreach ($name in $exploits.Keys | Sort-Object) {
        & $exploits[$name]
    }
} else {
    & $exploits[$Exploit]
}

# ============================================================
#  FINAL REPORT
# ============================================================
Write-Host ""
Write-Host "  ============================================" -ForegroundColor Green
Write-Host "   ENGAGEMENT COMPLETE                        " -ForegroundColor Green
Write-Host "   (Benson is gonna be SO mad)                " -ForegroundColor DarkGreen
Write-Host "  ============================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Shells Obtained    : Yes (all of them. every single one.)" -ForegroundColor White
Write-Host "  Treats Earned      : 47 (pre-tax)" -ForegroundColor White
Write-Host "  Belly Rubs Pending : 12 (backlogged due to zoomies)" -ForegroundColor White
Write-Host "  Fur Left Behind    : Enough to build a second husky" -ForegroundColor White
Write-Host "  Coffee Consumed    : IV drip ran dry at exploit #7" -ForegroundColor White
Write-Host "  Naps Taken         : 3 (mid-engagement, non-negotiable)" -ForegroundColor White
Write-Host "  Couches Destroyed  : 1 (it looked at me wrong)" -ForegroundColor White
Write-Host "  Snoots Booped      : All of them" -ForegroundColor White
Write-Host "  Hamboning Injuries : Minor (worth it)" -ForegroundColor White
Write-Host "  Good Boy Status    : CONFIRMED (pending HR review)" -ForegroundColor Green
Write-Host ""
Write-Host "  Benson's Review:" -ForegroundColor Red
Write-Host '    "YOU TWO ARE FIRED! ...wait, you got all the shells?' -ForegroundColor DarkGray
Write-Host '     ...fine. But if I find fur in the server room ONE' -ForegroundColor DarkGray
Write-Host '     MORE TIME..."' -ForegroundColor DarkGray
Write-Host ""
Write-Host "  Muscle Man's Review:" -ForegroundColor Yellow
Write-Host '    "You know who ELSE submits pentest reports?"' -ForegroundColor DarkGray
Write-Host '    "...MY MOM!"' -ForegroundColor DarkGray
Write-Host ""
Write-Host "  Next Steps:" -ForegroundColor Cyan
Write-Host "    1. Submit report (after nap) (after second nap)" -ForegroundColor White
Write-Host "    2. Get more coffee (the Keurig is compromised; use the French press)" -ForegroundColor White
Write-Host "    3. Pet the husky (MANDATORY - this is not optional)" -ForegroundColor White
Write-Host "    4. Try harder (life philosophy)" -ForegroundColor White
Write-Host "    5. Blame Rigby (standard operating procedure)" -ForegroundColor White
Write-Host "    6. Convince Skips to write the remediation report" -ForegroundColor White
Write-Host ""
Write-Host "  Pops' Closing Remarks:" -ForegroundColor Magenta
Write-Host '    "What a splendid penetration test! Jolly good show!' -ForegroundColor DarkGray
Write-Host '     I do hope the servers are having a wonderful time."' -ForegroundColor DarkGray
Write-Host ""
Write-Host "  ====================================================" -ForegroundColor Cyan
Write-Host "    TheHuskyHacker - 'Hack the planet, pet the dog.'" -ForegroundColor DarkCyan
Write-Host "    github.com/TheHuskyHacker | oscpguide.com" -ForegroundColor DarkGray
Write-Host ""
Write-Host '    "WOOOOOOOOOOAAAAAAHHHHHH!"' -ForegroundColor Cyan
Write-Host '     - Mordecai & Rigby, upon obtaining root' -ForegroundColor DarkGray
Write-Host "  ====================================================" -ForegroundColor Cyan
Write-Host ""
