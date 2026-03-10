# 🌐 Custom Domain Hyperdrive - GitHub Pages (2026)

This guide outlines the ultra-precise sequence for locking in custom domains and HTTPS for the Turbo Fleet showcase.

## 🚀 Sequence: Custom Domain Lock-In

### 0. Pre-flight: Domain Verification
**Mandatory Security Step:** Prevents domain takeover attacks.
1. Go to **Organization/User Settings** -> **Pages** -> **Add a domain**.
2. Enter your domain (e.g., `yolanda.codes` or `portfolio.turbo.sh`).
3. Add the provided DNS TXT record to your registrar:
   - **Type:** `TXT`
   - **Name:** `_github-pages-challenge-<username>`
   - **Value:** `<verification-token>`
4. Wait for propagation and click **Verify**.

### 1. Repository Configuration
1. Go to **Repo Settings** -> **Pages**.
2. Set **Source** to `GitHub Actions`.
3. **Custom Domain:** Enter your domain (e.g., `www.yolanda.codes`).
4. **Save.** This ensures the `CNAME` is recognized and triggers the TLS certificate request.

### 2. DNS Record Configuration (Production Grade)

#### Apex Domain (`yolanda.codes`)
Add these **A** records at your registrar:
- `185.199.108.153`
- `185.199.109.153`
- `185.199.110.153`
- `185.199.111.153`

*(Optional) IPv6 (AAAA):*
- `2606:50c0:8000::153`
- `2606:50c0:8001::153`
- `2606:50c0:8002::153`
- `2606:50c0:8003::153`

#### Subdomain (`www.yolanda.codes`)
- **Type:** `CNAME`
- **Name:** `www`
- **Value:** `Turbo-the-tech-dev.github.io.` (trailing dot included)

### 3. HTTPS Enforce
- Once the DNS check passes and the certificate is issued (usually < 15 mins), check **Enforce HTTPS** in the Pages settings.
- This forces a 301 redirect from HTTP to HTTPS.

---

## 🛠 Validation Toolkit
Use the local script: `scripts/verify-domain.sh <your-domain>`

### Manual Debugging:
- `dig +short <your-domain>`: Should return the GitHub IPs.
- `curl -I https://<your-domain>`: Should return `200 OK` and `Server: GitHub.com`.
- `nslookup -type=TXT _github-pages-challenge-<username>.<your-domain>`: Verify verification record.
