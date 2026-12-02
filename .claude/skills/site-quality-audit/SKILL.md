---
name: site-quality-audit
description: Runs the full quality audit for this site, covering build, types, ASCII lint, overflow at seven widths, accessibility, security-policy violations, console errors, links, budgets, the intro and the arcade. Use before any deploy or when asked to audit, QA or check the site.
---

# Site quality audit

Run the steps in order. At the first failure, stop, report it, fix the cause and restart.

1. pnpm install --frozen-lockfile
2. pnpm lint:ascii
3. pnpm build, which includes astro check
4. pnpm preview, then pnpm test against it:
   - smoke: every route returns 200, and an unknown route shows the custom 404
   - overflow: no horizontal scroll at 320, 360, 390, 768, 1024, 1280, 1920
   - a11y: zero axe violations on home, archive, article, projects, 404
   - policy: zero securitypolicyviolation events and zero console errors
   - origins: every network request is same-origin
   - motion: with reduced motion emulated, nothing animates
   - intro: plays once per session, ends within 1.2 s, any key removes it,
     and is absent with reduced motion
   - arcade: opens from the cursor, Esc closes it, focus returns to the cursor
   - hidden: no visible text on any page names the games, sound or bug hunt
5. Check budgets from the build report against CLAUDE.md.
6. Run Lighthouse mobile on /, /blog/ and one article. Record LCP, CLS, TBT.
7. Check that new prose in the diff follows .claude/skills/unslop/SKILL.md.
8. Report a table of check, result and evidence.
9. List the manual checks in checklist.md that still need wobbblefoot.

Never change a test, a budget or the policy to make this pass.
Never deploy. Report and wait.
