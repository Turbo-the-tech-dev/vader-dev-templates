# ⚡ Cloudflare Cache Rules Migration (2026)

This guide provides the hyper-precise migration vector from legacy **Page Rules** to modern **Cache Rules** for GitHub Pages showcases.

## 🛰 Why Migrate?
- **Stackable:** Unlike Page Rules (first-match-wins), Cache Rules are evaluated top-down and can combine.
- **Expression-Based:** Uses the Cloudflare Ruleset Engine (Wirefilter syntax) for granular control.
- **GitHub Pages Benefit:** Precise static asset caching without interfering with `/.well-known/` certificate challenges.

## 🚀 Migration Patterns (Wirefilter Syntax)

### Pattern A: Cache Static Assets + Long TTL
**Goal:** High-performance caching for images, CSS, and JS.
- **When:** `(http.host eq "yourdomain.com" and http.request.uri.path matches "^/.*\.(jpg|png|webp|css|js|svg|woff2)$")`
- **Then:**
  - **Eligibility:** Eligible for cache
  - **Edge TTL:** Override origin -> 30 days (`2592000`)
  - **Browser TTL:** Override origin -> 1 year (`31536000`)

### Pattern B: Bypass Cache for API/Admin
**Goal:** Ensure dynamic content is never cached.
- **When:** `(http.host eq "yourdomain.com" and (starts_with(http.request.uri.path, "/api/") or starts_with(http.request.uri.path, "/admin/")))`
- **Then:**
  - **Eligibility:** Bypass cache

### Pattern C: ACME Challenge Bypass
**Goal:** Prevent caching of GitHub certificate renewal challenges.
- **When:** `starts_with(http.request.uri.path, "/.well-known/acme-challenge/")`
- **Then:**
  - **Eligibility:** Bypass cache

## 🛠 Testing & Validation
1. **Specific First:** Place bypass rules (API/Admin) **ABOVE** general caching rules.
2. **Verify Headers:**
   - `curl -I https://yourdomain.com/style.css` -> Expect `CF-Cache-Status: HIT`
   - `curl -I https://yourdomain.com/api/data` -> Expect `CF-Cache-Status: BYPASS` or `DYNAMIC`
3. **Purge:** Always purge the cache zone after applying new rules.

## 🌟 Best Practices (2026)
- Use **one** general "Cache static assets" rule.
- Use **one** "Bypass dynamic" rule for APIs.
- Never cache `/.well-known/` when GitHub is managing certificates.
