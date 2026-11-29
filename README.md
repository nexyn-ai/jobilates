# Jobilates

A free job search coach for the AI you already use.

Jobilates is a set of written instructions, packaged as an Agent Skill, that turns Claude, Gemini, ChatGPT or another AI app into a job search assistant:

- It interviews you about your work, one question at a time, and builds a master profile: one file with everything true about your work.
- It scores each job ad you paste as a short card, with the reasons for and against, and lists the ones it recommends you skip.
- For the jobs you pick, it writes a CV and a cover letter from what you told it, in the language of the ad. Then it gives you a check to run in a new chat, to catch what the AI made up.
- It helps you prepare for interviews and write your profiles on job sites.

It never applies, sends emails or creates accounts for you. You read everything and you decide what to send.

Jobilates · a NexYn product · Free, under [CC BY 4.0](LICENSE).

## Install

Download the files from the [latest release](https://github.com/nexyn-ai/jobilates/releases/latest):
- `jobilates-skill-claude_vX.Y.Z.zip`: the skill, for Claude;
- `jobilates-skill-gemini_vX.Y.Z.zip`: the same skill, for the Gemini app;
- `jobilates_vX.Y.Z.md`: the whole kit in one file, for ChatGPT and any other AI app.

| Your AI | How | Who can use it |
|---|---|---|
| Claude (web or desktop app) | First turn on "Code execution and file creation" in Settings > Capabilities. Then Customize > Skills > "+" > "Create skill" > "Upload a skill", and choose the Claude ZIP. In a new chat, write "Start Jobilates". | All plans, Free included ([Anthropic](https://support.claude.com/en/articles/12512176-what-are-skills)) |
| Gemini app (web or Mac) | Open the Skills page > Create > Upload, and choose the Gemini ZIP. In a new chat, write "Start Jobilates". | Personal Google accounts, 18 or older ([Google](https://support.google.com/gemini/answer/18560919)) |
| ChatGPT | Create a project, add `jobilates_vX.Y.Z.md` to the project files, and in a chat inside the project write "Follow the Jobilates file. Start with step 0." Or attach the file in a new chat. | All plans; on Free, up to 5 files per project ([OpenAI](https://help.openai.com/en/articles/10169521-projects-in-chatgpt)) |
| Any other AI app | Attach `jobilates_vX.Y.Z.md` in a new chat, or paste its text, and write "Follow these instructions. Start with step 0." | — |
| Claude Code | `/plugin marketplace add nexyn-ai/jobilates`, then `/plugin install jobilates@nexyn-ai` | Plans that include Claude Code ([Anthropic](https://code.claude.com/docs/en/discover-plugins)) |
| Gemini CLI | `gemini extensions install https://github.com/nexyn-ai/jobilates` | Not for free-tier or Google One users: since 18 June 2026 they have Antigravity CLI instead ([Google](https://geminicli.com/docs/extensions/releasing/)) |
| Other tools that read Agent Skills | Copy the folder `skills/jobilates` into the tool's skills folder. | See your tool's docs and [agentskills.io](https://agentskills.io) |

These steps follow each vendor's help pages as of 29 November 2026. Menus change; if a step looks different, check the linked page. Installing in each app has not been tested yet (see [How it was tested](docs/testing.md)).

## Your data

- Jobilates is text that runs inside your AI app. Your CV, your profile and your chats stay in your account with that app, under its rules. Many AI apps use chats to train their AI unless you switch that off: check that setting.
- NexYn receives nothing. There is no server, no account and no tracking in this kit. GitHub counts how many times each release file is downloaded, without telling us who downloaded it.
- Before anything else, the kit shows you a permission text ([CONSENT.md](skills/jobilates/CONSENT.md)) in your language and waits for your OK.

## Limits

- AI can still get things wrong. That is why every CV and letter comes with a check to run in a new chat. Read every line before you send it.
- No guarantee of interviews or a job. Not legal, tax or career advice.
- Field notes exist only for marketing, and country notes only for Germany. For other fields and countries the AI says so and asks you what you know.

## How it is built

| Path | What it is |
|---|---|
| `skills/jobilates/SKILL.md` | The main instructions for the AI |
| `skills/jobilates/CONSENT.md` | The permission text the AI shows first |
| `skills/jobilates/modules/` | One file per step |
| `skills/jobilates/templates/` | Master profile, job card, company check, interview sheet, tracker, learning report, independent check |
| `skills/jobilates/fields/`, `countries/` | Notes per field and per country |
| `.claude-plugin/` | The plugin and marketplace files for Claude |
| `gemini-extension.json` | The extension file for Gemini CLI |
| `tools/build.sh` | Builds the downloads |
| `tools/check_public.sh` | Looks for things that must never be public: email addresses, phone numbers, keys |
| `.github/workflows/` | Runs the check and the build on every change, and publishes a release with the downloads for every version tag |
| [docs/testing.md](docs/testing.md) | How it was tested, with the results |
| [CHANGELOG.md](CHANGELOG.md) | What changed in each version |

Made by NexYn with AI-assisted tools, as an example of the kind of automation NexYn builds for small businesses: [nexyn-ai.com](https://nexyn-ai.com).

## Feedback

Found a mistake, or want notes for your field or country? Open an [issue](https://github.com/nexyn-ai/jobilates/issues). Anyone can read issues: do not post your CV, your name or other personal data.

---

Jobilates · a NexYn product · Not affiliated with Anthropic, OpenAI or Google.
