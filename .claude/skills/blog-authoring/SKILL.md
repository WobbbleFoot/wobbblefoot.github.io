---
name: blog-authoring
description: How to add or edit blog posts and project entries on this site, covering file naming, front matter, tags, drafts, code blocks, images and the pre-publish checklist. Use when creating or changing anything in src/content/.
---

# Blog and project authoring

## Who writes
Only wobbblefoot writes posts. Never draft, extend or publish a post unprompted.
Never invent experiences, opinions or facts for wobbblefoot.

## A new post
1. Create src/content/blog/YYYY-MM-DD-short-slug.md
2. Front matter:
   - title         required, 80 characters at most
   - description   required, 20 to 160 characters, one sentence
   - pubDate       required, YYYY-MM-DD
   - updatedDate   optional
   - tags          0 to 5, lowercase, hyphenated
   - draft         true until ready
   - cover         optional, name of a drawing in src/ascii/
   - coverAlt      required when cover is set
3. Write the body in Markdown. Start headings at ##.
   The layout sets the single h1 from the title.

## Conventions
- Tags: reuse an existing tag before creating one. List current tags first.
- Code blocks always name a language. Use text for output and ascii for drawings.
- Keep code lines to 72 characters where possible.
- Images must be wobbblefoot's. Convert them with tools/img2ascii.mjs or put
  the file in src/assets/. Alt text is required either way.
- Internal links are root-relative with a trailing slash, such as /blog/slug/.
- External links are plain Markdown. The layout adds rel attributes.
- A pushed draft is public in the repository. Remind wobbblefoot.

## A new project
Create src/content/projects/slug.md with title, summary, status, started,
and optional repo, live, stack, featured, draft.
The body is optional. A detail page is generated only when there is a body.
The projects nav link and home section appear once one entry exists.

## Before publishing
- [ ] draft is false
- [ ] pnpm build passes. Schema errors are build errors.
- [ ] Page checked at 360 and 1280 px
- [ ] The description reads well on its own, because the feed and search results show it
- [ ] No private information and no secrets in code samples
- [ ] wobbblefoot has read the final text
