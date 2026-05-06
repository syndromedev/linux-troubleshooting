#  Systemd Service Failed

##  Scenario

A service fails to start or keeps crashing.

---

##  Symptoms

* Service is inactive or failed
* Application not working

---

##  Diagnosis

### Check service

```bash
systemctl status myapp
```

### Check logs

```bash
journalctl -u myapp
```

---

##  Root Cause

* Wrong file path
* Permission issues
* Missing dependencies

---

##  Fix

Fix permissions:

```bash
chmod +x /path/to/app
```

Reload systemd:

```bash
systemctl daemon-reexec
```

---

##  Verification

```bash
systemctl status myapp
```

---

##  Prevention

* Validate configs before deploy
* Use health checks

