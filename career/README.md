# Career files

`PUBLIC.md` is the only public career note. The site, the public resume, GitHub, LinkedIn, and the chatbot are updated from that file, in the same change as the fact. The profile page itself stays in `mbertagna/mbertagna`. The sync workflow copies the first-person section of `github.md` there after a push to `main`.

`private/` is gitignored. Job descriptions, target companies, cover letters, tailored resumes, notes, and older sources stay there. Public edits do not read that folder. Application work may read `PUBLIC.md` and `private/`. It writes under `private/applications/` and does not edit the site, the public resume, `github.md`, `linkedin.md`, or `chatbot/context.md`.

A theme from an application reaches `PUBLIC.md` only when Michael asks to change the positioning. That edit still cannot name an employer or say that he is looking.

The phone number in `PUBLIC.md` is for the resume PDF only. The site, GitHub, LinkedIn paste, and chatbot use the alumni email and the public links.

`chatbot/context.md` is the bot's view of the public site (About, projects, publications, contact, and site links). It is stored in Workers KV, not in the script binding. When those pages change, update `context.md` and run `terraform apply` in `chatbot/terraform` to upload the new text and redeploy the Worker.
