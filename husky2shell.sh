#!/bin/bash
# ============================================================
#  husky2shell.sh - The Husky Hacker's *2Shell Exploit Framework
#  "Every vulnerability leads to shell. Every shell leads to treats."
#
#  Author:  TheHuskyHacker | github.com/TheHuskyHacker
#  Version: v4.20.69 (Good Boy Edition)
#  License: BORK-3.0 (Bork Open Retriever's Kibble License)
#
#  DISCLAIMER: No actual exploitation occurs. The only thing
#  getting pwned is your terminal's color palette.
# ============================================================

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
BOLD='\033[1m'
NC='\033[0m' # No Color

TARGET="${1:-definitely-not-a-real-host.myhuskylabs.com}"
MODE="${2:-ALL}"

# ============================================================
#  BANNER
# ============================================================
banner() {
    echo -e "${CYAN}"
    cat << 'BORK'

    ██╗  ██╗██╗   ██╗███████╗██╗  ██╗██╗   ██╗
    ██║  ██║██║   ██║██╔════╝██║ ██╔╝╚██╗ ██╔╝
    ███████║██║   ██║███████╗█████╔╝  ╚████╔╝
    ██╔══██║██║   ██║╚════██║██╔═██╗   ╚██╔╝
    ██║  ██║╚██████╔╝███████║██║  ██╗   ██║
    ╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝   ╚═╝   2SHELL

BORK
    echo -e "${WHITE}    husky2shell v4.20.69 - ${GRAY}\"Every CVE is a belly rub in disguise\"${NC}"
    echo -e "${WHITE}    Author: TheHuskyHacker | github.com/TheHuskyHacker${NC}"
    echo ""
    echo -e "${RED}    [!] WARNING: Powered by caffeine, spite, and an unreasonable${NC}"
    echo -e "${RED}        number of Proving Grounds boxes${NC}"
    echo -e "${RED}    [!] DISCLAIMER: No networks were harmed. Only egos.${NC}"
    echo ""
}

# ============================================================
#  UTILITIES
# ============================================================
hacker_print() {
    local color="${2:-$GREEN}"
    echo -e "    ${color}[$(date +%H:%M:%S)] $1${NC}"
    sleep 0.$((RANDOM % 3 + 1))
}

fake_progress() {
    local msg="$1"
    local steps="${2:-20}"
    echo -e "\n    ${YELLOW}[*] ${msg}${NC}"
    for ((i=1; i<=steps; i++)); do
        pct=$((i * 100 / steps))
        filled=$((i * steps / steps))
        empty=$((steps - filled))
        bar=$(printf '#%.0s' $(seq 1 $filled 2>/dev/null) 2>/dev/null || echo "#")
        bar=$(python3 -c "print('#'*$i + '-'*($steps-$i))" 2>/dev/null || printf '%*s' "$i" '' | tr ' ' '#')
        printf "\r        [%-${steps}s] %3d%% " "$bar" "$pct"
        sleep 0.0$((RANDOM % 2 + 1))
    done
    echo ""
}

section_header() {
    local title="$1"
    local cve="$2"
    local tagline="$3"
    local color="${4:-$RED}"
    echo ""
    echo -e "    ${color}============================================${NC}"
    echo -e "    ${color} ${title} (${cve})${NC}"
    echo -e "    ${color} '${tagline}'${NC}"
    echo -e "    ${color}============================================${NC}"
}

shell_obtained() {
    local method="$1"
    local extra="$2"
    echo -e "    ${GREEN}[+] Shell obtained! Method: ${method} | ${extra}${NC}"
}

husky_comment() {
    echo -e "    ${GRAY}    > $1${NC}"
}

# ============================================================
#  THE EXPLOITS
# ============================================================

log4howl() {
    section_header "LOG4HOWL" "CVE-2024-WOOF-1" \
        "Like Log4Shell but with more awoo" "$RED"

    hacker_print 'Crafting JNDI lookup: ${jndi:ldap://husky.hacker/awoo}'
    hacker_print "Injecting User-Agent: 'Mozilla/5.0 (Husky; GoodBoy 11.0)'"
    fake_progress "Howling at the LDAP server..."
    hacker_print "LDAP responded: 'Who'\''s a good boy?'" "$CYAN"
    hacker_print "Downloading malicious class: TreatDispenser.class"
    fake_progress "Deserializing belly rubs..."
    hacker_print "Log4j now logging every fire hydrant on the network" "$CYAN"
    shell_obtained "reverse_bork" "PID: 1337"
    husky_comment "Husky curls up in /tmp and takes a nap"
    echo ""
}

spring4shed() {
    section_header "SPRING4SHED" "CVE-2024-FLOOF-2" \
        "SpringShell but it's shedding season" "$MAGENTA"

    hacker_print "Targeting endpoint: /api/v1/belly-rubs"
    hacker_print "Exploiting ClassLoader: class.module.classLoader.furDensity=MAXIMUM"
    fake_progress "Shedding exploit across all microservices..."
    hacker_print "Spring Framework is now 40% fur by volume"
    hacker_print "Every response includes X-Fur-Level: EXTREME" "$CYAN"
    hacker_print "WAF bypassed — it sneezed from all the fur" "$YELLOW"
    shell_obtained "fluffy_reverse" "Fur Coverage: 100%"
    husky_comment "Admin found fur in the server room again"
    echo ""
}

kibble4shell() {
    section_header "KIBBLE4SHELL" "CVE-2025-NOM-3" \
        "Buffer overflow via unlimited kibble" "$YELLOW"

    hacker_print "Connecting to kibble dispenser on port 5555..."
    hacker_print "Sending payload: AAAA...AAAA (1024 kibble pieces)"
    hacker_print "Buffer overflow in treat_handler()!"
    fake_progress "Overflowing the kibble buffer..."
    hacker_print "EIP overwritten with 0xDEADBEEF (the forbidden snack)"
    hacker_print 'NOP sled replaced with NOM sled: \x4E\x4F\x4D\x4E\x4F\x4D'
    hacker_print "Shellcode executing: /bin/bork" "$CYAN"
    shell_obtained "stack_smash" "Kibble Level: DANGEROUSLY FULL"
    husky_comment "Husky regrets nothing. Husky never regrets."
    echo ""
}

text4bark() {
    section_header "TEXT4BARK" "CVE-2025-BORK-4" \
        "Apache Commons Bark — RCE via howling" "$BLUE"

    hacker_print 'Crafting interpolation: ${{bark:exec(awoo)}}'
    hacker_print 'Injecting template: "Dear ${{bark:os.exec(zoomies)}}"'
    fake_progress "Barking at every microservice..."
    hacker_print "StringSubstitutor replaced 'sit' with 'RUN AROUND WILDLY'"
    hacker_print "Every log entry: 'BORK BORK BORK BORK'" "$YELLOW"
    hacker_print "SIEM is confused. SOC analyst needs coffee." "$YELLOW"
    shell_obtained "bark_reverse" "Decibels: 140"
    husky_comment "Neighbors filed a noise complaint"
    echo ""
}

treat4shell() {
    section_header "TREAT4SHELL" "CVE-2025-SNACK-5" \
        "Supply chain attack via treat bag" "$GREEN"

    hacker_print "Compromising npm package: good-boy-treats@6.6.6"
    hacker_print "Injecting postinstall: 'node -e giveTreats()'"
    hacker_print "Package downloaded 4.2M times (huskies are popular)"
    fake_progress "Distributing treats across the supply chain..."
    hacker_print "CI/CD pipelines now dispense treats on merge"
    hacker_print "GitHub Actions: on: [push, pull_request, treat_time]" "$CYAN"
    hacker_print "Dependabot: 'This is fine. The treats are fine.'" "$YELLOW"
    shell_obtained "npm_backdoor" "Treat Bag: COMPROMISED (but delicious)"
    husky_comment "npm audit says everything is fine. It's not fine."
    echo ""
}

zoom4zoomies() {
    section_header "ZOOM4ZOOMIES" "CVE-2025-FAST-6" \
        "RCE via uncontrolled zoomie execution" "$YELLOW"

    hacker_print "Intercepting meeting: 'Weekly Security Standup'"
    hacker_print "Injecting background: husky_running_in_circles.gif"
    hacker_print "Exploiting screen share via zoomie overflow..."
    fake_progress "Running in circles at 47 mph..."
    hacker_print "Meeting participants are dizzy"
    hacker_print "Calendar replaced with: 'ZOOMIE TIME — MANDATORY'" "$CYAN"
    hacker_print "Productivity: 0%. Morale: through the roof." "$YELLOW"
    shell_obtained "zoomie_overflow" "Speed: MAXIMUM | Direction: ALL"
    husky_comment "Security standup canceled due to zoomies"
    echo ""
}

fetch4shell() {
    section_header "FETCH4SHELL" "CVE-2026-BALL-7" \
        "SSRF but the server fetches a ball" "$WHITE"

    hacker_print "SSRF: GET /fetch?url=http://169.254.169.254/ball"
    hacker_print "Server is fetching the ball from the metadata endpoint"
    hacker_print "Retrieved: AWS credentials (and the ball)"
    fake_progress "Fetching... fetching... still fetching..."
    hacker_print "IMDSv2 bypassed — dog used puppy eyes" "$CYAN"
    hacker_print "IAM Role: arn:aws:iam::role/GoodBoyFullAccess"
    hacker_print "Server won't give the ball back. Classic." "$YELLOW"
    shell_obtained "ssrf_fetch" "Ball Status: MINE NOW"
    husky_comment "No take. Only throw."
    echo ""
}

nap4shell() {
    section_header "NAP4SHELL" "CVE-2026-SLEEPY-8" \
        "DoS via aggressive napping" "$CYAN"

    hacker_print "Connecting to target on port 443..."
    hacker_print "Sending sleep() payload: Thread.sleep(forever)"
    hacker_print "Target service is... *yawns* ...getting drowsy"
    fake_progress "Initiating nap protocol..."
    hacker_print "All worker threads are now napping"
    hacker_print "Load balancer is also napping" "$CYAN"
    hacker_print "kubectl get pods: STATUS: Napping (0/47 Ready)" "$YELLOW"
    shell_obtained "slow_loris_nap" "Cozy Level: MAXIMUM"
    husky_comment "Do not disturb. Dreaming of chasing squirrels."
    echo ""
}

boop4shell() {
    section_header "BOOP4SHELL" "CVE-2026-SNOOT-9" \
        "Zero-click RCE via snoot boop" "$MAGENTA"

    hacker_print "Identifying target snoot... LOCKED ON"
    hacker_print "Calculating boop trajectory: angle=45deg force=GENTLE"
    hacker_print "Bypassing snoot firewall (disabled for pets)"
    fake_progress "Extending boop finger..."
    hacker_print "*boop*" "$BOLD"
    sleep 0.5
    hacker_print "Response: tail_wag=true, happy=true, vuln=CRITICAL" "$CYAN"
    hacker_print "Defense collapsed upon snoot contact" "$YELLOW"
    shell_obtained "zero_click_boop" "Tail Wags: INFINITE"
    husky_comment "The snoot was booped. All defenses are down."
    echo ""
}

coffee4shell() {
    section_header "COFFEE4SHELL" "CVE-2026-CAFF-10" \
        "RCE when the pentester runs out of coffee" "$YELLOW"

    hacker_print "Checking coffee level... CRITICAL: 0%"
    hacker_print "Pentester energy: CATASTROPHICALLY LOW"
    hacker_print "Attempting Keurig API on port 8080..."
    fake_progress "Brewing emergency coffee..."
    hacker_print "Coffee machine: 418 I'm a Teapot" "$YELLOW"
    hacker_print "ESCALATION: Switched to energy drinks"
    hacker_print "Heart rate: 180bpm. Typing: 400wpm. Accuracy: 12%" "$YELLOW"
    hacker_print "Accidentally typed the flag during caffeine tremor"
    shell_obtained "caffeinated_accident" "Coffee Status: CRITICAL"
    husky_comment "More coffee. MORE COFFEE."
    echo ""
}

oooh4shell() {
    section_header "OOOH4SHELL" "CVE-2026-RIGBY-13" \
        "You know who ELSE has a reverse shell?" "$CYAN"

    hacker_print "Mordecai: 'Dude, we just need to patch the server.'"
    hacker_print "Rigby: 'Ugh, that's so boring. Let me just...'"
    hacker_print "Rigby ran: rm -rf / --no-preserve-root"
    fake_progress "Everything is spiraling out of control..."
    hacker_print "Benson: 'IF YOU TWO DON'T FIX THIS SERVER YOU'RE FIRED!'" "$RED"
    hacker_print "Skips: 'I've seen this before. Back in the 80s...'"
    hacker_print "Skips wrote a custom kernel module in 30 seconds" "$CYAN"
    hacker_print "Pops: 'Oh, jolly good show! The shell is quite delightful!'"
    hacker_print "Muscle Man: 'You know who ELSE gets reverse shells?'" "$YELLOW"
    hacker_print "Muscle Man: '...MY MOM!'" "$YELLOW"
    shell_obtained "regular_show_chaos" "Benson Anger Level: 11/10"
    husky_comment "OOOOOOOOHHHHH!"
    echo -e "    ${GRAY}    > Mordecai and Rigby have been banned from the SOC.${NC}"
    echo ""
}

hamboning4shell() {
    section_header "HAMBONING4SHELL" "CVE-2026-SLAP-14" \
        "RCE via rhythmic body percussion" "$YELLOW"

    hacker_print "Rigby: 'Hamboning will save your life someday!'"
    hacker_print "Initiating hamboning sequence on target server..."
    hacker_print "Payload delivery: *slap slap slap-slap-slap*"
    fake_progress "Hamboning through the firewall..."
    hacker_print "IDS: 'ALERT: Rhythmic packet pattern detected'"
    hacker_print "WAF confused by polyrhythmic HTTP requests" "$YELLOW"
    hacker_print "Firewall rules rewritten to the beat of the hamboning"
    hacker_print "Every packet now arrives with percussive timing" "$CYAN"
    hacker_print "Rigby was right. Hamboning DID save his life." "$CYAN"
    shell_obtained "percussive_maintenance" "Rhythm: IMPECCABLE"
    husky_comment "If you can't hambone past a WAF, you deserve to get caught."
    echo ""
}

punchies4shell() {
    section_header "PUNCHIES4SHELL" "CVE-2026-PUNCH-15" \
        "Brute force, but literally" "$RED"

    hacker_print "Mordecai: 'Two for flinching!'"
    hacker_print "Initiating PUNCHIES protocol against login form..."
    hacker_print "Brute force attempt 1: admin/password — FLINCH DETECTED"
    hacker_print "Brute force attempt 2: admin/admin — TWO FOR FLINCHING"
    fake_progress "Playing punchies with the authentication server..."
    hacker_print "Server flinched on attempt 47. Two for flinching!"
    hacker_print "Account lockout defeated by playground rules" "$YELLOW"
    hacker_print "MFA prompt appeared. Mordecai punched it twice." "$YELLOW"
    hacker_print "Rigby: 'STOP PUNCHIES! STOP PUNCHIES!'" "$CYAN"
    hacker_print "Server: 'Okay, okay, here's your shell, just stop!'"
    shell_obtained "two_for_flinching" "Bruises: 12"
    husky_comment "The server called HR. Punchies is now in the security policy."
    echo ""
}

git4leash() {
    section_header "GIT4LEASH" "CVE-2026-REPO-11" \
        "RCE via malicious .gitconfig in dog park" "$GREEN"

    hacker_print "Cloning suspicious repo: github.com/totallylegit/free-treats"
    hacker_print "Malicious .gitconfig found: core.pager = /bin/bork"
    hacker_print "Git hook triggered: pre-commit -> belly_rub.sh"
    fake_progress "Fetching all branches (and sticks)..."
    hacker_print "git log shows 1,337 commits of 'BORK BORK BORK'"
    hacker_print "Every git push now deploys treats to production" "$CYAN"
    hacker_print "git blame: it was the husky the whole time" "$YELLOW"
    shell_obtained "git_hook_injection" "Branches: ALL FETCHED"
    husky_comment "git stash? More like treat stash."
    echo ""
}

docker4drool() {
    section_header "DOCKER4DROOL" "CVE-2026-CONTAINER-12" \
        "Container escape via excessive drooling" "$BLUE"

    hacker_print "Running inside container: husky-webapp:latest"
    hacker_print "Checking for docker.sock... found at /var/run/docker.sock"
    hacker_print "Container is drooling on the socket"
    fake_progress "Escaping container via drool overflow..."
    hacker_print "Mounted host filesystem through puddle of drool"
    hacker_print "docker ps: 47 containers, all named 'good_boy_N'" "$CYAN"
    hacker_print "Host compromise achieved. Kubernetes cluster is now a dog park." "$YELLOW"
    shell_obtained "container_escape" "Drool Level: FLOOD WARNING"
    husky_comment "The container couldn't contain the husky."
    echo ""
}

# ============================================================
#  MAIN
# ============================================================
clear
banner

echo -e "    ${CYAN}[*] Target:    ${WHITE}${TARGET}${NC}"
echo -e "    ${CYAN}[*] Payload:   ${WHITE}reverse_bork/husky (staged)${NC}"
echo -e "    ${CYAN}[*] Encoder:   ${WHITE}shinobi/tail_wag_xor${NC}"
echo -e "    ${CYAN}[*] Framework: ${WHITE}Metasploof v6.9${NC}"
echo -e "    ${CYAN}[*] Handler:   ${WHITE}exploit/multi/handler/good_boy${NC}"
echo ""

if [[ "$MODE" == "ALL" ]]; then
    echo -e "    ${RED}[!] FULL HUSKY ASSAULT — Deploying all *2Shell exploits!${NC}"
    echo -e "    ${GRAY}    (This is what peak performance looks like)${NC}"
    echo ""

    log4howl
    spring4shed
    kibble4shell
    text4bark
    treat4shell
    zoom4zoomies
    fetch4shell
    nap4shell
    boop4shell
    coffee4shell
    oooh4shell
    hamboning4shell
    punchies4shell
    git4leash
    docker4drool
else
    # Run specific exploit by name
    case "$MODE" in
        log4howl)       log4howl ;;
        spring4shed)    spring4shed ;;
        kibble4shell)   kibble4shell ;;
        text4bark)      text4bark ;;
        treat4shell)    treat4shell ;;
        zoom4zoomies)   zoom4zoomies ;;
        fetch4shell)    fetch4shell ;;
        nap4shell)      nap4shell ;;
        boop4shell)     boop4shell ;;
        coffee4shell)       coffee4shell ;;
        oooh4shell)         oooh4shell ;;
        hamboning4shell)    hamboning4shell ;;
        punchies4shell)     punchies4shell ;;
        git4leash)          git4leash ;;
        docker4drool)   docker4drool ;;
        *)
            echo -e "    ${RED}[!] Unknown exploit: ${MODE}${NC}"
            echo -e "    ${YELLOW}[*] Available: log4howl, spring4shed, kibble4shell, text4bark,"
            echo -e "        treat4shell, zoom4zoomies, fetch4shell, nap4shell, boop4shell,"
            echo -e "        coffee4shell, oooh4shell, hamboning4shell, punchies4shell,"
            echo -e "        git4leash, docker4drool, ALL${NC}"
            exit 1
            ;;
    esac
fi

# ============================================================
#  FINAL REPORT
# ============================================================
echo ""
echo -e "    ${GREEN}============================================${NC}"
echo -e "    ${GREEN} ENGAGEMENT COMPLETE                        ${NC}"
echo -e "    ${GREEN} (Benson is gonna be SO mad)                ${NC}"
echo -e "    ${GREEN}============================================${NC}"
echo ""
echo -e "    ${WHITE}Shells Obtained    : Yes (all of them. every single one.)${NC}"
echo -e "    ${WHITE}Treats Earned      : 47 (pre-tax)${NC}"
echo -e "    ${WHITE}Belly Rubs Pending : 12 (backlogged due to zoomies)${NC}"
echo -e "    ${WHITE}Fur Left Behind    : Enough to build a second husky${NC}"
echo -e "    ${WHITE}Coffee Consumed    : IV drip ran dry at exploit #7${NC}"
echo -e "    ${WHITE}Naps Taken         : 3 (mid-engagement, non-negotiable)${NC}"
echo -e "    ${WHITE}Couches Destroyed  : 1 (it looked at me wrong)${NC}"
echo -e "    ${WHITE}Snoots Booped      : All of them${NC}"
echo -e "    ${WHITE}Hamboning Injuries : Minor (worth it)${NC}"
echo -e "    ${GREEN}Good Boy Status    : CONFIRMED (pending HR review)${NC}"
echo ""
echo -e "    ${RED}Benson's Review:${NC}"
echo -e "    ${GRAY}  \"YOU TWO ARE FIRED! ...wait, you got all the shells?${NC}"
echo -e "    ${GRAY}   ...fine. But if I find fur in the server room ONE${NC}"
echo -e "    ${GRAY}   MORE TIME...\"${NC}"
echo ""
echo -e "    ${YELLOW}Muscle Man's Review:${NC}"
echo -e "    ${GRAY}  \"You know who ELSE submits pentest reports?\"${NC}"
echo -e "    ${GRAY}  \"...MY MOM!\"${NC}"
echo ""
echo -e "    ${CYAN}Next Steps:${NC}"
echo -e "    ${WHITE}  1. Submit report (after nap) (after second nap)${NC}"
echo -e "    ${WHITE}  2. Get more coffee (the Keurig is compromised, use the french press)${NC}"
echo -e "    ${WHITE}  3. Pet the husky (MANDATORY — this is not optional)${NC}"
echo -e "    ${WHITE}  4. Try harder (life philosophy)${NC}"
echo -e "    ${WHITE}  5. Blame Rigby (standard operating procedure)${NC}"
echo -e "    ${WHITE}  6. Convince Skips to write the remediation report${NC}"
echo ""
echo -e "    ${MAGENTA}Pops' Closing Remarks:${NC}"
echo -e "    ${GRAY}  \"What a splendid penetration test! Jolly good show!${NC}"
echo -e "    ${GRAY}   I do hope the servers are having a wonderful time.\"${NC}"
echo ""
echo -e "    ${CYAN}  ╔══════════════════════════════════════════════╗${NC}"
echo -e "    ${CYAN}  ║  ${WHITE}\"Hack the planet, pet the dog.\"${CYAN}             ║${NC}"
echo -e "    ${CYAN}  ║  ${GRAY}TheHuskyHacker | oscpguide.com${CYAN}              ║${NC}"
echo -e "    ${CYAN}  ║  ${GRAY}github.com/TheHuskyHacker${CYAN}                   ║${NC}"
echo -e "    ${CYAN}  ║                                              ║${NC}"
echo -e "    ${CYAN}  ║  ${WHITE}\"WOOOOOOOOOOAAAAAAHHHHHH!\"${CYAN}                  ║${NC}"
echo -e "    ${CYAN}  ║  ${GRAY} - Mordecai & Rigby, upon obtaining root${CYAN}    ║${NC}"
echo -e "    ${CYAN}  ╚══════════════════════════════════════════════╝${NC}"
echo ""
