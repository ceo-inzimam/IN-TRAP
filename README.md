<div align="center">

# IN-TRAP

**An educational phishing demonstration lab for cyber-security students and researchers.**

`Credential capture · Session-cookie analysis · 2FA flow · Built-in live panel`

[![Python](https://img.shields.io/badge/Python-3.x-3776AB?style=flat-square&logo=python&logoColor=white)](https://www.python.org/)
[![Flask](https://img.shields.io/badge/Flask-2.x-000000?style=flat-square&logo=flask&logoColor=white)](https://flask.palletsprojects.com/)
[![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20WSL%20%7C%20Termux-4EAA25?style=flat-square&logo=linux&logoColor=white)]()
[![Purpose](https://img.shields.io/badge/Purpose-Educational%20Only-red?style=flat-square)]()

</div>

---

> [!CAUTION]
> **Authorised use only.** IN-TRAP is built strictly for **education, research, and authorised security testing**. Do not use it against accounts, systems, or users you do not own or do not have written permission to test. Misuse may violate local and international law and can result in criminal charges.

---

## Table of Contents

- [Disclaimer](#disclaimer)
- [Overview](#overview)
- [Why IN-TRAP](#why-in-trap)
- [Features](#features)
- [Built-in Dashboard](#built-in-dashboard)
- [Requirements](#requirements)
- [Installation](#installation)
- [Running the Tool](#running-the-tool)
- [Project Structure](#project-structure)
- [How It Works](#how-it-works)
- [Output & Logs](#output--logs)
- [Configuration](#configuration)
- [Troubleshooting](#troubleshooting)
- [Legal & Ethical Notice](#legal--ethical-notice)
- [Contributing](#contributing)
- [License](#license)

---

## Disclaimer

Any actions and/or activities related to **IN-TRAP** are **solely your responsibility**. The misuse of this toolkit can result in criminal charges brought against the persons in question. The contributors will **not** be held responsible in the event any criminal charges are brought against any individuals misusing this toolkit to break the law.

This toolkit contains materials that can be potentially damaging or dangerous for social media. **Refer to the laws in your province/country** before accessing, using, or in any other way utilising this in a wrong way.

This tool is made for **educational purposes only**. Do not attempt to violate the law with anything contained here.

It only demonstrates **"how phishing works"**. You shall not misuse the information to gain unauthorised access to someone's social media. However, you may try this out **at your own risk**.

---

## Overview

**IN-TRAP** is a phishing demonstration tool created specifically for **Instagram**, designed as a **teaching aid** for cyber-security students and researchers. It simulates the full credential-capture flow — including two-factor authentication — so that learners can study how modern phishing kits behave, how session tokens are captured, and why certain authentication controls (like 2FA and MFA) matter.

The tool runs locally (or through a temporary public tunnel for lab exercises) and includes a **built-in live panel** that displays every captured attempt in real time — no external webhook or third-party dashboard required.

---

## Why IN-TRAP

1. **Accurate credential handling** — IN-TRAP only proceeds with login capture when **valid credentials** are submitted, mimicking realistic target behaviour for lab exercises.
2. **Session-cookie capture** — It demonstrates how session cookies can be harvested, including for accounts with **two-factor authentication** enabled (provided the correct 2FA code is entered). Supports **SMS, WhatsApp, and TOTP** methods.
3. **Full attempt logging** — Every attempt, whether correct or incorrect, is recorded into separate files under the `output/` directory for post-exercise analysis.
4. **Built-in live panel** — A local dashboard (`/panel`) shows captured data in real time. No Discord webhook or external system is required.
5. **Optional webhook forwarding** — Captured data can also be forwarded to a Discord webhook for classroom monitoring.

---

## Features

| Feature | Description |
|---|---|
| Credential validation | Only accepts login attempts if the correct username and password are entered |
| Session-cookie capture | Captures `sessionid` and related cookies for account access |
| 2FA support | Supports SMS, WhatsApp, and TOTP two-factor authentication flows |
| Full logging | Logs every attempt into `output/` (valid, invalid, 2FA-active, 2FA-correct) |
| Built-in panel | Live dashboard at `/panel` — auto-refreshes every 3 seconds |
| Webhook forwarding | Optional Discord webhook integration |
| Tunnel support | Works with `localhost`, `cloudflared`, and `tunnelmole` |
| URL masking | Optional URL shortening and masking for lab scenarios |
| Cross-platform | Linux, WSL (Windows), and Termux (Android) |

---

## Built-in Dashboard

IN-TRAP includes a **local live panel** that displays all captured attempts — no external system needed.

**Access the panel after starting the tool:**

http://127.0.0.1:<port>/panel?token=intrap-admin

text

**Panel features:**
- Real-time auto-refresh (every 3 seconds)
- Filters: All · Correct · Wrong · 2FA Active · 2FA Correct
- Stats: Total · Correct · Wrong · 2FA
- Captured data: timestamp, type, username, password, cookies

> [!IMPORTANT]
> The default panel token is `intrap-admin`. **Change it** by setting the `PANEL_TOKEN` environment variable before running the tool:
>
> ```bash
> export PANEL_TOKEN="your-long-random-token"
> ```

---

## Requirements

- **Python 3.x**
- **pip** / **venv**
- **git**, **curl**
- **jq**, **node.js**, **tunnelmole**, **cloudflared** *(auto-installed by the script)*

---

## Installation

### 1. Update system packages

```bash
sudo apt update -y
sudo apt install -y git curl python3 python3-pip python3-venv
2. Clone the repository
bash
git clone https://github.com/ceo-inzimam/IN-TRAP.git
cd IN-TRAP
3. Make the launcher executable
bash
chmod +x IN-TRAP
Running the Tool
bash
./IN-TRAP




---

<div align="center">

### IN-TRAP

*Educational Phishing Demonstration Lab — for cyber-security students & researchers*

**Author / Maintainer:** [@ceo-inzimam](https://github.com/ceo-inzimam)  
**Repository:** [github.com/ceo-inzimam/IN-TRAP](https://github.com/ceo-inzimam/IN-TRAP)

---

> **Disclaimer:** IN-TRAP is provided strictly for **educational and authorised security-testing purposes only**. Any actions and/or activities related to IN-TRAP are **solely your responsibility**. Misuse may result in criminal charges. The contributors are **not liable** for any misuse, damage, or legal consequences. Do not use this tool against accounts or systems you do not own or have written permission to test.

---

<sub>© 2025 IN-TRAP · Educational use only · Use responsibly</sub>

</div>