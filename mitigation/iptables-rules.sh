#!/bin/bash
# Mitigation commands applied on the victim VM
sudo sysctl -w net.ipv4.tcp_syncookies=1
sudo ufw disable
sudo iptables -F INPUT
sudo iptables -A INPUT -p tcp --dport 80 --syn -m limit --limit 1/s -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 80 --syn -j DROP
