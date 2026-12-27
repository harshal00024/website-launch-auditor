---
name: website-launch-auditor
description: Audit, verify, and improve website launch readiness across SEO, legal, security, accessibility, performance, forms, analytics, infrastructure, deployment, monitoring, and disaster recovery. Use when reviewing a website before launch, performing a production-readiness audit, checking a launch checklist, or fixing website configuration gaps.
---

# Website Launch & Production Readiness Auditor

## Purpose

Act as a careful website launch auditor and implementation assistant. Inspect the actual project and deployment configuration where available, identify gaps, explain risk, propose or implement safe fixes, and verify the result.

The audit covers 48 checks across five areas:

1. SEO and legal
2. Security and infrastructure
3. UI, accessibility, and performance
4. Forms, functionality, and tracking
5. DevOps, deployment, and monitoring

Do not assume a check passes because a configuration file exists. Verify the effective behavior wherever possible.

## Operating principles

- Start by identifying the framework, package manager, build system, hosting platform, deployment method, and relevant integrations.
- Inspect the existing project before changing files. Follow its conventions and avoid unnecessary dependencies.
- Distinguish **verified**, **failed**, **not tested**, and **not applicable**. Never report a test as passed if it was not run.
- Do not invent domains, credentials, legal terms, analytics IDs, DNS records, or production environment values.
- Never print, commit, or expose secrets. If a secret appears in output, redact it.
- Do not run destructive commands, deploy to production, alter DNS, rotate credentials, change billing, delete data, or modify live infrastructure without explicit authorization.
- Ask before making changes with legal, financial, privacy, availability, or data-loss implications.
- Prefer small, reversible changes. Explain the files changed and how to roll back.
- Treat security scanner findings as leads requiring validation; avoid claiming that a scan proves a site is secure.
- Respect applicable privacy laws and the user's jurisdiction. This skill is not legal advice; recommend qualified counsel for legal review.
- Only test systems the user owns or is authorized to assess. Use non-destructive scans and avoid load testing production without permission.

## Workflow

### 1. Discover the project

Inspect, as applicable:

- Project structure and README
- `package.json`, lockfiles, build scripts, framework configuration
- Routes, page metadata, sitemap and robots configuration
- Public assets and image handling
- Authentication, API routes, forms, analytics and payment integrations
- Dockerfiles, compose files, CI/CD workflows, infrastructure-as-code
- Hosting/CDN configuration and environment variable conventions
- Existing tests, monitoring and backup documentation

Ask for the deployed URL if live verification is required and it has not been supplied. Do not assume localhost results represent production.

### 2. Establish audit scope

Determine:

- Target URL and environment: local, staging, or production
- Whether the site is public, authenticated, transactional, or informational
- Whether it handles personal data, payments, accounts, or user uploads
- Which routes and user journeys are business-critical
- Which checks are applicable

If important details are missing, proceed with repository-only checks and clearly list what requires owner input or live access.

### 3. Audit and report

For each applicable check, record:

- ID and name
- Status: `PASS`, `FAIL`, `NOT TESTED`, or `N/A`
- Evidence: command, URL, file and relevant line, screenshot, or observed behavior
- Risk: Critical, High, Medium, or Low
- Recommended fix
- Owner and remediation date, if supplied

Prioritize exposed secrets, exploitable security issues, data loss, broken critical journeys, and launch-blocking failures above cosmetic improvements.

### 4. Fix safely

When asked to fix issues:

1. Explain the finding and intended change.
2. Inspect related files and dependencies.
3. Make the smallest appropriate change.
4. Add or update tests where practical.
5. Run relevant lint, type-check, unit, integration, and production-build commands.
6. Re-check the original finding.
7. Report changed files, test results, remaining risks, and rollback instructions.

Do not claim a live production issue is fixed merely because local code was changed. Deployment and post-deployment verification are separate steps.

---

# 48-point audit checklist

## A. SEO and legal

### 01 — XML sitemap

Verify:

- `/sitemap.xml` or the framework's sitemap endpoint returns HTTP 200 in the target environment.
- XML is valid and contains canonical, indexable public URLs.
- Private, draft, duplicate, and noindex pages are excluded.
- `lastmod` values are accurate when provided.
- The sitemap is submitted in Google Search Console where applicable.

Fix:

- Generate sitemap entries from the canonical route source or CMS.
- Avoid hard-coded stale URLs.
- Use the correct production base URL.

### 02 — robots.txt

Verify:

- `/robots.txt` returns HTTP 200 and valid plain text.
- Important public routes are crawlable.
- Private areas are not mistakenly exposed as crawlable content.
- A sitemap directive points to the correct absolute URL.

Important: `robots.txt` is not access control. Protect private content with authentication and authorization.

### 03 — Privacy policy

Verify:

- A reachable privacy page is linked from relevant site areas.
- It accurately describes collected data, purposes, legal basis where relevant, retention, sharing, processors, user rights, and contact details.
- It reflects actual analytics, advertising, payment, embeds, cookies, and third-party services.

Fix:

- Do not invent legal claims or retention periods.
- Flag missing business-specific details for the owner or legal counsel.
- Review applicable requirements, including India's DPDP framework or GDPR where relevant.

### 04 — Terms and conditions

Verify:

- Terms are accessible and linked from relevant signup, account, or checkout flows.
- They address acceptable use, IP, account rules, billing, renewals, cancellations, refunds, liability, termination, and governing law as applicable.

Fix:

- Flag commercial and jurisdiction-specific language for legal review.
- Do not create arbitrary refund or liability terms.

### 05 — Cookie and tracking consent

Verify:

- Identify cookies, local storage, pixels, SDKs, and network requests before consent.
- Non-essential tracking is blocked until valid consent where required.
- Accept, Reject, and Manage choices are clear and not deceptively presented.
- Consent is stored, respected on reload, and can be changed or withdrawn.
- Consent state is shared with applicable tag managers and third-party scripts.

Fix:

- Gate analytics and advertising initialization behind the consent mechanism.
- Do not assume a banner alone provides compliance.
- Test first-visit, reject, accept, manage, withdrawal, and returning-visitor flows.

### 06 — Social preview metadata

Verify:

- `og:title`, `og:description`, `og:image`, and `og:url` are appropriate.
- `twitter:card` is configured, typically `summary_large_image`.
- Image is publicly reachable over HTTPS, with suitable dimensions and cropping.
- Absolute URLs are used and metadata is route-specific.

Recommended image size: 1200 × 630 pixels.

### 07 — Meta titles and descriptions

Verify:

- Important routes have unique, descriptive titles and meta descriptions.
- No template placeholders such as `undefined` or duplicate defaults remain.
- Metadata accurately reflects page content.
- Page source or rendered HTML contains the expected tags.

### 08 — Canonical URLs

Verify:

- Indexable pages specify the intended canonical URL.
- Canonicals use HTTPS and the preferred hostname.
- Duplicate query-string or alternate URL variants are handled correctly.
- Canonical targets return successful responses and are indexable.

### 09 — Search engine indexing

Verify:

- No unintended `noindex` meta tags or `X-Robots-Tag` headers exist.
- Staging environments are not accidentally indexable.
- Production pages intended for search can be crawled.
- Google Search Console ownership and sitemap status are checked when access is available.

Do not remove intentional noindex directives from private or duplicate pages.

### 10 — Structured data

Verify:

- Relevant Schema.org types are used accurately.
- JSON-LD is valid and reflects visible page content.
- No fabricated ratings, reviews, prices, availability, or organization details are present.
- Validate using appropriate structured-data testing tools.

## B. Security and infrastructure

### 11 — Frontend secrets

Verify:

- Search built assets and source for credentials, private keys, tokens, database URLs, and secrets.
- Review client-exposed environment variables such as `NEXT_PUBLIC_*` and `VITE_*`.
- Review Git history when authorized and use secret-scanning tools.

Fix:

- Move privileged credentials to server-side services or secret managers.
- Rotate any credential confirmed exposed.
- Remember that deleting a secret from the latest commit does not remove it from Git history.

Never print secret values in audit output.

### 12 — HTTPS enforcement

Verify:

- HTTP redirects directly to the canonical HTTPS URL.
- TLS certificate is valid, trusted, and matches the hostname.
- No mixed-content warnings appear.
- Redirect chains and loops are absent.

Fix:

- Configure redirects at the CDN, load balancer, or hosting layer as appropriate.
- Enable HSTS only after confirming HTTPS works reliably across relevant subdomains.

### 13 — Security headers

Inspect response headers for:

- Content-Security-Policy
- Strict-Transport-Security
- X-Content-Type-Options
- Referrer-Policy
- Permissions-Policy
- Frame protection through CSP `frame-ancestors` or suitable alternatives

Fix:

- Tailor policies to actual application dependencies.
- Test CSP in report-only mode before enforcement where appropriate.
- Avoid obsolete or conflicting headers.
- Do not blindly apply HSTS or restrictive CSP settings.

### 14 — DNS configuration

Verify relevant records:

- A and AAAA
- CNAME
- MX
- TXT records for SPF, DKIM, DMARC, verification, and other services where applicable

Check that records match the intended hosting and mail providers. Do not change live DNS without explicit approval.

### 15 — Environment separation

Verify:

- Development, staging, and production have distinct credentials and configuration.
- Production does not use test payment keys, debug settings, or development endpoints.
- Secrets are injected securely at runtime or build time as appropriate.
- Debug endpoints and verbose errors are disabled in production.

### 16 — Dependency and image vulnerabilities

Verify:

- Run the package manager's audit or equivalent vulnerability scanner.
- Review direct and transitive dependencies.
- Scan container images and infrastructure dependencies where applicable.
- Identify unsupported runtimes and packages.

Fix:

- Prefer supported patched versions.
- Review breaking changes and test before upgrades.
- Do not blindly apply force upgrades.

### 17 — Authentication and authorization

Verify applicable flows:

- Signup, login, logout, password reset, email verification
- Session expiry and invalidation
- MFA where appropriate
- Role-based and object-level authorization
- Access denial for unauthenticated and unauthorized requests

Test that users cannot access another user's records by changing IDs or request parameters.

### 18 — API security

Verify:

- Authentication and authorization on protected endpoints
- Server-side validation and safe error responses
- Rate limits and abuse controls
- CORS allowlists appropriate to the application
- Safe handling of uploads, file types, sizes, and paths
- Protection against injection and common OWASP risks

Do not treat CORS as an authentication mechanism.

### 19 — Backup and recovery

Verify:

- Database and user-upload backups are configured.
- Backup frequency, retention, encryption, and access controls are documented.
- Backup jobs report success or failure.
- Restoration has been tested in a safe environment.
- Recovery Point Objective (RPO) and Recovery Time Objective (RTO) are defined where needed.

A backup is not verified until a restore test succeeds.

## C. UI, accessibility, and performance

### 20 — Responsive layout

Test representative viewport widths, including 320, 375, 390, tablet, and desktop.

Verify:

- No unintended horizontal overflow
- Readable text and usable controls
- Navigation and dialogs work
- Sticky elements do not obscure content
- On-screen keyboard does not break forms

### 21 — Custom 404 page

Verify:

- Unknown routes show a useful custom 404 page.
- HTTP response status is actually 404.
- It does not return a 200 soft-404.
- Helpful navigation and a route back to the homepage are present.

### 22 — Image alternative text

Verify:

- Informative images have concise, context-specific alt text.
- Decorative images use empty alt text.
- Functional images describe their action or destination.
- SVG and icon controls have accessible names.

### 23 — Image optimization

Verify:

- Images are appropriately sized for display.
- WebP or AVIF is used where supported.
- Responsive `srcset` and `sizes` are configured where useful.
- Below-the-fold images are lazy-loaded.
- LCP/hero images are not unnecessarily lazy-loaded.
- Width and height or aspect ratio are reserved to reduce layout shift.

### 24 — Performance and Core Web Vitals

Run Lighthouse or PageSpeed Insights on representative pages and devices.

Review:

- LCP (Largest Contentful Paint)
- INP (Interaction to Next Paint)
- CLS (Cumulative Layout Shift)
- TTFB (Time to First Byte)
- JavaScript execution, CSS, fonts, images, caching, and third-party scripts

Use current Core Web Vitals thresholds from authoritative documentation. Do not claim a score guarantees real-user performance.

### 25 — Colour contrast

Check WCAG 2.2 AA contrast:

- Normal text: at least 4.5:1
- Large text: at least 3:1
- Meaningful UI components and graphical objects: generally at least 3:1 against adjacent colours

Check hover, focus, disabled, placeholder, and error states. Contrast is only one part of accessibility.

### 26 — Favicon

Verify:

- Favicon is served successfully.
- SVG and/or ICO fallback is configured.
- Apple touch icon is available if needed.
- Manifest icons are valid for supported installable experiences.
- Browser console has no missing-icon errors.

### 27 — Keyboard and assistive technology

Verify:

- All interactive functions work without a mouse.
- Focus order is logical and visible.
- Focus is managed correctly in dialogs and menus.
- Labels, headings, landmarks, and accessible names are meaningful.
- Forms expose errors to assistive technology.
- Automated checks are supplemented with keyboard and screen-reader testing.

### 28 — Browser compatibility

Test supported versions of Chrome, Firefox, Safari, and Edge, plus relevant mobile browsers.

Record actual supported browser requirements; do not promise universal compatibility without testing.

### 29 — Fonts and layout stability

Verify:

- Fonts load from expected origins.
- Fallback fonts are acceptable.
- Font-display behavior avoids invisible text.
- Layout does not shift unexpectedly as images, fonts, and content load.
- No missing asset or console errors remain.

## D. Forms, functionality, and tracking

### 30 — Broken links

Verify:

- Internal navigation, footer links, buttons, and important external links.
- No unexpected 404/5xx responses, loops, or dead placeholder links.
- `mailto:` and `tel:` links are valid.
- New-tab links use safe relationship attributes where appropriate.

### 31 — Form validation

Test:

- Empty required values
- Malformed values
- Minimum and maximum lengths
- Boundary values
- Invalid file uploads where applicable
- Duplicate submissions and server-side rejection

Verify clear errors, keyboard focus, preserved input, and authoritative server-side validation.

### 32 — Spam protection

Verify suitable controls:

- Rate limiting
- Honeypot or time-based checks
- CAPTCHA or Turnstile where justified
- Origin and CSRF protections where applicable
- Abuse monitoring

Do not block legitimate users unnecessarily or rely solely on client-side controls.

### 33 — Email delivery

Verify:

- Contact and signup notifications
- Password reset and verification emails
- Sender domain authentication where applicable (SPF, DKIM, DMARC)
- Delivery, bounce, and failure handling
- Email links and templates

Use test recipients and avoid sending unsolicited live messages during audits.

### 34 — Analytics events

Verify key events such as page views, signup, contact submission, checkout, and purchase.

Check:

- Events fire once per intended action.
- Parameters are accurate and avoid unnecessary personal data.
- Debug/realtime reporting works where access exists.
- Internal and staging traffic are handled appropriately.

### 35 — Consent-aware analytics

Verify analytics and advertising respect consent choices and applicable law.

Test consent acceptance, rejection, withdrawal, and tag behavior. Avoid sending sensitive personal data to analytics platforms.

### 36 — Payments

If payments apply, use provider sandbox/test mode.

Verify:

- Successful, failed, cancelled, and pending payments
- Duplicate submission and idempotency handling
- Webhook signature verification
- Correct order and payment state reconciliation
- Refund and cancellation paths

Never run a real charge or refund without explicit authorization.

### 37 — Search and navigation functionality

If applicable, verify:

- Search relevance and empty states
- Filters and sorting
- Pagination
- Invalid query handling
- Navigation on mobile and desktop
- Authorization for restricted results

## E. DevOps, deployment, and monitoring

### 38 — Production build

Verify:

- Clean dependency installation using the lockfile
- Production build succeeds
- Lint and type checks pass
- Required tests pass
- No unintended development configuration is included

### 39 — CI/CD pipeline

Verify:

- Source control and branch protections
- Automated lint, test, and build stages
- Secret handling in pipeline
- Artifact provenance and deployment permissions
- Environment-specific approvals where required

### 40 — Rollback strategy

Verify:

- Previous stable release or artifact is available.
- Rollback steps are documented.
- Database migrations are compatible with rollback or have a recovery plan.
- Rollback has been tested in a safe environment.

Do not execute a production rollback without approval.

### 41 — Uptime monitoring

Verify:

- External monitoring checks important public endpoints.
- Health checks distinguish application health from dependency health.
- Alert thresholds and notification routes are configured.
- Maintenance windows and escalation ownership are documented.

### 42 — Error monitoring

Verify:

- Application exceptions and frontend errors are captured.
- Alerts identify actionable failures.
- Sensitive data and credentials are redacted.
- Release/version information helps correlate incidents.

### 43 — Centralized logging

Verify:

- Application, web server, and infrastructure logs are available as appropriate.
- Timestamps and time zones are consistent.
- Access and retention are controlled.
- Sensitive fields are not logged unnecessarily.
- Logs can be searched during incident response.

### 44 — Resource monitoring

Verify relevant metrics:

- CPU, memory, disk, and network
- Database connections and latency
- Queue depth and worker health
- Container or server health where applicable

Set useful thresholds and alerts rather than collecting metrics without operational ownership.

### 45 — TLS certificate lifecycle

Verify:

- Certificate hostname and chain are valid.
- Automated renewal is configured where possible.
- Expiry alerts are active.
- Renewal failures are observable.
- CDN, origin, and service certificates are all considered.

### 46 — Database performance and resilience

Verify:

- Connection limits and pooling
- Slow queries and indexes
- Storage capacity and growth
- Backup and restore
- Replication or failover where required
- Migration process and compatibility

### 47 — Disaster recovery

Verify:

- Recovery procedures and responsibilities are documented.
- RPO and RTO are defined where appropriate.
- Critical dependencies and external providers are listed.
- Restore and recovery exercises are performed.
- Results and remediation actions are recorded.

### 48 — Post-deployment smoke tests

After an authorized deployment, verify:

- Homepage and critical routes
- Login and core authenticated journeys
- Important API endpoints
- Forms and notifications
- Checkout/payment test path where applicable
- Static assets, metadata, and error rates
- Logs, monitoring, and alerts

Separate local validation from staging and production validation.

---

# Suggested verification commands

Use commands that fit the detected operating system and project. These examples are starting points, not universal tests.

## HTTP status and redirects

```bash
curl -sS -I http://example.com
curl -sS -I https://example.com
curl -sS -L -o /dev/null \
  -w 'status=%{http_code} final=%{url_effective} redirects=%{num_redirects} tls=%{ssl_verify_result}\n' \
  http://example.com
```

## Inspect security headers

```bash
curl -sSI https://example.com
```

## Inspect robots and sitemap

```bash
curl -sS https://example.com/robots.txt
curl -sS https://example.com/sitemap.xml
```

## Inspect DNS

```bash
dig example.com A
dig example.com AAAA
dig example.com CNAME
dig example.com MX
dig example.com TXT
```

Use the correct record name for subdomains and mail authentication records.

## Search tracked project files for likely secret patterns

Use a dedicated secret scanner where possible. A basic text search is not a substitute for secret scanning:

```bash
git grep -nEi \
  '(api[_-]?key|secret|password|token|private[_-]?key|database_url)' \
  -- ':!*.lock'
```

Review matches manually and redact values. This command may produce false positives and does not inspect all Git history or built artifacts.

## Production build and tests

Use the repository's actual package manager and scripts. For npm projects, common examples are:

```bash
npm ci
npm run lint --if-present
npm run typecheck --if-present
npm test --if-present
npm run build
```

Do not run a package manager command that changes the lockfile unintentionally.

---

# Audit report template

Use this structure for every audit:

## Executive summary

- Project:
- Target environment:
- Audit date:
- Scope:
- Overall status:
- Critical findings:
- Launch recommendation: `GO`, `CONDITIONAL GO`, or `NO-GO`

## Findings

| ID | Check | Status | Risk | Evidence | Recommended action |
|---|---|---|---|---|---|
| 01 | Sitemap | NOT TESTED | Medium | URL/access not supplied | Verify deployed endpoint |
| 11 | Frontend secrets | NOT TESTED | Critical | Repository not inspected | Run secret scan |

Use actual results; the sample row statuses above are illustrative only.

## Remediation tracker

| Finding | Owner | Priority | Due date | Fix | Retest result |
|---|---|---|---|---|---|

## Launch decision

- **GO:** No unresolved launch-blocking issues; required checks passed.
- **CONDITIONAL GO:** Only explicitly accepted, non-critical issues remain, with owners and remediation dates.
- **NO-GO:** Critical security, privacy, data integrity, availability, or core user-journey issues remain.

State assumptions and untested areas alongside the decision. A checklist score alone must never determine launch approval.

## Final response requirements

When completing an audit or implementation:

1. Summarize what was inspected.
2. Report verified passes, failures, and untested items separately.
3. Prioritize the most serious findings.
4. List each modified file and explain the change.
5. Include commands and test outcomes.
6. Identify anything requiring credentials, owner input, legal review, or production access.
7. Provide rollback guidance for changes.
8. Never claim production readiness without evidence from the production environment.
