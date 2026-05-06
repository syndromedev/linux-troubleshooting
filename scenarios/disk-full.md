#  Disk Full → System Unstable

##  Scenario

A Linux server becomes slow or unresponsive because disk space is exhausted.

---

##  Symptoms

* System is slow or frozen
* Cannot create files
* Services fail to start
* Errors like:
  "No space left on device"

---

##  Diagnosis

### 1. Check disk usage

```bash
df -h
```

### 2. Find large directories

```bash
du -sh /* 2>/dev/null
```

### 3. Check logs

```bash
du -sh /var/log/*
```

---

##  Root Cause

* Log files filled up disk
* Old backups not cleaned
* Application writing too much data

---

##  Fix

### Clean logs

```bash
journalctl --vacuum-time=3d
```

### Remove unnecessary files

```bash
rm -rf /tmp/*
```

---

##  Verification

```bash
df -h
```

Ensure disk usage is below critical level.

---

##  Prevention

* Set up log rotation
* Monitor disk usage
* Alerts on 80%+ usage
