# ☁️ Cloudflare Proxy Diagnostic - GitHub Pages (2026)

This guide addresses common issues when using the Cloudflare "Orange Cloud" (Proxy) with GitHub Pages.

## 🛰 Common Issues Matrix

### 1. `InvalidDNSError` / "Domain does not resolve"
- **Cause:** Proxy enabled. `dig` returns Cloudflare IPs instead of the 4 GitHub IPs required for GitHub's initial validation.
- **Fix:**
  - Toggle Cloudflare Proxy to **Gray Cloud** (DNS-only).
  - Wait 15 mins for propagation.
  - Re-add the domain in GitHub Pages settings.
  - Once validated, you can toggle back to Orange Cloud.

### 2. Redirect Loop (`ERR_TOO_MANY_REDIRECTS`)
- **Cause:** Conflict between Cloudflare's "Always Use HTTPS" and GitHub's "Enforce HTTPS".
- **Fix:**
  - Set Cloudflare SSL/TLS to **Full (Strict)**.
  - Turn OFF "Always Use HTTPS" in Cloudflare **OR** disable "Enforce HTTPS" in GitHub.

### 3. ACME Cert Renewal Fails
- **Cause:** Proxy blocks Let's Encrypt `/.well-known/acme-challenge/`.
- **Strategy B (Recommended):**
  - **Proxy:** ON (Orange Cloud).
  - **GitHub Enforce HTTPS:** OFF.
  - **Cloudflare SSL:** Full (Strict).
  - Let Cloudflare manage the certificate entirely (Edge Certificates).

## 🚀 2026 Deployment Strategies

| Strategy | Best For | Proxy State | GitHub Config |
| :--- | :--- | :--- | :--- |
| **Strategy A: Simplicity** | Portfolio / Low Traffic | Gray (DNS Only) | Enforce HTTPS: ON |
| **Strategy B: Power** | DDoS / Speed / Security | Orange (Proxied) | Enforce HTTPS: OFF |

## 🛠 Cloudflare Specific Diagnostics
- `dig +short <domain> @1.1.1.1`: If it returns Cloudflare IPs, Proxy is **ON**.
- `curl -I https://<domain>`: Check the `Server:` header. It will show `cloudflare` if proxied.

---

## 📜 Legacy Page Rules & Migration
For detailed patterns on legacy Page Rules and the 2026 migration path to modern Rules products, see the [Cloudflare Page Rules Guide](CLOUDFLARE_PAGE_RULES.md).
