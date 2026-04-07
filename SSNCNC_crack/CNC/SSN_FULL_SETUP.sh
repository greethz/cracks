#!/bin/bash

####################################################################################################

# SSN CNC Script
# Custom. By Space.

SETUP_MYSQL=true # CHECK OUT LATER
SSN_KEY="$1"

####################################################################################################

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root"
    exit 1
fi

set -e  # Exit on error

# Add/Update IPv6 settings
grep -q "net.ipv6.conf.all.disable_ipv6" /etc/sysctl.conf && \
    sed -i 's/^net.ipv6.conf.all.disable_ipv6.*/net.ipv6.conf.all.disable_ipv6 = 1/' /etc/sysctl.conf || \
    echo 'net.ipv6.conf.all.disable_ipv6 = 1' | tee -a /etc/sysctl.conf

grep -q "net.ipv6.conf.default.disable_ipv6" /etc/sysctl.conf && \
    sed -i 's/^net.ipv6.conf.default.disable_ipv6.*/net.ipv6.conf.default.disable_ipv6 = 1/' /etc/sysctl.conf || \
    echo 'net.ipv6.conf.default.disable_ipv6 = 1' | tee -a /etc/sysctl.conf

grep -q "net.ipv6.conf.lo.disable_ipv6" /etc/sysctl.conf && \
    sed -i 's/^net.ipv6.conf.lo.disable_ipv6.*/net.ipv6.conf.lo.disable_ipv6 = 1/' /etc/sysctl.conf || \
    echo 'net.ipv6.conf.lo.disable_ipv6 = 1' | tee -a /etc/sysctl.conf

sysctl -p

sed -i "/\"ssh_server_config\": *{/,/}/s/\"server_ip_address\": *\"[^\"]*\"/\"server_ip_address\": \"$(ip route get 1.1.1.1 | awk '{print $7}')\"/" /root/CNC/assets/config.json
sed -i "/\"api_access_config\": *{/,/}/s/\"api_ip_address\": *\"[^\"]*\"/\"api_ip_address\": \"$(ip route get 1.1.1.1 | awk '{print $7}')\"/" /root/CNC/assets/config.json
sed -i "s/\"license_key\": *\"[^\"]*\"/\"license_key\": \"$SSN_KEY\"/" /root/CNC/assets/config.json

apt-get update -y && apt-get upgrade -y
apt-get install -y screen jq zip unzip curl \
    mysql-server mysql-client \
    ipset netfilter-persistent iptables-persistent

if [ "$SETUP_MYSQL" = true ]; then
    mysql <<EOF
    CREATE DATABASE XbjJWxA78H4fk5Kg;
    CREATE USER 'pgCjnKE1v1b9LLXF'@'localhost' IDENTIFIED BY 'nY9jDzR?8FF!HSfQ?RikALo1rYD!h4Tjvw';
    GRANT ALL PRIVILEGES ON *.* TO 'pgCjnKE1v1b9LLXF'@'localhost';
    FLUSH PRIVILEGES;
EOF
fi

iptables -A INPUT -p icmp -j DROP
iptables -A OUTPUT -p icmp -j DROP

netfilter-persistent save

chmod 777 /root/CNC/*
chmod 777 /root/*

if ! screen -list | grep -q "\.AUTO"; then
    sudo screen -dmS AUTO /root/CNC/SSN_AUTO.sh
else
    echo "SSN_AUTO is already running."
fi

echo "Setup complete successfully."

rm -- "$0"