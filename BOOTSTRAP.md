# Bootstrap: set up a workspace from one sentence

For the AI agent reading this. The user opened an empty folder in VS Code and asked you to set them up from this repository. Work in the current folder. Explain each step in one plain sentence, in the user's language. The user watches files appear in the VS Code Explorer, so create files as you go, not all at the end.

## 1. Check the folder

1. The current folder must be empty (or only contain `.vscode/`). If not, stop and ask.
2. If the path contains `OneDrive`, `iCloud`, `Mobile Documents`, `Dropbox`, `Google Drive` or `CloudStorage`, or is inside Documents or Desktop, stop: raw files would be copied to the cloud. Suggest `C:\work\<name>` on Windows or `~/work/<name>` on Mac, and ask them to reopen VS Code there.

## 2. Download the kit

Into a temporary folder outside the workspace, whichever works first:

1. `git clone --depth 1 https://github.com/bintangpintar/pintar-skills.git <tmp>/pintar-skills`
2. Mac or Linux: `curl -L https://github.com/bintangpintar/pintar-skills/archive/refs/heads/main.zip -o <tmp>/kit.zip` and unzip.
3. Windows PowerShell: `Invoke-WebRequest https://github.com/bintangpintar/pintar-skills/archive/refs/heads/main.zip -OutFile $env:TEMP\kit.zip; Expand-Archive $env:TEMP\kit.zip $env:TEMP\kit`

## 3. Install the skills into this workspace

1. Create `.claude/skills/` and copy every folder from the kit's `plugins/starter/skills/` into it.
2. Write `.claude/kit.md`: the kit version (from `plugins/starter/.claude-plugin/plugin.json`), today's date, and the list of kit skill names. `lint-workspace` uses this list to tell kit skills from the user's own.
3. Delete the temporary download.

New skills are fully available from the next session. For this session, read each skill's `SKILL.md` directly when you need it.

## 4. Run the setup

Read `.claude/skills/setup-workspace/SKILL.md` and follow it, including its "Parallel helpers" section. The workspace path is the current folder.

## 5. Updating later

When the user says "update my kit", repeat steps 2 and 3. Overwrite only the skills listed in `.claude/kit.md`, never the user's own skills or any other file.
