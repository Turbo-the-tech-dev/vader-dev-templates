# 📜 Cloudflare Page Rules & Migration (2026)

This guide covers the legacy **Page Rules** system and the recommended migration paths to modern Cloudflare Rules products.

> ⚠️ **Status:** Page Rules are a legacy feature. As of late 2025, migration to specialized Rules (Redirect, Cache, Transform) is highly recommended.

## 🛰 Core Concepts: Page Rules
- **URL-pattern triggered:** First-match-wins priority.
- **Orange Cloud Required:** Only works on proxied DNS records.
- **Wildcards (`*`):** Used for single segment or recursive matches (e.g., `yolanda.codes/*`).
- **Backreferences (`$1-$N`):** Used for dynamic redirects.

## 🚀 Common Patterns for GitHub Pages

### 1. Apex to WWW Canonical Redirect
- **URL:** `yolanda.codes/*`
- **Setting:** Forwarding URL (301) -> `https://www.yolanda.codes/$1`

### 2. HTTPS Enforce (Cloudflare Side)
- **URL:** `yolanda.codes/*`
- **Setting:** Always Use HTTPS: **On**
- **Note:** Ensure GitHub's "Enforce HTTPS" is **Off** to avoid redirect loops.

### 3. ACME Challenge Bypass
- **URL:** `yolanda.codes/.well-known/acme-challenge/*`
- **Settings:**
  - SSL: **Off**
  - Cache Level: **Bypass**

## 🏗 2026 Migration Path: Modern Rules
Modern rules are stackable (multiple rules can combine) and offer expression-based matching (e.g., by bot score, country, or cookie).

| Legacy Page Rule Setting | 2026 Modern Replacement |
| :--- | :--- |
| **Forwarding URL** | **Redirect Rules** (Single/Bulk/Dynamic) |
| **Cache Level / TTL** | **Cache Rules** (Granular Bypass/TTL) - [See Migration Guide](CLOUDFLARE_CACHE_MIGRATION.md) |
| **Always Use HTTPS** | **Configuration Rules** (SSL/Security) |
| **URL Rewrite** | **Transform Rules** (URI/Header/Query) |

## 🛠 Diagnostic Check
- **Dashboard:** Rules -> Page Rules (check count/order/status).
- **Test:** `curl -I http://yourdomain.com` -> Expect 301/200 + `CF-Cache-Status` headers.
- **Conflict Detect:** If stuck in a loop, verify Cloudflare's "Always Use HTTPS" vs. GitHub's "Enforce HTTPS".
