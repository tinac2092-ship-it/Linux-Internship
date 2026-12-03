# Day 6 – Linux Networking and Package Management

## Objective

Learn how Linux connects to networks, checks connectivity, resolves domain names, transfers web content, and manages software packages.

---

## Hour 1: Network Interfaces, IP Addresses and Routes

### 1. What is a Network Interface?

A network interface is a connection through which a computer communicates with a network.

Examples:
- `lo` – Loopback interface; allows a computer to communicate with itself.
- `eth0` – Main network interface in my WSL Ubuntu environment.

### 2. What is an IP Address?

IP stands for Internet Protocol.

An IP address identifies a device or network interface so that data can reach the correct destination.

Types:
- IPv4 – Example: `192.168.1.10`
- IPv6 – A newer address format with a larger address space.

### 3. What is a MAC Address?

MAC stands for Media Access Control.

It is a hardware-level address associated with a network interface.

### 4. What is a Gateway?

A gateway connects one network to another. The default gateway is normally used when sending traffic outside the local network.

### 5. What is Routing?

Routing determines the path network packets should take to reach their destination.

### Commands Practised

| Command | Purpose |
|---|---|
| `ip -br link` | Displays network interfaces and their status. |
| `ip -br address` | Displays interfaces and their IP addresses. |
| `ip address show` | Displays detailed interface information. |
| `ip route` | Displays the routing table. |
| `ip route get 8.8.8.8` | Shows the route selected for a destination. |
| `ip neigh` | Displays neighbouring devices and their MAC addresses. |

### My Network Results

- Operating System: Ubuntu 26.04 LTS (WSL)
- Loopback Interface: `lo`
- Main Network Interface: `eth0`
- IPv4 Address: `172.30.174.61`
- MAC Address: `00:15:5d:e2:01:82`
- Default Gateway: `172.30.160.1`
- Interface Status: UP

### Important Terms

- `UP` – Interface is enabled.
- `LOWER_UP` – The network link is operational.
- `STALE` – Neighbour information exists but has not been recently confirmed.
- `127.0.0.1` – IPv4 loopback address.
- `::1` – IPv6 loopback address.
- `/20` – Network prefix length indicating the network portion of an IP address.

Result: Inspected network interfaces, IP addresses, routes and neighbouring devices.

---

## Hour 2: Network Connectivity Using Ping

### What is Ping?

`ping` checks whether another device or destination can be reached over a network.

It uses ICMP (Internet Control Message Protocol) echo request and echo reply messages.

### Commands

```bash
ping -c 4 127.0.0.1
```
Checks communication with the local machine.

```bash
GW=$(ip route | awk '/default/ {print $3; exit}')
```
Stores the default gateway address in a variable named `GW`.

```bash
echo "$GW"
```
Displays the gateway address.

```bash
ping -c 4 "$GW"
```
Checks connectivity to the default gateway.

```bash
ping -c 4 8.8.8.8
```
Checks connectivity to Google's public DNS server using its IP address.

```bash
ping -c 4 example.com
```
Checks connectivity using a domain name. This also requires DNS resolution.

### Understanding Ping Output

- `64 bytes` – Size of the received reply.
- `icmp_seq` – Sequence number of the request.
- `ttl` – Time To Live; limits how long a packet can travel.
- `time` – Round-trip response time in milliseconds.
- `packet loss` – Percentage of packets that did not receive replies.

### Common Problems

- `Destination Host Unreachable` – The destination cannot currently be reached.
- `Name or service not known` – DNS resolution may have failed.
- `100% packet loss` – No replies were received; ping may be blocked or connectivity may be unavailable.

Result: Practise checking local, gateway and external network connectivity.

---

## Hour 3: DNS, curl and wget

### 1. What is DNS?

DNS stands for Domain Name System.

It translates human-readable domain names into IP addresses.

Example:

`example.com` → IP address

Without DNS, we would need to remember IP addresses instead of website names.

### DNS Commands

```bash
cat /etc/hosts
```
Displays locally configured hostname-to-IP mappings.

```bash
cat /etc/resolv.conf
```
Displays DNS resolver configuration.

```bash
getent hosts example.com
```
Looks up the IP address associated with a hostname using the system's configured name-resolution sources.

```bash
nslookup example.com
```
Queries DNS information for a domain.

```bash
dig example.com A +short
```
Displays the IPv4 address records for a domain.

```bash
dig example.com NS +short
```
Displays the domain's name server records.

```bash
dig @1.1.1.1 example.com
```
Queries Cloudflare's public DNS resolver.

Note: `nslookup` and `dig` may require the `dnsutils` package.

### 2. What is curl?

`curl` stands for Client URL.

It transfers data from or to a URL. It is commonly used to test websites and APIs.

```bash
curl https://example.com
```
Displays the webpage's HTML content in the terminal.

```bash
curl -I https://example.com
```
Displays HTTP response headers only.

```bash
curl -o page.html https://example.com
```
Downloads the webpage content into `page.html`.

```bash
curl -v https://example.com -o /dev/null
```
Displays detailed connection information while discarding the response body.

### 3. What is wget?

`wget` stands for Web Get.

It downloads files and web content from the internet.

```bash
wget -O page_wget.html https://example.com
```
Downloads the webpage and saves it as `page_wget.html`.

```bash
ls -l page*.html
```
Lists the downloaded HTML files.

### View the Downloaded Webpage

From WSL, run:

```bash
explorer.exe page.html
```

This opens the saved HTML file in your default Windows browser.

### curl vs wget

| curl | wget |
|---|---|
| Transfers data using URLs. | Primarily downloads files. |
| Commonly used for APIs and HTTP testing. | Commonly used for downloading files. |
| Displays response content in the terminal by default. | Saves downloaded content to a file by default. |

### Understanding HTTP Status Codes

HTTP stands for Hypertext Transfer Protocol.

- `200 OK` – Request successful.
- `301/302` – Redirect.
- `400` – Bad Request.
- `403` – Forbidden.
- `404` – Not Found.
- `500` – Internal Server Error.
- `502` – Bad Gateway.
- `503` – Service Unavailable.

### Testing Common Errors

```bash
curl https://nosuchhost.invalid
```
Tests a hostname resolution failure.

```bash
curl --connect-timeout 5 http://10.255.255.1
```
Tests a connection timeout.

```bash
curl -I https://example.com/missing-page
```
Checks the HTTP response for a missing page.

Result: Understand how DNS resolves domain names and how curl and wget retrieve web content.

---

## Hour 4: Linux Package Management

### 1. What is a Package?

A package is a software application or collection of files bundled for installation.

Examples: `tree`, `curl`, `git` and `jq`.

### 2. What is a Package Manager?

A package manager installs, updates, removes and manages software on a Linux system.

Ubuntu uses APT.

APT stands for Advanced Package Tool.

### 3. Important Terms

- Repository – A location containing software packages.
- Package Index – A list of available packages and their information.
- Dependency – Another package required for software to work.
- Installation – Adding software to the system.
- Update – Refreshing the available package information.
- Upgrade – Installing newer versions of packages.

### APT Commands

```bash
sudo apt update
```
Refreshes the local package index from configured repositories.

```bash
apt list --upgradable
```
Lists packages that have available upgrades.

```bash
apt search tree
```
Searches for a package named tree.

```bash
apt show tree
```
Displays package information.

```bash
apt policy tree
```
Shows installed and available package versions.

Important: `apt update` refreshes package information. It does not upgrade installed software.

---

## Hour 5: Installing and Verifying a Package

### Install tree

`tree` displays files and directories in a tree-like structure.

```bash
sudo apt install tree
```
Installs the tree package.

### Verify Installation

```bash
command -v tree
```
Displays the executable location if installed.

```bash
tree --version
```
Displays the installed version.

```bash
dpkg -s tree
```
Displays package installation information.

```bash
dpkg -L tree | head
```
Displays the first few files installed by the package.

### Practise Using tree

```bash
tree -L 1 ~/Linux-Internship
```

Displays the project folder structure one level deep.

### Check Installation History

```bash
grep tree /var/log/apt/history.log
```

Searches APT history for entries mentioning tree.

### Important Terms

- `sudo` – Runs a command with elevated privileges.
- `install` – Installs a package.
- `dpkg` – Debian package management tool.
- `head` – Displays the beginning of command output.
- `|` – Pipe; passes one command's output to another command.

Result: Install a Linux package and verify that it is installed correctly.

---

## Hour 6: Review and Learning Log

### What I Learned

1. Network interfaces connect Linux systems to networks.
2. IP addresses identify network interfaces.
3. Gateways connect different networks.
4. Routing determines where network packets travel.
5. Ping checks network reachability.
6. DNS translates domain names into IP addresses.
7. curl retrieves webpage content and tests HTTP connections.
8. wget downloads files from the internet.
9. APT manages software packages in Ubuntu.
10. Package verification confirms whether software is installed.

### Important Commands – Quick Revision

| Command | Purpose |
|---|---|
| `ip -br link` | View network interfaces. |
| `ip -br address` | View IP addresses. |
| `ip route` | View network routes. |
| `ping -c 4 example.com` | Test connectivity. |
| `getent hosts example.com` | Resolve a hostname. |
| `curl -I URL` | Check HTTP response headers. |
| `wget URL` | Download a file. |
| `sudo apt update` | Refresh package information. |
| `sudo apt install tree` | Install a package. |
| `dpkg -s tree` | Verify package status. |

### Evidence and Submission

- [ ] Complete the networking practical exercises.
- [ ] Complete the DNS and web connectivity exercises.
- [ ] Practise APT package management.
- [ ] Install and verify a package.
- [ ] Update `command-journal.md`.
- [ ] Capture terminal screenshots in `screenshots/`.
- [ ] Review the README and learning log.

### Final Result

Day 6 focuses on understanding Linux networking, testing connectivity, resolving domain names, retrieving web content and managing software packages using APT.

