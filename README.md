# DoS Attack Simulation — Cybersecurity & Ethical Hacking Project

Simulation of Denial-of-Service attacks (SYN Flood, UDP Flood, Slowloris)
in an isolated VirtualBox lab, with monitoring, mitigation, and reporting.

## ⚠️ Scope & Ethics
All testing was performed exclusively against a victim VM owned and
controlled by the author, on an isolated VirtualBox Internal Network
with no route to the internet. No public or third-party system was
targeted at any point.

## Folder structure
- `attacker/` — automation scripts run from the Kali attacker VM
- `victim/` — test webpage hosted on the victim VM
- `mitigation/` — iptables/sysctl commands used for defense
- `reports/` — real test output (HTML/CSV reports, logs)

## Tools used
- hping3 — SYN Flood & UDP Flood
- slowhttptest — Slowloris
- iptables / sysctl — mitigation
- Wireshark, htop, netstat — monitoring

## How to run
See `attacker/dos_attack.sh` — requires zenity, hping3, slowhttptest,
curl installed on Kali Linux.
