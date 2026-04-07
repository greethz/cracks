# SSN CNC Tutorial

Thank you for your trust in SSN, you will not regret it.

The current SSN version is `299`, prepared on `November 16, 2025`.

# Suggested Minimum Server Specifications and Details:

Operating System: `Ubuntu 24.04`
RAM: `1 GB`
CPU: `1 core` @ `1 GHz`
Storage: `3 GB`

*Step #1*
# Upload the "CNC" folder that you received in the "SSNCNC.zip" onto your server.
## https://ibb.co/WWgNgcX0 -> https://ibb.co/wN5TD8fH -> https://ibb.co/cVyQ0nb

*Step #2*
# Do the following:
Open the "CNC/assets/config.json" file:
	Replace line 2 with your license key.
	Replace line 4 and 25 with your server IP address.

If your SSN directory is not "/root/CNC":
	Open the "SSN_AUTO.sh" file:
		Replace line 14 with your SSN directory.

Enable SSN Telegram backup logs in lines 10-12 in the "SSN_AUTO.sh" file.
## If you need assistance, check out: *General Info #4*

*Step #2.5*
### If you are using 100up, do the following: https://ibb.co/0thKKbg

*Step #3*
# Run the following command:
sudo sysctl -w net.ipv6.conf.all.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.default.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.lo.disable_ipv6=1;sudo apt-get update -y && sudo apt-get upgrade -y && sudo apt-get install screen jq zip unzip curl mysql-server mysql-client -y
## What it should look like: https://ibb.co/vt6Y3GM

*Step #4*
# Run the following 6 commands:
sudo mysql
CREATE DATABASE XbjJWxA78H4fk5Kg;
CREATE USER 'pgCjnKE1v1b9LLXF'@'localhost' IDENTIFIED BY 'nY9jDzR?8FF!HSfQ?RikALo1rYD!h4Tjvw';
GRANT ALL PRIVILEGES ON * . * TO 'pgCjnKE1v1b9LLXF'@'localhost';
FLUSH PRIVILEGES;
exit
## What it should look like: https://ibb.co/JHShZq6

*Step #5*
# Navigate into the directory that the "assets" folder (By default: cd CNC) and run:
cd CNC
chmod 777 *
## What it should look like: https://ibb.co/3hxRcBW

*Step #6*
# Run the following command:
./SSN
## What it should look like: https://ibb.co/DR0w7Xs

*Step #7*
# Do the following:
	Press keys: CTRL + C
## What it should look like: https://ibb.co/NNr3sNB

*Step #8*
# Run the following command:
screen -dmS AUTO ./SSN_AUTO.sh
## What it should look like: https://ibb.co/9yLSSNF

*Step #9*
# Run the following command:
screen -r SSN
## What it should look like: https://ibb.co/DV3wD5d

*Step #9.5*
### Only if you see "There is no screen to be resumed matching SSN." when doing Step #9, run the following command:
./SSN
### This will show you the issue. To fix the issue, check out: *General Info #4*

*Step #10*
# Do the following:
	Press keys: CTRL + A + D
## What it should look like: https://ibb.co/wRgP68g

*You are done setting up and screening SSN!*



*General Info #1*
# To stop SSN CNC run the following command:
pkill screen
## What it should look like: https://ibb.co/j9YMb2S0

*General Info #2*
# How to login to SSN CNC

1. Screen SSN_AUTO.sh
2. Open KiTTY or PuTTY or Termius.
3. On the main page:
   1. Set the host field to your server IP.
   2. Set the port field to the port in: assets/system_logs/_SSN_PORT_.info
   3. Set the connection type to `SSH`.
   4. Click connect.
   5. Your login credentials are in: assets/system_logs/_GENERATED_ROOT_LOGIN_.info

*General Info #3*
# To disable IPv6 run the command below:
sudo sysctl -w net.ipv6.conf.all.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.default.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.lo.disable_ipv6=1
## What it should look like: https://ibb.co/RTMysvCh

*General Info #4*
# Take a look at the "__EXTRA_INFORMATION__" folder for the official SSN customization guide and additional resources. (This includes text and video tutorials.)



# IGNORE THIS IF YOU ARE NOT AN SSN PRO:


sudo sysctl -w net.ipv6.conf.all.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.default.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.lo.disable_ipv6=1;sudo apt-get update -y && sudo apt-get upgrade -y && sudo apt-get install screen jq zip unzip curl mysql-server mysql-client -y

sudo mysql
CREATE DATABASE XbjJWxA78H4fk5Kg;
CREATE USER 'pgCjnKE1v1b9LLXF'@'localhost' IDENTIFIED BY 'nY9jDzR?8FF!HSfQ?RikALo1rYD!h4Tjvw';
GRANT ALL PRIVILEGES ON * . * TO 'pgCjnKE1v1b9LLXF'@'localhost';
FLUSH PRIVILEGES;
exit
cd CNC;chmod 777 *
./SSN
screen -dmS AUTO ./SSN_AUTO.sh


# WANT TO RESTORE YOUR DATABASE FROM A BACKUP?

sudo sysctl -w net.ipv6.conf.all.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.default.disable_ipv6=1;sudo sysctl -w net.ipv6.conf.lo.disable_ipv6=1;sudo apt-get update -y && sudo apt-get upgrade -y && sudo apt-get install screen jq zip unzip curl mysql-server mysql-client -y

sudo mysql
CREATE DATABASE XbjJWxA78H4fk5Kg;
CREATE USER 'pgCjnKE1v1b9LLXF'@'localhost' IDENTIFIED BY 'nY9jDzR?8FF!HSfQ?RikALo1rYD!h4Tjvw';
GRANT ALL PRIVILEGES ON * . * TO 'pgCjnKE1v1b9LLXF'@'localhost';
FLUSH PRIVILEGES;
use XbjJWxA78H4fk5Kg;
source /root/CNC/assets/system_logs/DATABASE.sql;
exit
cd CNC;chmod 777 *
./SSN
screen -dmS AUTO ./SSN_AUTO.sh

# TOLD TO RUN SSN AUTO? RUN THE FOLLOWING COMMAND:

pkill screen;cd /root/CNC;screen -dmS AUTO ./SSN_AUTO.sh;sleep 3;screen -ls