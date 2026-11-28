---
name: resume-optimizer
description: Optimizes LaTeX resumes from source resumes, career context, LinkedIn/profile exports, optional job descriptions, and optional cover-letter narratives. Use when creating generic or role-targeted dated one-page resumes, improving work experience, skills, and summary sections, rendering LaTeX resumes to PDF, visually checking resume formatting, or preparing a full application packet.
---

# Resume Optimizer

## Materials
Public facts live only in `career/PUBLIC.md`. Read `career/README.md` before editing anything.

Tailored resumes, cover letters, job descriptions, and target companies go under `career/private/applications/`. That folder is gitignored. Start from `PUBLIC.md`, write the tailored files in the private folder, and stop. Do not edit the site, `career/resume.tex`, `career/github.md`, `career/linkedin.md`, or `chatbot/context.md` unless Michael explicitly asks to change public positioning. A positioning edit still cannot name a target employer or say that he is looking.

## Defaults
- Produce a one-page resume unless the user explicitly asks otherwise.
- Date every resume output with today's ISO date in filenames, such as `first_last_resume_company_role_YYYY-MM-DD.tex`.
- Preserve older dated versions as a paper trail. Do not delete, rename over, or overwrite prior dated resumes unless the user explicitly asks.
- Keep claims evidence-backed. Do not invent metrics, production status, users, revenue, scale, or technologies.
- Prefer one strong targeted resume over many variants when the user says they will submit only one.
- Preserve the user's LaTeX style unless changing layout is necessary for readability, ATS parsing, or the one-page constraint.
- If a cover letter or full application packet is requested, use `cover-letter-writer` first and build the resume summary as a compressed version of that letter's thesis.

## Parameters To Infer
- `base_resume`: Existing resume source, preferably `.tex`.
- `context_sources`: Work notes, accomplishment summaries, LinkedIn/profile exports, project docs, or transcripts.
- `target_roles`: Optional job descriptions, role URLs, company pages, or plain-language role goals.
- `mode`: Use `generic` when no target role is provided; use `targeted` when one or more target roles are provided.
- `output_date`: Default to today's ISO date, not the date embedded in an older source filename.
- `page_limit`: Default to `1`.
- `cover_letter_requested`: Default to true only when the user asks for a cover letter, application packet, or narrative source for the summary.

## Workflow
1. Gather inputs:
   - Existing resume source, preferably `.tex`.
   - Work-context notes, accomplishment summaries, project docs, and LinkedIn/profile exports.
   - Optional target job descriptions or role URLs when provided.
2. Choose optimization mode:
   - Generic mode: optimize for the candidate's newest and strongest career content without targeting a specific posting.
   - Targeted mode: optimize for the provided roles while staying truthful to the evidence.
3. Research the company and team if target roles are provided:
   - Review official job descriptions, company pages, team pages, engineering blogs, product blogs, founder/team interviews, podcasts, talks, and hiring/culture posts when available.
   - Extract what the company and specific team appear to value: product philosophy, engineering taste, collaboration style, pace, autonomy, quality bar, customer focus, and repeated technical language.
   - Prefer primary sources and recent sources. Treat podcasts/interviews/blogs as positioning context, not as license to invent claims.
   - Incorporate the signals into resume emphasis, cover-letter narrative, summary options, bolding, and application answers only when supported by the candidate's evidence.
4. Extract role signals if target roles are provided:
   - Responsibilities, required skills, preferred experience, product domain, and repeated language.
   - Translate signals into truthful resume emphasis; do not keyword-stuff.
5. Optimize work experience first:
   - Prioritize the current or most relevant role, then the strongest prior roles.
   - Use accomplishments with action, technical substance, scope, and outcome.
   - Separate confirmed shipped work from POCs, local validation, or planned work.
   - Remove or compress the least relevant job experience before weakening the strongest bullets.
6. Optimize skills second:
   - Align skills with the evidence and target mode.
   - In targeted mode, include role-relevant tools and concepts only when supported by the resume/context.
   - In generic mode, emphasize durable strengths and newest technologies.
7. Generate a cover-letter narrative if requested:
   - Use `cover-letter-writer` to draft the cover letter first.
   - Expect the cover-letter workflow to output raw Markdown, LaTeX, and compiled PDF when rendering is available.
   - Reuse the same evidence, company/team research, and target-role analysis so the letter and resume tell one coherent story.
   - Extract the letter's strongest thesis before writing the resume summary.
8. Write the summary last:
   - Summarize the strongest story after experience, skills, and any cover-letter thesis are settled.
   - Make the summary specific, motivated, and reflective of the actual resume contents.
   - Avoid boilerplate phrases like `passionate software engineer` unless the sentence shows the concrete system area the candidate cares about.
   - When supported by context, compress personal motivation into technical language: product taste, first-principles thinking, agent harness internals, high-quality context for autoregressive models, and building tools the candidate would want to use.
9. Optimize layout:
   - Keep strongest recent experience.
   - Trim older or less relevant bullets before reducing font size aggressively.
   - Keep links, dates, and section headings readable.
10. Render and inspect:
   - Run `scripts/render-resume.sh path/to/resume.tex` from this skill when helpful.
   - Confirm the compiler log says `1 page` or use local PDF metadata.
   - Generate a preview image and inspect it visually for overflow, cramped spacing, broken icons, awkward wraps, and missing skills.
11. If target job URLs include application questions:
   - Look for free-response fields such as project notes, motivation prompts, or screening questions.
   - Draft answers only after the work experience, skills, cover letter, and summary are optimized.
   - Keep answers consistent with the final resume/cover-letter thesis and company/team research.
12. Preserve version history:
   - If editing an older dated resume, copy the current best version forward to today's dated filename before final rendering.
   - Leave older dated `.tex`, `.pdf`, logs, previews, and Markdown companion files in place unless the user explicitly asks to clean them up.
13. Iterate until the PDF is one page and visually clean.

## Bullet Guidance
- Strong bullets should answer: what was built, how it worked, why it mattered.
- For agent roles, emphasize agent loops, orchestration, tools, guardrails, execution environments, evals, traces, judges, feedback loops, and production reliability when supported by evidence.
- For eval/quality roles, emphasize turning ambiguous quality into metrics, datasets, deterministic checks, LLM judges, regression detection, failure-mode analysis, and operational triage.
- For agent-harness work, use `agent harness` directly when the candidate effectively built the loop, tools, context, instructions, guardrails, or execution path that lets an agent work reliably.
- If the user mentions product taste or first-principles thinking, translate it into concrete resume language about product judgment, primitives, context quality, model behavior, and robust systems.
- Avoid vague bullets like "worked on AI" or "improved processes" unless tied to a concrete system or result.

## LaTeX Notes
- Escape special characters such as `&`, `%`, `_`, and `#`.
- If using Tectonic/XeTeX, guard pdfTeX-only commands:

```tex
\usepackage{iftex}
\ifPDFTeX
\pdfgentounicode=1
\fi
```

- FontAwesome icon ToUnicode warnings are usually acceptable if the actual contact text remains selectable and readable.

## Completion Checklist
- Resume `.tex` exists with a dated filename.
- PDF exists with a matching dated filename.
- Today's final resume artifacts use today's ISO date in their filenames.
- Older dated versions were preserved unless the user requested cleanup.
- If a cover letter was requested, raw Markdown, LaTeX, and PDF outputs exist with dated filenames when rendering is available.
- Application questions from job URLs have been identified and answered when present.
- Page count is one unless the user requested otherwise.
- Preview image has been visually inspected.
- Final response names the generated files and any render/setup caveats.
