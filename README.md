# Weather VM Project

This project automates a VM to fetch and display the current weather for a chosen city on startup and login.

## Installation

1. Create the configuration file

```
sudo nano /etc/default/weather
```
Example:
```
CITY=Timisoara
```
2. Create the script file
```
sudo cp weather.sh /usr/local/sbin/weather.sh
```
3. Make it executable
```
sudo chmod +x /usr/local/sbin/weather.sh
```
4. Verify the content with the command
```
cat /etc/motd
```
5. Set up the Systemd Service
```
sudo cp weather.service /etc/systemd/system/weather.service
```
6. Reload the `systemd` manager to recognize the new service
```
sudo systemctl daemon-reload
```
7. Enable the service to run at boot
```
sudo systemctl enable weather.service
```
8. Run it manually for the first time
```
sudo systemctl start weather.service
```
## Verification
1. Check the MOTD
```
cat /etc/motd
```
2. Check the service status
```
systemctl status weather.service
```
### Logging
```
cat /var/log/weather.log
```
