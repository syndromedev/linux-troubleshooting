#  SSH Not Working

##  Scenario

Cannot connect to server via SSH.

---

##  Symptoms

* Connection timeout
* Connection refused

---

##  Diagnosis

### Check SSH service

```bash
systemctl status ssh
```

### Check port

```bash
ss -tulpn | grep 22
```

### Check firewall

```bash
ufw status
```

---

##  Root Cause

* SSH service down
* Port blocked
* Wrong config

---

##  Fix

Start SSH:

```bash
systemctl start ssh
```

Open port:

```bash
ufw allow 22
```

---

##  Verification

```bash
ssh user@host
```

---

##  Prevention

* Keep SSH enabled
* Monitor service status

