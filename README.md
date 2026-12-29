# Defensive Bash Scripting on Kali Linux
![Bash](https://img.shields.io/badge/Bash-4EAA25?style=flat&logo=gnubash&logoColor=white)
![Kali Linux](https://img.shields.io/badge/Kali_Linux-557C94?style=flat&logo=kalilinux&logoColor=white)
![Focus](https://img.shields.io/badge/Focus-Defensive_Security-blue?style=flat)
**Peter Nnenyelike** · MSc Cybersecurity, University of Hertfordshire · Cyber Operations module (Labs 3 and 4)
 
[peterstech.net](https://peterstech.net) · [github.com/PeterOnyeka](https://github.com/PeterOnyeka)
 
These are the Bash scripting labs of my Cyber Operations module, done on a Kali Linux VM. I built each security script, attacked it with simulated attacks, and improved the ones that failed.
 
> **Headline result:** under a rapid attack, the lab's file-integrity monitor missed a website defacement. My re-engineered version detected and logged every event.
 
---
 
## Contents
 
- [Lab environment](#lab-environment)
- [Tools and what I used them for](#tools-and-what-i-used-them-for)
- [Highlights](#highlights)
- [Lab 3: Bash foundations](#lab-3-bash-foundations)
- [Lab 3: text processing and control flow](#lab-3-text-processing-and-control-flow)
- [Cyber exercise 1: brute-force detection in the logs](#cyber-exercise-1-brute-force-detection-in-the-logs)
- [Cyber exercise 2: automated backup, then securing it](#cyber-exercise-2-automated-backup-then-securing-it)
- [Cyber exercise 3: intrusion detection, tested and re-engineered](#cyber-exercise-3-intrusion-detection-tested-and-re-engineered)
- [Lab 4: variables and debugging](#lab-4-variables-and-debugging)
- [Key takeaways](#key-takeaways)
- [Running the scripts](#running-the-scripts)
- [Repository layout](#repository-layout)
- [Author](#author)
- [Disclaimer](#disclaimer)
 
---
 
## Lab environment
 
| Component | Detail |
| --- | --- |
| Defender | Kali Linux (UH CSC Kali VDI) in VMware Workstation, IP 192.168.220.135 |
| "Attacker" | Windows 10 VM on the same VMware NAT network, IP 192.168.220.132 |
| Shells | `zsh` for the interactive terminal, `bash` for all scripts |
| Logging | `rsyslog` writing authentication events to `/var/log/auth.log` |
 
## Tools and what I used them for
 
| Tool | Purpose in this project |
| --- | --- |
| `bash` | Writing and running every script |
| `nano` | Creating and editing the scripts and test log files |
| `grep` | Finding attack evidence in logs, such as `Failed password` lines from one IP |
| `sed` | Editing text automatically, then checking the changes with `diff` |
| `tr` | Tidying text (case, spaces, repeated characters) before comparing or counting it |
| `awk` | Picking out the useful columns of a log line, such as the time and event |
| `tar` | Creating, checking and restoring the compressed backup of `/etc` and `/var/log` |
| `inotifywait` | Watching folders and raising an alert the moment a file changes |
| `rsyslog` | Recording login events in `/var/log/auth.log`, so my scripts had real evidence to analyse |
 
**Approach for every script:** build it, run it, try to break it, then fix what broke.
 
---
 
## Highlights
 
| Problem I found by testing | Fix I applied | Evidence |
| --- | --- | --- |
| Intrusion monitor missed the defacement of `index.html` in a rapid attack | Rebuilt it with `inotifywait -m` (continuous monitoring) | [Fig 23](screenshots/fig23-3.png) vs [Fig 25](screenshots/fig25-2.png) |
| Intrusion log said "something happened", but not what or to which file | Each alert now records the timestamp, event and file path | [Fig 24](screenshots/fig24-3.png) |
| Backup archive containing `/etc/shadow` was readable by every user | `chmod 600`, now built into the script | [Fig 21](screenshots/fig21-1.png) |
| Script reported success (`exit` status 0) when its log file was missing | `exit 1`, so callers can see the failure | [Fig 28](screenshots/fig28-2.png), [Fig 29](screenshots/fig29-2.png) |
| A "safety check" in the lab script could never run (dead code) | Rewrote it to read and validate the environment variable | [Fig 31](screenshots/fig31-2.png), [Fig 32](screenshots/fig32-1.png) |
| `grep root` matched `nm-openvpn` (`chroot` in its path), a false positive | Anchored the pattern: `^root` | [Fig 6](screenshots/fig06-1.png) |
 
---
 
## Lab 3: Bash foundations
 
| Fig | Topic | What I did and learned |
| --- | --- | --- |
| [1](screenshots/fig01-1.png) | Redirection | Script `a` appends input to a file with `>>`; `date >b` showed that `>` overwrites. Scripts must append to logs, not wipe them. |
| [2](screenshots/fig02-1.png) | Arrays | Read `23 24 25` into an array with `read -a`. The count was `0` because I'd typed `array` instead of `array1`. After the fix it was `3`: bash silently treats misspelt variables as empty. |
| [3](screenshots/fig03-1.png) | `source` | Loaded shared settings (`x=1`, `y=2`) from file `s` into another script. |
| [4](screenshots/fig04-1.png) | Functions | `./f` ran in a child process, so its function vanished. `source f` kept it in my shell; `type` and `declare -f` confirmed it. |
| [5](screenshots/fig05-1.png) | Overriding functions | In zsh, `unset -f` removes a function. A later definition with the same name replaces the earlier one, the same trick a tampered `~/.bashrc` can use to hijack commands. |
 
## Lab 3: text processing and control flow
 
| Fig | Topic | What I did and learned |
| --- | --- | --- |
| [6](screenshots/fig06-1.png) | `grep` | Searched `/etc/passwd`; found and fixed a false positive with the `^` anchor. |
| [7](screenshots/fig07-1.png) | `sed` + `diff` | `sed '/root/,+3d'` deleted a block at **every** match; `diff` revealed it (`1,4d0`, `53,56d48`). Verify bulk edits before trusting them. |
| [8](screenshots/fig08-1.png) | `tr` | Changed case, deleted spaces, squeezed repeats, split words: normalising log text. |
| [9](screenshots/fig09-1.png) | `awk` | Selected fields (`$1`) and rewrote fields in whole lines (`$0`), later used on `auth.log`. |
| [10](screenshots/fig10-1.png) | String comparison | `[ "$VAR1" = "$VAR2" ]`, tested both outcomes. |
| [11](screenshots/fig11-1.png) | Wildcard match | `[[ $VAR == *"Linux"* ]]` checks whether a string contains a word, the basis of the Lab 4 log checks. |
| [12](screenshots/fig12-1.png) | `for` loops | A list, a range, a stepped range and a C-style counter. |
| [13](screenshots/fig13-1.png) | Account audit | Looped over every user in `/etc/passwd`; `break` stops as soon as the target is found. |
| [14](screenshots/fig14-1.png) | Script inventory | Flagged every file in my home folder that starts with `#!/bin/bash`. |
| [15](screenshots/fig15-1.png) | `while` loop | A countdown from 5 to 0 with a half-second pause. |
 
---
 
## Cyber exercise 1: brute-force detection in the logs
 
1. **First attempt ([Fig 16](screenshots/fig16-1.png)):** searched `auth.log` for my Windows VM's IP and got no output. A `ping` isn't a login event, so it's never written to `auth.log`.
2. **Real evidence ([Fig 17](screenshots/fig17-1.png)):** started SSH and made failed logins from Windows. The log then recorded an invalid user, three `Failed password` lines and a dropped connection.
3. **Improved script ([Fig 18](screenshots/fig18-2.png)):** filters to SSH events only and adds a failure count. I stopped the SSH server afterwards.
 
```bash
#!/bin/bash
LOG_FILE="/var/log/auth.log"
SUSPICIOUS_IP="192.168.220.132"
grep "$SUSPICIOUS_IP" "$LOG_FILE" | grep "sshd" | awk '{print $1, $3, $4, $5, $6, $7, $8}'
echo "Failed logins from $SUSPICIOUS_IP: $(grep "$SUSPICIOUS_IP" "$LOG_FILE" | grep -c "Failed password")"
```
 
Output: `Failed logins from 192.168.220.132: 3`
 
---
 
## Cyber exercise 2: automated backup, then securing it
 
- **Backup ([Fig 19](screenshots/fig19-2.png)):** archives `/etc` and `/var/log` into `/backup`, with a timestamp in the file name so no backup overwrites another (18 MB). The archive was created as `-rw-r--r--`, readable by everyone.
- **Restore test ([Fig 20](screenshots/fig20-1.png)):** listed the archive, then restored `etc/hostname` and got `CSC-KALI`. A backup only counts once a restore has been proven.
- **Securing it ([Fig 21](screenshots/fig21-1.png)):** the archive holds `/etc/shadow` (password hashes), so I restricted it to root. A normal user now gets `Permission denied`.
 
```bash
#!/bin/bash
BACKUP_DIR="/backup"
DATE=$(date +"%Y%m%d%H%M")
tar -czf "$BACKUP_DIR/backup_$DATE.tar.gz" /etc /var/log
chmod 600 "$BACKUP_DIR/backup_$DATE.tar.gz"   # my addition: root-only
```
 
---
 
## Cyber exercise 3: intrusion detection, tested and re-engineered
 
**The lab's approach** runs `inotifywait` in a `while true` loop. It exits after each event, then re-arms.
 
- On `/etc` ([Fig 22](screenshots/fig22-1.png)), renaming a file reported `MOVED_FROM` but **missed `MOVED_TO`**, because it happened while the monitor was re-arming.
- On the web root `/var/www/html` ([Fig 23](screenshots/fig23-1.png)), I ran a rapid attack: upload a web shell, deface `index.html`, delete the shell. **The defacement was missed**, and the log held two identical lines that named no file.
 
**My version** uses continuous monitoring and structured, protected logging ([Fig 24](screenshots/fig24-1.png)):
 
```bash
#!/bin/bash
WATCH_DIR="/var/www/html"
LOG_FILE="/var/log/intrusion.log"
 
touch "$LOG_FILE"
chmod 600 "$LOG_FILE"
 
log_intrusion() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}
 
echo "Monitoring $WATCH_DIR ... press Ctrl+C to stop"
 
inotifywait -m -r -q -e modify,create,delete,move "$WATCH_DIR" |
while read -r path event file; do
    alert="$event on ${path}${file}"
    echo "ALERT: $alert"
    log_intrusion "$alert"
done
```
 
**Same rapid attack, both monitors:**
 
| Attack step | Lab monitor | My monitor |
| --- | --- | --- |
| Web shell created (`shell.php`) | Detected | Detected: `CREATE` |
| Website defaced (`index.html`) | **Missed** | Detected: `MODIFY` |
| Web shell deleted | Detected | Detected: `DELETE` |
| Log records event, file and time | No | Yes |
 
Evidence: [Fig 25](screenshots/fig25-2.png). Remaining limit: it alerts on legitimate changes too, so in production it would need an allow-list or a baseline.
 
---
 
## Lab 4: variables and debugging
 
| Fig | Script | Finding |
| --- | --- | --- |
| [26](screenshots/fig26-1.png), [27](screenshots/fig27-1.png) | Failed-login counter | Counted 4, then 7 with more data. Repurposed it to count successful logins, and renamed its label so the output isn't misleading. |
| [28](screenshots/fig28-1.png), [29](screenshots/fig29-1.png) | Reading the log from a file | Counted 15 failures. **Flaw:** a missing log file returned status `0` (success). **Fix:** `exit 1`. |
| [30](screenshots/fig30-1.png) | IP blocklist check | Nested loops flagged the malicious IPs correctly. **Weakness:** a repeated IP caused duplicate alerts, a source of SOC alert fatigue. |
| [31](screenshots/fig31-1.png), [32](screenshots/fig32-1.png) | Environment variables | **Dead code:** the check promised in the comments could never run. **Fix:** read `DIRECTORY_PATH` and reject empty values (`-z`) and non-directories (`! -d`). |
| [33](screenshots/fig33-1.png) | `set -x` tracing | Showed the variable values used, how quoting preserves spaces, and that errors go to stderr. **Caution:** tracing reveals secrets, so never leave it on in scripts that handle passwords. |
| [34](screenshots/fig34-1.png) | `set -e` | Stopped at the first failure and passed on `ls`'s exit code `2`. |
 
---
 
## Key takeaways
 
- **Test scripts the way an attacker would.** The lab monitor looked correct until a rapid attack exposed its gap.
- **Fail closed and report failure honestly:** secure defaults, `exit 1`, `set -e`.
- **Validate every input**, whether a user types it or it arrives as an environment variable.
- **Protect what the script produces:** backups and logs root-only, passwords never echoed.
 
## Running the scripts
 
Tested on Kali Linux. The monitors need `inotify-tools`, and log analysis needs `rsyslog` so that `/var/log/auth.log` exists.
 
```bash
sudo apt install inotify-tools rsyslog
git clone https://github.com/peteronyeka/Defensive-Bash-Scripting-on-Kali-Linux.git
cd Defensive-Bash-Scripting-on-Kali-Linux
chmod +x scripts/*/*.sh
 
sudo ./scripts/lab3-cyber/webmonitor2.sh     # in a second terminal: sudo touch /var/www/html/test.html
```
 
| Script | What it does | Needs `sudo` |
| --- | --- | --- |
| [`loganalysis.sh`](scripts/lab3-cyber/loganalysis.sh) | SSH events and failed-login count for one suspicious IP | Yes |
| [`backup.sh`](scripts/lab3-cyber/backup.sh) | Timestamped, root-only backup of `/etc` and `/var/log` (run `sudo mkdir /backup` first) | Yes |
| [`intrusion.sh`](scripts/lab3-cyber/intrusion.sh) | Lab file monitor on `/etc`, kept for comparison | Yes |
| [`webmonitor.sh`](scripts/lab3-cyber/webmonitor.sh) | Lab web-root monitor, kept for comparison | Yes |
| [`intrusion2.sh`](scripts/lab3-cyber/intrusion2.sh) | **My improved monitor** for `/etc` | Yes |
| [`webmonitor2.sh`](scripts/lab3-cyber/webmonitor2.sh) | **My improved monitor** for `/var/www/html` | Yes |
| [`script1.sh`](scripts/lab4/script1.sh) | Failed-login counter on sample data | No |
| [`script2.sh`](scripts/lab4/script2.sh) | Counter that reads `~/Desktop/Security.log` (sample in [`samples/`](samples/Security.log)), with the `exit 1` fix | No |
| [`script3.sh`](scripts/lab4/script3.sh) | IP blocklist check | No |
| [`script5.sh`](scripts/lab4/script5.sh) / [`script5_fixed.sh`](scripts/lab4/script5_fixed.sh) | Dead-code flaw, then the validated fix | No |
| [`script6.sh`](scripts/lab4/script6.sh) / [`script7.sh`](scripts/lab4/script7.sh) | Debugging with `set -x`, and stopping on error with `set -e` | No |
 
The Lab 3 practice scripts (`f`, `g`, `m`, `edit1`, `code1` to `code6`) are in [`scripts/lab3/`](scripts/lab3/).
 
## Repository layout
 
```
.
├── README.md
├── Defensive_bash_scripting.docx   # full report: every figure with explanations
├── scripts/
│   ├── lab3/                       # Bash foundations, text processing, loops
│   ├── lab3-cyber/                 # log analysis, backup, intrusion monitors
│   └── lab4/                       # variables and debugging
├── samples/
│   └── Security.log                # test data for script2.sh
└── screenshots/                    # figNN-M.png = figure NN, screenshot M (original, uncropped)
```
 
## Author

**Peter Nnenyelike** · MSc Cybersecurity (in progress, on track for Distinction) · MSc Computer Science · BSc Computer Science

[![Portfolio](https://img.shields.io/badge/Portfolio-peterstech.net-0A66C2?style=for-the-badge&logo=googlechrome&logoColor=white)](https://peterstech.net)
[![GitHub](https://img.shields.io/badge/GitHub-peteronyeka-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/peteronyeka)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Peter_Nnenyelike-0A66C2?style=for-the-badge)](https://www.linkedin.com/in/peter-nnenyelike-4061361a8/)

### Certifications

**CompTIA**

[![CompTIA CySA+](https://img.shields.io/badge/CompTIA-CySA%2B-C8202F?style=for-the-badge)](https://www.credly.com/badges/72b887a5-c982-4db0-a0ef-b8b1fc4d6b34)
[![CompTIA Security+](https://img.shields.io/badge/CompTIA-Security%2B-C8202F?style=for-the-badge)](https://www.credly.com/badges/6d7ed162-2771-4b3c-9045-5e52d06c084a)
[![CompTIA Network+](https://img.shields.io/badge/CompTIA-Network%2B-C8202F?style=for-the-badge)](https://www.credly.com/badges/f4c164d8-d76d-4258-a602-8d4b49615e25)
[![CompTIA A+](https://img.shields.io/badge/CompTIA-A%2B-C8202F?style=for-the-badge)](https://www.credly.com/badges/28e81fbd-8d5a-43a0-b270-9008906f215e)

**CompTIA stackable certifications**

[![CompTIA CSAP](https://img.shields.io/badge/CSAP-Security_Analytics_Professional-58595B?style=for-the-badge)](https://www.credly.com/badges/b7cec15b-e37f-4d3d-8a11-f171643cd1be)
[![CompTIA CSIS](https://img.shields.io/badge/CSIS-Secure_Infrastructure_Specialist-58595B?style=for-the-badge)](https://www.credly.com/badges/19bfb906-5118-43f9-a079-0f573af7f70b)
[![CompTIA CIOS](https://img.shields.io/badge/CIOS-IT_Operations_Specialist-58595B?style=for-the-badge)](https://www.credly.com/badges/f50c8f8a-e9f2-401a-807d-56f7c6ef1e92)

**Google**

[![Google Cybersecurity Professional Certificate](https://img.shields.io/badge/Google-Cybersecurity_Professional_Certificate-4285F4?style=for-the-badge&logo=google&logoColor=white)](https://www.credly.com/badges/631779fd-2787-42aa-a5d5-505cfe86977e)

**Cisco Networking Academy**

[![Cisco Introduction to Cybersecurity](https://img.shields.io/badge/Cisco-Introduction_to_Cybersecurity-1BA0D7?style=for-the-badge&logo=cisco&logoColor=white)](https://www.credly.com/badges/f28d4b78-66fb-4dda-9051-8826fe94e48b)
[![Cisco Networking Devices and Initial Configuration](https://img.shields.io/badge/Cisco-Networking_Devices_and_Initial_Configuration-1BA0D7?style=for-the-badge&logo=cisco&logoColor=white)](https://www.credly.com/badges/4eb4ef3c-4a59-4d22-b002-597666e4ab68)

*Click any badge to verify it on Credly.*
 
## Disclaimer
All testing took place on isolated virtual machines that I control, for coursework. The attack simulations (failed SSH logins, file tampering) are for learning only. Don't run them against systems you don't own or have permission to test.
 
