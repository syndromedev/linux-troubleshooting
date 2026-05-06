#  High CPU Usage

##  Scenario

Server becomes slow due to one or more processes consuming high CPU.

---

##  Symptoms

* System lagging
* High load average

---

##  Diagnosis

### Check CPU usage

```bash
top
```

### Find top processes

```bash
ps aux --sort=-%cpu | head -10
```

---

##  Root Cause

* Infinite loop in app
* Heavy background job
* Misconfigured service

---

##  Fix

Kill process:

```bash
kill -9 <PID>
```

Restart service:

```bash
systemctl restart <service>
```

---

##  Verification

```bash
top
```

CPU usage returns to normal.

---

##  Prevention

* Monitor CPU usage
* Add limits (cgroups)

