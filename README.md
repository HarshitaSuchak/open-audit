# Open Audit - FOSS System Auditing Scripts

A collection of bash scripts for performing system audits and demonstrating open-source software principles. These scripts were created as part of an Open Source Software course audit focusing on Python.

**Author:** Harshita (24BCE10476)  
**Course:** Open Source Software  
**Software Choice:** Python (FOSS Audit)

---

## Project Overview

This project contains five interconnected bash scripts designed to audit system information, FOSS packages, permissions, logs, and generate personalized open-source manifestos. Each script demonstrates different bash scripting concepts and system administration techniques.

---

## Scripts

### 1. **script1.sh** - Python System Identity Report

**Purpose:** Generates a comprehensive system identity report with Python-specific information.

**Features:**
- Captures system kernel version
- Retrieves current user information
- Checks system uptime
- Displays Linux distribution details
- Reports Python version (if installed)
- Shows current date and time

**Usage:**
```bash
./script1.sh
```

**Output:** Formatted report displaying system and Python information.

---

### 2. **script2.sh** - FOSS Package Inspector

**Purpose:** Inspects installed FOSS packages and displays philosophical notes about open-source software.

**Features:**
- Checks if a package is installed using dpkg
- Displays package version, status, and description
- Provides thematic philosophy notes for common packages (Apache, MySQL, Python, Git, VLC)
- Customizable package selection

**Usage:**
```bash
./script2.sh
```

**Customization:** Edit the `PACKAGE` variable at the top of the script to inspect different packages (e.g., apache2, git, vlc, mysql-server).

**Examples:**
```bash
# Default checks python3
# To check different packages, modify:
PACKAGE="git"           # Check Git
PACKAGE="apache2"       # Check Apache
PACKAGE="mysql-server"  # Check MySQL
```

---

### 3. **script3.sh** - Disk and Permission Auditor

**Purpose:** Audits critical system directories for size, ownership, and permissions.

**Features:**
- Loops through system directories: `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`
- Reports directory permissions, owner, and group
- Displays human-readable disk usage for each directory
- Audits Python configuration directory (`/etc/python3`)
- Handles missing directories gracefully

**Usage:**
```bash
./script3.sh
```

**Output:** Directory audit report with permissions and disk usage information.

**Note:** Some directories may require elevated privileges. Use `sudo` if needed:
```bash
sudo ./script3.sh
```

---

### 4. **script4.sh** - Log File Analyzer

**Purpose:** Searches log files for specific keywords and displays matching entries.

**Features:**
- Scans log files line-by-line for keyword matches
- Case-insensitive search
- Interactive file validation
- Reports total keyword occurrences
- Displays last 5 matching lines
- Error handling for missing or inaccessible files

**Usage:**
```bash
./script4.sh <LOGFILE> [KEYWORD]
```

**Parameters:**
- `LOGFILE`: Path to the log file to analyze (required)
- `KEYWORD`: Search term (optional, defaults to "error")

**Examples:**
```bash
# Search for "error" in syslog
./script4.sh /var/log/syslog "error"

# Search for "warning" in syslog
./script4.sh /var/log/syslog "warning"

# Search for "python" in kern.log
./script4.sh /var/log/kern.log "python"

# Use default keyword if not provided
./script4.sh /var/log/syslog
```

**Note:** Some log files require root privileges:
```bash
sudo ./script4.sh /var/log/auth.log
```

---

### 5. **script5.sh** - Open Source Manifesto Generator

**Purpose:** Generates and saves a personalized open-source manifesto based on user input.

**Features:**
- Interactive prompt system
- Collects user responses about open-source software
- Generates personalized manifesto paragraph
- Saves manifesto to file with username (e.g., `manifesto_kali.txt`)
- Displays generated manifesto on screen
- Demonstrates alias concept through comments

**Usage:**
```bash
./script5.sh
```

**Interactive Prompts:**
1. Name one open-source tool you use every day
2. In one word, what does 'freedom' mean to you?
3. Name one thing you would build and share freely

**Output:** Creates a file named `manifesto_<username>.txt` in the current directory.

**Example Output:**
```
On 30 March 2026, I declare my commitment to the open-source ecosystem. 
Every day, I rely on tools like [TOOL] to learn, build, and grow. 
To me, open source is ultimately about [FREEDOM]. 
By standing on the shoulders of giants, I hope to one day build and freely 
share [BUILD] so that others may benefit, just as I have.
```

---

## System Requirements

- **OS:** Linux (Kali Linux or Ubuntu-based distributions)
- **Shell:** Bash
- **Packages Required:**
  - `lsb-release` (for distro information in script1.sh)
  - `python3` (recommended, for script1.sh Python detection)
  - Standard utilities: `dpkg`, `du`, `ls`, `grep`, `awk`, `cut`, `tail`

---

## Installation

1. Clone or download the scripts to your desired directory:
```bash
cd /home/kali/open-audit
```

2. Make all scripts executable:
```bash
chmod +x *.sh
```

---

## Running the Scripts

### Basic Execution
```bash
./script1.sh
./script2.sh
./script3.sh
./script4.sh /var/log/syslog
./script5.sh
```

### With Elevated Privileges (if needed)
```bash
sudo ./script3.sh
sudo ./script4.sh /var/log/auth.log
```

---

## Key Concepts Demonstrated

| Script | Bash Concepts |
|--------|---------------|
| script1.sh | Command substitution, variables, echo formatting |
| script2.sh | Conditional statements, case statements, piping |
| script3.sh | Arrays, loops, conditional tests, awk, pipe operators |
| script4.sh | While loops, read operations, command-line arguments, grep |
| script5.sh | Interactive input (read -p), string concatenation, file I/O |

---

## Output Files

- **manifesto_kali.txt** (or manifesto_`<username>`.txt): Generated by script5.sh, contains personalized open-source manifesto.

---

## Troubleshooting

### Permission Denied
If scripts don't execute:
```bash
chmod +x *.sh
```

### Python Not Found
If script1.sh shows "Not Installed" for Python:
```bash
sudo apt-get install python3
```

### Permission Errors in script3.sh or script4.sh
Use `sudo` for system directories and log files:
```bash
sudo ./script3.sh
sudo ./script4.sh /var/log/auth.log
```

---

## License

These scripts are provided as educational examples for the Open Source Software course. Python is covered under the Python Software Foundation License.

---

## Notes

- All scripts include detailed inline comments explaining their functionality
- Scripts are designed to be beginner-friendly while demonstrating practical system administration
- These are auditing and informational scripts; ensure you have necessary permissions before running on system directories
- The manifesto generator creates personalized output, encouraging reflection on open-source principles

---

**Last Updated:** March 30, 2026
