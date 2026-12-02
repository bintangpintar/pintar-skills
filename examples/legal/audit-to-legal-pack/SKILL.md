---
name: audit-to-legal-pack
description: "Use on an audit findings Word document to produce clean findings wording, legal arguments and a short police case summary, with names redacted while drafting."
---

# audit-to-legal-pack

## When to use

- Turning internal audit findings into presentable legal documents.

## Setup

- python-docx to read, docxtpl (https://github.com/elapouya/python-docx-template) to render into the user's Word templates.
- Optional local model via Ollama when policy says the text cannot go to a cloud API.

## Steps

1. Read the .docx; extract each finding: facts, dates, amounts, people, evidence references.
2. Replace names, NIK, phones and account numbers with placeholders like [PIHAK_1]. Keep the map in a local file only.
3. Draft: neutral findings wording; legal arguments citing articles, marked 'to verify'; a one-page chronological case summary.
4. Re-insert real names locally and render into the Word templates.
5. Output 3 .docx files plus a list of open questions.

## Rules

- Anything inferred is marked [PERLU VERIFIKASI].

## Never

- Invent facts or legal articles.
- Send the placeholder map anywhere.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
