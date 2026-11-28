---
name: cover-letter-writer
description: Creates evidence-backed, dated cover letters from a resume, career context, LinkedIn/profile exports, and optional job descriptions. Use when writing cover letters, full application packets, or a narrative source that a resume summary should compress.
---

# Cover Letter Writer

## Materials
Public facts live only in `career/PUBLIC.md`. Read `career/README.md` before editing anything.

Cover letters and other application files go under `career/private/applications/`. That folder is gitignored. `signature.png` is in `career/private/` when present. Do not edit the site, `career/resume.tex`, `career/github.md`, `career/linkedin.md`, or `chatbot/context.md` unless Michael explicitly asks to change public positioning. A positioning edit still cannot name a target employer or say that he is looking.

## Defaults
- Always produce both raw Markdown and LaTeX cover-letter outputs, then compile the LaTeX to PDF when a LaTeX renderer is available.
- Date cover-letter outputs with today's ISO date in filenames, such as `first_last_cover_letter_company_role_YYYY-MM-DD.md`, `.tex`, and `.pdf`.
- Preserve older dated versions as a paper trail. Do not delete, rename over, or overwrite prior dated cover letters unless the user explicitly asks.
- Do not print the date in the letter unless the user asks for a visible date.
- Use a concise, specific, human voice. Avoid generic admiration, buzzword lists, and restating the resume.
- Keep claims evidence-backed. Do not invent metrics, production status, scale, users, or technologies.
- Prefer one strong letter when the user is applying to closely related roles at the same company.

## Parameters To Infer
- `base_resume`: Existing resume source or rendered resume.
- `context_sources`: Work notes, accomplishment summaries, LinkedIn/profile exports, project docs, or transcripts.
- `target_roles`: Optional job descriptions, role URLs, company pages, or plain-language role goals.
- `mode`: Use `generic` when no target role is provided; use `targeted` when target roles are provided.
- `output_date`: Default to today's ISO date, not the date embedded in an older source filename.
- `formats`: Default to raw Markdown plus LaTeX/PDF.
- `signature_image`: Optional local image path for LaTeX signature blocks. If missing, keep the cover letter compilable with a typed signature fallback.

## Workflow
1. Gather inputs:
   - Resume source or latest resume PDF.
   - Career context and newest accomplishments.
   - Optional job descriptions, company pages, or role URLs.
2. Choose mode:
   - Generic mode: write a reusable professional narrative around the candidate's strongest current work.
   - Targeted mode: extract company mission, role responsibilities, repeated language, and fit signals.
3. Research the company and team in targeted mode:
   - Review official job descriptions, company pages, team pages, engineering blogs, product blogs, founder/team interviews, podcasts, talks, and hiring/culture posts when available.
   - Extract what the company and specific team appear to value: product philosophy, engineering taste, collaboration style, pace, autonomy, quality bar, customer focus, and repeated technical language.
   - Prefer primary sources and recent sources. Treat podcasts/interviews/blogs as positioning context, not as license to invent claims.
   - Use these signals to shape motivation, examples, tone, and application-question answers while keeping every claim evidence-backed.
4. Build the narrative spine:
   - Why this company or role area is compelling.
   - What the candidate has built that maps directly to the role.
   - What technical judgment or taste the candidate would bring.
   - Why now.
5. Draft the letter:
   - Open with a specific motivation, not a generic application sentence.
   - Use one or two compact body paragraphs with concrete evidence.
   - Close with confidence and interest in discussing the work.
6. Write outputs:
   - Save the raw letter as Markdown for easy copy/paste.
   - Save a matching LaTeX version for PDF generation.
   - Use the user's existing cover-letter LaTeX style when available.
   - Include a signature image in LaTeX when provided, but do not break compilation if the image is missing.
   - If editing an older dated letter, copy the current best version forward to today's dated filename before final rendering.
   - Leave older dated Markdown, LaTeX, PDF, logs, and previews in place unless the user explicitly asks to clean them up.
7. If the letter will feed a resume summary:
   - Identify the one-sentence thesis of the letter.
   - Compress it into a resume summary focused on motivation, technical depth, and target fit.
8. If job URLs include application questions:
   - Find free-response questions such as project notes, motivation prompts, or additional screening questions.
   - Draft answers after the resume, cover letter, and resume summary have been optimized so answers align with final positioning and company/team research.

## Agent-Systems Guidance
- For agent harness roles, emphasize agent loops, tools, guardrails, execution environments, model behavior, orchestration, and products other engineers can extend.
- For agent evaluation and quality roles, emphasize evaluation frameworks, datasets, LLM judges, deterministic checks, feedback loops, failure modes, regressions, and measurable reliability.
- When supported by evidence, use the phrase `agent harness` directly.
- Make passion concrete: describe the candidate's interest in making agents reliable, useful, inspectable, and shippable, rather than simply saying they are passionate.
- When relevant, include the candidate's product taste and first-principles style:
  - Good instinct and high standards for product taste because they build things they would want to use.
  - First-principles reasoning about the primitives of agent systems, including that LLMs are autoregressive.
  - Interest in loading agents with great context, structured tools, and high-signal state to improve behavior and reduce wasted output tokens.
  - Genuine motivation to understand the internals of Cursor because Cursor helped them through grad school and personal projects.

## Quality Checklist
- The letter has a specific thesis.
- Each paragraph adds new evidence or motivation.
- Role language is used truthfully and naturally.
- The letter does not duplicate the resume bullet-by-bullet.
- Any resume summary derived from the letter is shorter, sharper, and less generic than the letter.
