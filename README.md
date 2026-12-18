# Configuring Apache on a Linux VM

Environment: REPLACE (for example Ubuntu 24.04 on WSL or VirtualBox)
Apache version (`apache2 -v`): REPLACE

## What I built
- Apache serving my own `index.html` at `localhost`
- A second site, `site2.local`, using a virtual host

## Commands I ran
The full list with one-line explanations is in [commands.sh](commands.sh).

| Command | What it does |
|---|---|
| `sudo apt install -y apache2` | Installs Apache |
| `systemctl status apache2` | Shows if Apache is running |
| `sudo cp site1/index.html /var/www/html/` | Puts my page in the default web folder |
| `sudo a2ensite site2.conf` | Enables the virtual host |
| `sudo apache2ctl configtest` | Checks the config for errors |
| `sudo systemctl reload apache2` | Applies the new config |
| `curl localhost` | Fetches my page like a browser would |

## Outputs
Paste the real output of each check here (or use screenshots):

`systemctl status apache2`
```
REPLACE
```
`curl localhost`
```
REPLACE
```
`sudo apache2ctl configtest`
```
REPLACE
```
`curl http://site2.local`
```
REPLACE
```

## Problems I faced
REPLACE: the problem and how you fixed it (or "None").

## What I learned
REPLACE: 2 or 3 lines in your own words. For example: what DocumentRoot is, and how a virtual host lets one server host many sites.
