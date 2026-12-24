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
git clone https://github.com/<your-username>/port-health-checker.git
cd port-health-checker
