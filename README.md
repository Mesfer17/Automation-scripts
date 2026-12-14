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
$HOME/disk_monitor.log
```

### Example Output

```text
12-13-26_23_30_00
Disk Usage: 85%
Status: Warning
```

## Service Monitoring & Automated Recovery

### Description
A Bash script that monitors Linux services and attempts to recover stopped services.

### Features
- Monitors multiple systemd services.
- Checks service availability and status.
- Supports status and recovery modes.
- Attempts to restart stopped services.
- Records monitoring and recovery results.
- Handles service errors without stopping the entire script.
- Supports automated execution using Cron.

### Requirements
- Linux operating system with systemd.
- Bash shell.
- Root privileges for service recovery.
- Write permission to the log file.

### Usage

Check service status:

```bash
./service_monitor.sh status
```

Monitor and recover stopped services:

```bash
sudo ./service_monitor.sh recover
```

### Log File

Monitoring and recovery results are appended to:

```text
/var/log/service_monitor.log
```

### Exit Codes

| Exit Code | Description |
|-----------|-------------|
| 0 | Successful execution |
| 2 | Execution error |

### Automated Execution

The script is configured to run every five minutes using the root crontab.

Script location:

```text
/usr/local/sbin/service_monitor.sh
```

Cron configuration:

```cron
*/5 * * * * /usr/local/sbin/service_monitor.sh recover
```