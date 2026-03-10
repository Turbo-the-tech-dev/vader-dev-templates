# 🛠 DNS Troubleshooting - GitHub Pages (2026 Edition)

This guide provides a hyper-optimized diagnostic matrix for resolving common GitHub Pages custom domain and HTTPS errors.

## 🛰 Error Matrix

### 1. Domain does not resolve to GitHub Pages
**Pattern:** `NotServedByPagesError`
- **Causes:** DNS propagation delay, incorrect A records, or missing CNAME file in the repo.
- **Fixes:**
  - Verify apex A records are exactly: `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`.
  - Ensure `www` is a CNAME to `<username>.github.io.`.
  - Confirm a `CNAME` file exists in the repo root (or build output) containing only the domain.

### 2. "DNS check in progress" stuck > 24h
- **Causes:** TLS cert backlog, mixed apex records (A + ALIAS), or CAA records blocking Let's Encrypt.
- **Fixes:**
  - Remove and re-add the custom domain in Pages settings to force a re-check.
  - Add a CAA record: `@ 0 issue "letsencrypt.org"`.
  - Prefer `www` as the primary domain to avoid apex quirks.

### 3. HTTPS unavailable / "Enforce HTTPS" grayed out
- **Causes:** Certificate not yet issued (1-48h delay) or conflicting records.
- **Fixes:**
  - Confirm global propagation via [whatsmydns.net](https://www.whatsmydns.net).
  - If using Cloudflare, ensure the "orange cloud" (proxy) is OFF (DNS-only) during initial cert validation.
  - Re-add the domain to retrigger the Let's Encrypt process.

### 4. InvalidDNSError / Domain already in use
- **Causes:** Domain used elsewhere or verification TXT incomplete.
- **Fixes:**
  - Complete the **Domain Verification** step in Pages settings (TXT record).
  - Remove the domain from any old repositories or organizations.

### 5. SSL Protocol Error / Cert Mismatch
- **Causes:** Stale cache or redirect loop (apex ↔ www).
- **Fixes:**
  - Clear browser cache and test in Incognito.
  - Ensure the certificate covers the exact domain entered in the settings.

---

## ⚡ Diagnostic Commands

### Propagation Check (Apex A Records)
```bash
dig +short <your-domain> A @1.1.1.1
```

### Subdomain/CNAME Check
```bash
dig +short www.<your-domain> CNAME @1.1.1.1
```

### CAA Record Check
```bash
dig +short <your-domain> CAA @1.1.1.1
```

### Global HTTPS Probe
```bash
curl -Iv https://<your-domain>
```
