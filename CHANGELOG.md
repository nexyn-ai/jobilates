# Changelog

## 0.3.0 (2026-11-30): other roles that may fit better
- New first part of module 03, "Other roles that may fit better": before the job families are fixed, the AI compares what the person is looking for with what the master profile shows, and suggests 1 to 3 roles the person did not name. For each: the profile lines that back it up, what is missing, pay only from a public source that was opened (with link and date, otherwise "no data"), the titles used in ads, and any clash with the person's limits. At least two concrete profile lines per role; never a higher level than the experience shows; never a role only for the pay. The person decides for each role (add it, look at real ads first, or leave it), and what they asked for stays. It runs again when the profile changes in a way that matters, or when most cards in a batch score under 60.
- SKILL.md (step 4) and the master profile template (search rules) point to the new step.

## 0.2.0 (2026-11-29): first public version
- New name: Jobilates, a NexYn product. Free, under CC BY 4.0.
- Packaged as an Agent Skill (`skills/jobilates/SKILL.md`): it installs as a skill in Claude and in the Gemini app, as a plugin in Claude Code and as an extension in Gemini CLI. One file with the whole kit for ChatGPT and any other AI app.
- Permission text for the public version: no contact person. The optional learning report is for the person only. Nothing is sent to anyone.
- Job card: "not in the ad" instead of MISSING.
- Removed a sentence that promised results.
- An automatic check (nothing private in the repository) and build on every change, and a release with the downloads for every version tag (GitHub Actions).
- How it was tested, with two comparisons against an AI without the kit: `docs/testing.md`.

## 0.1.8 (2026-11-27)
- New module 11 and `templates/job_card.md`: a batch of job ads becomes short cards, sorted. Before any recommendation the ad is opened to check it is still published, and the person's earlier answers about that company are read. Filters that put an ad out without a score (deal-breakers, place rules per company or country, standing no's). One application per company at a time. Salary from the ad or one sourced figure, compared with the floor only in words. 70 or more: prepared at once or shown first, as the person chose; 60 to 69 one at a time; all the no's closed with one answer. Never an ad from memory.
- Module 03 is now "Search rules and the score": place rules with exceptions, the choice for ads at 70 or more, standing no's with what each covers. The salary factor is clearer (top of the range against the floor).
- Master profile: "Search rules" section. Tracker: "Ads already measured". Two new lessons (an ad can close before anyone looks; a no covers what the person says it covers).
- Fifth dry run (an invented person, in Spanish; 7 rounds on the smallest model, 1 on a mid-size model). Fixed along the way: invented subtractions and totals that did not follow the sum (the card now ends with the result, after a step-by-step sum, and only four named subtractions exist); an ad put out for a missing tool; "checked" for ads nobody opened (the card now starts as "not checked"); a market salary without a source; the floor's figure in the no list; a sector treated as unwanted without the person saying so; a no recorded without asking what it covers. With the mid-size model the card rules held; it wrote a date placeholder instead of asking for the date. A card check in a new chat found 4 of 5 errors left by the smallest model.
- After an independent review: one rule per case (a required language or a refused sector is out; a preferred language or an avoided sector only lowers the score); anchor points for every factor; the cap at 60 on the card; nothing prepared for an ad nobody checked is open; the 70+ choice respected in modules 03, 04 and 08; the tracker attached again in each new chat; a held ad is measured again when the other application ends; the worked example written in full card format, in another field.

## 0.1.7 (2026-11-27)
- Fourth dry run (Spanish, HR, Madrid, v0.1.6): consent in the right language, full score table, no hybrid bonus, salary out of the letter and the own check all worked. Still: the letter invented interest in the company and qualities ("I adapt quickly"), made the work bigger, added places; the author's own check said nothing was invented; the salary for the form was below the top third; the learning report kept the exact salary.
- New: independent check in a new chat with `templates/check_prompt.md` (in the test it found the real inventions the author missed); salary formula with worked examples; no claims of interest or qualities in letters; exact salary never in the learning report; consent date asked, not guessed.
- Marketing notes v0.2 with public sources (27 Nov 2026): job boards in Germany and Berlin, words job ads ask for, salary sources; a section on presenting an own brand with a sensitive topic (the person decides). Germany notes: what the official salary atlas measures.

## 0.1.6 (2026-11-27)
- Third dry run: the consent still came out in English for a German speaker, the AI still filled "public search" and "no change of field" without asking, and once gave a score without the table. Fixed: an instruction to the AI inside the consent block; template fields that say "ask" instead of offering a default; in a hurry, the AI asks all missing limits in one message; the score table is always shown.

## 0.1.5 (2026-11-27)
- Second dry run: fewer inventions, but the AI added the remote bonus for hybrid work, put the salary (and the floor) in the letter, skipped the line-by-line check unless asked, showed the consent in English to a German speaker and said "we save your data". Fixed: remote bonus only for fully remote; salary stays private (new rule 8); the check is mandatory before showing texts, and the person gets one sentence to re-run it; consent shown in the person's language; module 00 says the person keeps their own file.

## 0.1.4 (2026-11-27)
- After a dry run with an invented person: the AI filled gaps with defaults, added months to dates, praise words about the person and the salary in the letter. New rules against each: no defaults (MISSING instead), dates exactly as given, no adjectives the person did not use, exact meaning of numbers, salary in the letter only if the ad asks, a line-by-line check against the master profile before showing CV and letter, list of AI-sounding phrases in English and German, ask for today's date, and say so when the web cannot be checked.
- Scoring: no sector preference given = 5.

## 0.1.3 (2026-11-27)
- Wording made impersonal: no author, year or field behind the examples and lessons.
- Consent: to delete a report, say the date it was sent.
- The bundle is built per person, with the contact filled in, and only outside the kit folder; no generic file in dist/.

## 0.1.2 (2026-11-27)
- Consent rewritten after an independent review: translated faithfully, not summarised; "told not to invent" instead of a guarantee; app memory and saved files named; the learning report is "without your name", and the text says the receiver knows who sent it and that the email stays in the inbox unless deletion is asked; two separate questions.
- "Anonymous" removed elsewhere for the same reason.

## 0.1.1 (2026-11-27)
- Job scoring rebuilt: job families, deal-breakers, six weighted factors, flags, comfort colour, cap of 60 without a direct channel.
- Application: researched salary (top third of the range), saved answers for repeated form questions, form-filling order.
- Interview: one-screen sheet with rules, exact sentences for practical points, "if they ask X" table, four stories, recruiter vs manager questions; audio preparation with a source outline and prompts.
- Daily routine in tracking; how to choose job sites; Germany notes with salary sources and site details.
- New module 10: common mistakes, and their rules.

## 0.1.0 (2026-11-27)
- First draft: instructions for the AI, consent text, ten modules, five templates, marketing field notes, Germany country notes, bundle builder.
- Not yet tested with a real person.
