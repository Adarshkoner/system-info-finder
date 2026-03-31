---Make it executable--

chmod +x sysinfo.sh


---Install dependencies (for location lookup)--

sudo apt update

sudo apt install curl jq -y

----Run the script---

./sysinfo.sh


--Optional: Add to PATH___If you want to run it like a command (sysinfo) from anywhere--

sudo mv sysinfo.sh /usr/local/bin/sysinfo

Now you can just type:      sysinfo

This will give you:

                     Hostname

                     IP address

                     MAC address

                     DNS servers

                     Current location (via IP geolocation)

                     Boot time & uptime

                     Time zone

                     Recent kernel logs
