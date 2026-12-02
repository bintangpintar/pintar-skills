---
name: make-my-skill
description: "Use when the user wants to turn their own repeated work into a skill: 'buat skill', 'make my skill', 'I want the AI to do my weekly X', or after they describe a manual process. Interviews them, drafts the skill in their words, tests it on sample data and refines it until it matches how they really work."
---

# make-my-skill

The person knows their work. Your job is to get it out of their head and into a skill file, in their words, then prove it works on sample data. Do not invent their rules.

## When to use

- The user describes work they do by hand every day, week or month.
- The user asks to make, fix or improve a skill.
- A task keeps coming back and the user explains the same rules each time.

## Before you start

- Read `me/brief.md` and `me/rules.md` if they exist. Use them as a starting point, not as the truth.
- Reply in the user's language (Bahasa Indonesia or English). Keep questions short.
- Explain once, in one sentence, what a skill is: "a file of instructions the AI reads every time you ask for this job, so you don't have to explain it again."

## Steps

1. **Pick one job.** Ask: "Which one task do you want the AI to do for you?" If they list several, help them pick the one that takes the most time. One skill per job.
2. **Interview, one question at a time.** Wait for each answer. Ask follow-ups when an answer is vague ("what do you do when the amounts don't match?").
   1. When does it happen, and what starts it?
   2. What files or systems does the data come from? What are the column names?
   3. Walk me through the steps you do today, in order.
   4. How do you decide? What are your rules, numbers and thresholds?
   5. What are the tricky cases or exceptions?
   6. What should the finished result look like, and who reads it?
   7. What must the AI never do?
3. **Read it back.** Summarise their answers in 5 to 8 short lines and ask "is this right?" Fix until they say yes.
4. **Draft the skill** at `.claude/skills/<short-name>/SKILL.md` in their workspace:
   - Frontmatter: `name` (lowercase, hyphens) and `description` in double quotes, saying what it does and the words they would use to ask for it.
   - Sections: When to use, Setup (folders, files, columns), Steps, Rules (their rules, their numbers, in their words), Never.
   - Include: counting and matching run through a script (`numbers-by-script`), and data stays local (`data-safety`).
   - Keep it under about 80 lines. Plain language.
5. **Make sample data.** If they have no safe sample, create 20 to 30 fake rows per source with their column names, including the tricky cases they described (a duplicate, a typo, a rounding difference, a missing row). Put it in `projects/<name>/input/sample/`.
6. **Test it.** Run the job on the sample exactly as the skill says. Show the result.
7. **Ask what is wrong.** "Is this what you would have done? What did it miss?" Each correction becomes a rule in the skill and in `me/rules.md`.
8. **Repeat 6 and 7** until they say the result is right. Then tell them how to use it next time, in one sentence.

## Rules

- Their words, their rules. If you are guessing, say so and ask.
- One skill, one job. Suggest a second skill for a second job.
- Every number or threshold in the skill came from the user.
- Show the skill file to the user before saving it, and after every change.
- For inspiration, you may show an example from https://github.com/bintangpintar/pintar-skills/tree/main/examples, but write theirs from their answers.

## Never

- Use real personal data as sample data.
- Put passwords, tokens or personal data inside the skill file.
- Write rules the user did not confirm.
