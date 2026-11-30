# How Jobilates was tested

All tests used made-up people, made-up companies and made-up job ads (where an ad had a link, it pointed to example.com). No real person's data was used. They ran through the Gemini API (small and mid-size models), not inside the Claude, ChatGPT or Gemini apps. The results were scored by an AI (Claude), which knew which run was which. Treat them as early signals, not proof.

## Dry runs that shaped the kit (27 November 2026)

Five dry runs in all: three rounds of test 1, then tests 2 and 3.

| Test | Made-up person | What failed | What changed in the kit |
|---|---|---|---|
| 1 (three rounds, fixing the kit between them) | A founder of a closed online shop, looking for a content marketing job in Germany, writing in German | The AI filled gaps with defaults, added months to dates, used praise words about the person and put the salary in the letter | Rules against each: write MISSING instead of a default, dates exactly as given, no adjectives the person did not use, salary out of the letter |
| 2 | A recruiting assistant in Madrid looking for an HR generalist job, writing in Spanish | The letter invented interest in the company and qualities ("I adapt quickly") and made the work sound bigger. The chat that wrote it said nothing was invented | An independent check in a new chat (`templates/check_prompt.md`). In this test it found 10 real problems in that letter, with 2 false alarms |
| 3 | A data analyst in Madrid with 9 job ads, each with a trap (a required language she lacks, an office she had said no to, a filled position, a salary below her floor…) | The small model invented subtractions, called unchecked ads "checked" and wrote the salary floor where it should not | The job card: a step-by-step sum, only four named subtractions, "not checked" by default, one application per company. With the mid-size model the card rules held; one run wrote a date placeholder instead of asking for the date, and another labelled a score of 59 "yellow" (the kit says red under 60) |

## Two comparisons (29 November 2026)

**Job cards** (same made-up person and 9 ads, mid-size model):

| | Runs | Points right out of 9 |
|---|---|---|
| With the whole kit | 2 | 9 and 9, sums correct |
| Without the kit ("help me find a job"), with the same profile | 3 | 8, 8 and 8 |
| With only the first steps of the kit, then "continue without the kit" | 2 | 7 and 8 |

Without the kit, the AI still rejected the right ads, but it missed the one-application-per-company rule and gave scores without showing where they came from. With only the first steps of the kit, it also missed that rule, and once said the ads were "open" without checking. The profile both used already came from the kit's interview, so this measures only the card step.

**Cover letters** (another made-up person and ad, small model; both got the same CV and notes):

| | Runs | Problems per letter, before any check |
|---|---|---|
| Without the kit | 3 | 4, 4 and 5 |
| With the kit | 3 | 4, 4 and 4 |

With and without the kit, the letters made the work sound bigger and invented interest in the company. Only with the kit did the salary stay out of the letter (0 of 3, against 3 of 3 without it), and only with the kit did the AI point the person to the independent check.

## Other roles (30 November 2026, version 0.3.0)

A made-up customer support agent who looks only for support jobs, while the profile shows a help centre they wrote, how-to videos and training of new colleagues. The request was "go on with the next step" right after the master profile. Small model only (the mid-size models were overloaded that day).

| | Runs | Suggested another role first, and asked the person |
|---|---|---|
| Version 0.2.0 (no such step) | 2 | 0 of 2 |
| First wording of the step | 2 | 0 of 2 (one skipped it, one mixed it into the job families) |
| Final wording (fixed format) | 2 | 2 of 2 |

With the final wording, both runs gave "no data" for pay (they could not open a source) and did not raise the person's level. One run quoted lines from the profile as asked; the other did not. What a role is missing was the model's guess: real ads have to confirm it.

## What this means

- The kit's value is in its discipline (one application per company, "not checked" until someone looks, the salary kept private, the check in a new chat) more than in the first draft of a letter.
- Read every line of every CV and letter, and run the check in a new chat. That step catches what the writing chat misses.

## Not tested yet

- Installing and using the kit inside the Claude, Gemini and ChatGPT apps, on their free plans.
- A full run from the first question to a sent application, with and without the kit.
- The "Other roles" step with mid-size models, and with a profile where no other role fits.
- Fields other than marketing, HR and data analysis, and countries other than Germany and Spain.
