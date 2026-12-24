# Port Health Checker 🔌

A simple Bash script that checks whether specified ports are open or closed on a Linux system.

Built as part of my DevOps learning journey — practicing Linux, shell scripting, and troubleshooting fundamentals.

---

## 📋 What It Does

- Reads a list of ports from `ports.conf`
- Checks each port using `ss` (socket statistics)
- Reports whether each port is **open** (listening) or **closed**
- Logs results to `port-check.log`

---

## 🚀 Usage

### 1. Clone the repository

```bash
git clone https://github.com/komeilyeganeh/port-health-checker.git
cd port-health-checker
```

### 2. Make the script executable

```bash
chmod +x check-ports.sh
```

### 3. Configure ports

Edit `ports.conf` and list the ports you want to check (one per line):

```text
# Ports to check
22
80
443
5000
8080
```

Lines starting with `#` are ignored. Empty lines are ignored.

### 4. Run the script

```bash
./check-ports.sh
```

### Example output

```text
***** port health check *****
port 22 is open :)
port 80 is closed :(
port 443 is closed :(
port 5000 is closed :(
port 8080 is open :)
***** end check *****
```

---

## 🧠 How It Works

| Step | What happens |
|---|---|
| 1 | Reads `ports.conf` line by line |
| 2 | Skips empty lines and comments (`#`) |
| 3 | Runs `ss -tulnp` and checks if `:PORT ` appears in the output |
| 4 | Prints and logs the result |

**Key command:**

```bash
ss -tulnp | grep -q ":$port "
```

- `ss -tulnp` — lists listening sockets (TCP/UDP, numeric, with process info)
- `grep -q ":$port "` — checks if the exact port is listening
  - `:` before the port prevents matching `:80` with `:8080`
  - space after the port prevents matching `:80` with `:8000`

---

## 📁 Project Structure

```text
port-health-checker/
├── check-ports.sh    # Main script
├── ports.conf        # List of ports to check
├── port-check.log    # Generated log file (gitignored)
├── .gitignore
└── README.md
```

---

## 🛠️ Requirements

- Linux (or WSL2 on Windows)
- Bash
- `ss` (part of `iproute2`, usually pre-installed)

---

## 📝 What I Learned

- Writing a Bash script from scratch
- Reading files line by line with `while IFS= read -r`
- Skipping empty lines and comments with `[[ ... ]] && continue`
- Using `ss` to inspect listening ports
- Using `grep -q` for silent matching
- Using `tee -a` to both print and log output
- Handling errors with `exit 1`
- Proper spacing in `[ ]` test commands (a real gotcha!)

---

## 🔗 Related

This is part of my **DevOps learning journey** — building small, focused projects to practice Linux, Docker, CI/CD, and Cloud.

More projects coming soon.

---

## 📫 Connect

- GitHub: [komeilyeganeh](https://github.com/komeilyeganeh)
- LinkedIn: [komeilyeganeh](https://linkedin.com/in/komeil-yeganeh)
