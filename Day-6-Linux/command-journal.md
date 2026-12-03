# Day 6 – Linux Networking and Package Management

## 1. Network Interfaces and IP Addresses

| Command | Purpose |
|---|---|
| `ip -br link` | Displays network interfaces and their status. |
| `ip -br address` | Displays IP addresses assigned to interfaces. |
| `ip address show` | Shows detailed network interface information. |
| `ip route` | Displays the routing table. |
| `ip route get 8.8.8.8` | Shows the route selected to reach an IP address. |
| `ip neigh` | Displays neighbouring devices and their MAC addresses. |

### Important Results

- Operating System: Ubuntu 26.04 LTS (WSL)
- Loopback Interface: `lo`
- Main Network Interface: `eth0`
- IPv4 Address: `172.30.174.61`
- MAC Address: `00:15:5d:e2:01:82`
- Default Gateway: `172.30.160.1`

## 2. Network Connectivity – Ping

| Command | Purpose |
|---|---|
| `ping -c 4 127.0.0.1` | Tests communication with the local machine. |
| `GW=$(ip route \| awk '/default/ {print $3; exit}')` | Stores the default gateway in a variable. |
| `echo "$GW"` | Displays the gateway address. |
| `ping -c 4 "$GW"` | Tests connectivity to the gateway. |
| `ping -c 4 8.8.8.8` | Tests connectivity to an external IP address. |
| `ping -c 4 example.com` | Tests connectivity using a domain name. |

### Important Terms

- ICMP – Internet Control Message Protocol.
- TTL – Time To Live.
- Packet loss – Percentage of packets that did not receive replies.
- Round-trip time – Time taken for a request and reply.

## 3. DNS – Domain Name System

| Command | Purpose |
|---|---|
| `cat /etc/hosts` | Displays local hostname mappings. |
| `cat /etc/resolv.conf` | Displays DNS resolver configuration. |
| `getent hosts example.com` | Resolves a hostname using system configuration. |
| `nslookup example.com` | Queries DNS information. |
| `dig example.com A +short` | Displays IPv4 DNS records. |
| `dig example.com NS +short` | Displays name server records. |
| `dig @1.1.1.1 example.com` | Queries Cloudflare's DNS resolver. |

Note: `nslookup` and `dig` may require the `dnsutils` package.

## 4. curl and wget – Web Connectivity

| Command | Purpose |
|---|---|
| `curl https://example.com` | Displays webpage HTML in the terminal. |
| `curl -I https://example.com` | Displays HTTP response headers. |
| `curl -o page.html https://example.com` | Saves webpage content to a file. |
| `curl -v https://example.com -o /dev/null` | Displays detailed connection information. |
| `wget -O page_wget.html https://example.com` | Downloads webpage content into a file. |
| `ls -l page*.html` | Lists downloaded HTML files. |
| `explorer.exe page.html` | Opens the saved webpage in the Windows browser. |

### HTTP Status Codes

- 200 – OK; request successful.
- 301/302 – Redirect.
- 400 – Bad Request.
- 403 – Forbidden.
- 404 – Not Found.
- 500 – Internal Server Error.
- 502 – Bad Gateway.
- 503 – Service Unavailable.

### Error Testing

| Command | Purpose |
|---|---|
| `curl https://nosuchhost.invalid` | Tests DNS resolution failure. |
| `curl --connect-timeout 5 http://10.255.255.1` | Tests connection timeout. |
| `curl -I https://example.com/missing-page` | Checks the response for a missing page. |

## 5. Package Management – APT

APT – Advanced Package Tool.

| Command | Purpose |
|---|---|
| `sudo apt update` | Refreshes package information. |
| `apt list --upgradable` | Lists packages with available upgrades. |
| `apt search tree` | Searches for the tree package. |
| `apt show tree` | Displays package information. |
| `apt policy tree` | Shows installed and available package versions. |

### Important Terms

- Package – Software bundled for installation.
- Package manager – Tool used to install and manage software.
- Repository – Location containing software packages.
- Dependency – Another package required by software.
- `sudo` – Runs a command with elevated privileges.

## 6. Installing and Verifying Packages

| Command | Purpose |
|---|---|
| `sudo apt install tree` | Installs the tree package. |
| `command -v tree` | Displays the executable location. |
| `tree --version` | Displays the installed version. |
| `dpkg -s tree` | Checks package installation details. |
| `dpkg -L tree \| head` | Displays the first few installed package files. |
| `tree -L 1 ~/Linux-Internship` | Displays the project folder structure one level deep. |
| `grep tree /var/log/apt/history.log` | Searches APT installation history. |

### Other Useful Commands

- `dpkg` – Debian package management tool.
- `head` – Displays the beginning of command output.
- `grep` – Searches text for matching patterns.
- `|` – Pipe; sends the output of one command to another.

## 7. Learning Summary

1. Learned how to inspect network interfaces and IP addresses.
2. Understood gateways and routing tables.
3. Practised testing network connectivity using ping.
4. Learned how DNS resolves domain names.
5. Used curl to retrieve webpage content and inspect HTTP responses.
6. Used wget to download webpage content.
7. Understood Linux package management using APT.
8. Installed and verified software packages.

## 8. Practical Completion Record

- [ ] Network interfaces and IP addresses
- [ ] Routing table and gateway
- [ ] Ping connectivity tests
- [ ] DNS lookup exercises
- [ ] curl and wget exercises
- [ ] APT package management
- [ ] Package installation and verification
- [ ] Screenshots saved
- [ ] README.md completed


