# Website Launch Auditor 🚀

An AI-powered skill for auditing website launch readiness, identifying configuration gaps, improving security, and validating production deployments.

The **Website Launch Auditor** helps developers and DevOps engineers verify whether a website is ready for production through a structured 48-point checklist.

## 🎯 Overview

Launching a website involves more than building pages and deploying code. SEO, security, accessibility, performance, monitoring, and disaster recovery must also be validated.

This skill helps AI coding assistants inspect website projects, identify missing configurations, recommend fixes, and generate production-readiness reports.

## ✨ Key Features

- SEO and search engine optimization checks
- Privacy policy and legal page verification
- Security headers and HTTPS validation
- Frontend secret exposure detection
- DNS and environment configuration checks
- Dependency vulnerability checks
- Mobile responsiveness and accessibility audits
- Image optimization and Core Web Vitals checks
- Form validation and spam protection
- Analytics and tracking verification
- CI/CD pipeline and deployment validation
- Backup, rollback, and disaster recovery checks
- Production monitoring and logging verification

## 📋 Audit Coverage

The skill includes **48 verification checks** across five categories.

| Category | Checks | Focus |
|---|---:|---|
| SEO & Legal | 10 | Sitemap, robots.txt, metadata, privacy and indexing |
| Security & Infrastructure | 9 | HTTPS, secrets, API security, DNS and backups |
| UI & Performance | 10 | Responsiveness, accessibility, speed and images |
| Forms & Tracking | 8 | Validation, spam protection, analytics and payments |
| DevOps & Monitoring | 11 | CI/CD, rollback, logging, monitoring and recovery |
| **Total** | **48** | **Production readiness** |

## 📂 Repository Structure

```text
website-launch-auditor/
│
├── SKILL.md
├── README.md
├── LICENSE
│
├── references/
│   ├── seo-checklist.md
│   ├── security-checklist.md
│   ├── accessibility-checklist.md
│   └── devops-checklist.md
│
├── scripts/
│   ├── check-https.sh
│   ├── check-headers.sh
│   └── check-links.py
│
└── templates/
    └── audit-report.md
```

*Additional folders and scripts can be added as the project evolves.*

## ⚙️ Installation

### Step 1: Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/website-launch-auditor.git

cd website-launch-auditor
```

### Step 2: Add the skill to your AI coding assistant

For Claude Code, place the skill in your project's skills directory:

```text
.claude/
└── skills/
    └── website-launch-auditor/
        └── SKILL.md
```

Other AI coding assistants may use different skill-loading conventions.

## 🚀 Usage

Once the skill is available to your AI coding assistant, use prompts like these:

### 1. Complete website audit

```text
Audit my website using the website-launch-auditor skill.

Check all 48 verification points.
Identify missing configurations.
Prioritize security and production risks.
Generate a detailed audit report.
```

### 2. Security audit

```text
Perform a website security audit.

Check HTTPS, security headers, exposed secrets,
authentication, API security, and dependencies.

Recommend safe fixes.
```

### 3. Performance audit

```text
Analyze website performance.

Check Core Web Vitals, image optimization,
JavaScript, CSS, caching, and mobile responsiveness.
```

### 4. Production readiness

```text
Review my project before production deployment.

Check CI/CD, environment variables, backups,
rollback strategy, monitoring, and post-deployment tests.

Provide a GO / CONDITIONAL GO / NO-GO recommendation.
```

### 5. Fix identified issues

```text
Inspect the audit findings.

Fix all safe issues, update the necessary files,
run available tests, and provide a summary
of changes and remaining risks.
```

## 🛠️ Recommended Tools

| Tool | Purpose |
|---|---|
| Google Lighthouse | Performance and accessibility |
| Google Search Console | SEO and indexing |
| Mozilla Observatory | Security headers |
| OWASP ZAP | Web application security |
| SSL Labs | SSL/TLS configuration |
| WAVE | Accessibility testing |
| GitHub Actions | CI/CD automation |

## 📊 Audit Reporting

Each verification check uses one of four statuses:

- ✅ PASS — Verification completed successfully.
- ❌ FAIL — An issue was identified.
- ⚠️ NOT TESTED — Verification requires additional access or information.
- ➖ N/A — The check does not apply to the project.

The final audit provides:

- Executive summary
- Critical and high-priority findings
- Evidence and recommended fixes
- Remediation tracking
- Production launch recommendation

### Launch Decision

| Status | Meaning |
|---|---|
| GO | No unresolved launch-blocking issues |
| CONDITIONAL GO | Remaining accepted non-critical risks have owners and deadlines |
| NO-GO | Critical security, privacy, availability, or functionality issues remain |

## 🔐 Security & Responsible Usage

- Never expose API keys, passwords, or private tokens.
- Do not execute destructive production changes without authorization.
- Test only websites and infrastructure you own or have permission to assess.
- Validate fixes before deploying to production.
- Obtain appropriate legal review for privacy policies and commercial terms.

## 🤝 Contributions

Contributions and improvements are welcome!

You can contribute by:

1. Reporting bugs or missing checks.
2. Suggesting new verification steps.
3. Improving audit scripts.
4. Adding CI/CD integrations.
5. Sharing real-world production-readiness scenarios.

Please submit an issue or pull request with a clear explanation of your proposed change.

## 🗺️ Roadmap

- [ ] Add automated SEO verification scripts.
- [ ] Add HTTP security header scanner.
- [ ] Add broken-link detection.
- [ ] Integrate Lighthouse CI.
- [ ] Add GitHub Actions workflow.
- [ ] Generate automated HTML audit reports.
- [ ] Add Docker-based testing environment.
- [ ] Introduce configurable audit severity levels.

## 📜 License

This project is intended to be released under the MIT License. See [LICENSE](LICENSE) for details once added.

## ⭐ Support

If this project helps you improve your website launch process, consider giving the repository a ⭐ on GitHub.

---

**Built for developers and DevOps engineers who want to make website launches safer, more reliable, and production-ready.**
:::
