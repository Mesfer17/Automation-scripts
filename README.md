# Automation-scripts

## Disk Space Monitoring Script

### Description
A Bash script that monitors the disk space usage of the root filesystem (/) on Linux systems.

### Features
- Monitors disk space usage.
- Validates disk usage values.
- Reports Normal or Warning status.
- Records disk usage and timestamps in a log file.
- Returns exit code 2 for invalid disk usage values.

### Requirements
- Linux operating system.
- Bash shell.
- Linux commands: df, awk, sed, date, and tee.
- Write permission to the log directory.
- The /root/juneor-script/ directory must exist.

### Usage

Run the script:

```bash
bash disk_monitor.sh
```

### Threshold

| Disk Usage | Status |
|------------|--------|
| 80% or below | Normal |
| Above 80% | Warning |
| Invalid value | Error |

### Log File

The monitoring results are appended to:

```text
/root/juneor-script/disk_monitor.log
```

### Example Output

```text
12-13-26_23_30_00
Disk Usage: 85%
Status: Warning
```