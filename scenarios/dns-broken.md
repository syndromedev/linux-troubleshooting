#  DNS Not Resolving

##  Scenario

Server has internet access but cannot resolve domain names.

---

##  Symptoms

* ping 8.8.8.8 works
* ping google.com fails

---

##  Diagnosis

### Check connectivity

```bash
ping 8.8.8.8
```

### Check DNS resolution

```bash
ping google.com
```

### Check config

```bash
cat /etc/resolv.conf
```

---

## Root Cause

* Wrong DNS server
* Missing nameserver entry
* DHCP overwrote config

---

## 🛠️ Fix

```bash
echo "nameserver 8.8.8.8" > /etc/resolv.conf
```

---

##  Verification

```bash
ping google.com
```

---

##  Prevention

* Use systemd-resolved properly
* Lock resolv.conf if needed

