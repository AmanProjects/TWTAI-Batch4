# Setup Guide — AI-Powered Documentation Mastery
## Tech Writer's Tribe | Prerequisites and Installation

**Read this guide once before installing anything.** Plan for about 45–60 minutes the first time through.

---

## Before You Start: Required Prerequisites

Before beginning the workshop, install and confirm the following tools and accounts:

| # | Requirement | Why it's required |
|---|-------------|------------------|
| 1 | Cursor IDE | Your editor for writing, reading project files, and working with MCP-related projects |
| 2 | Node.js 18+ (LTS recommended) | Required to build and run the sample project and MCP exercises |
| 3 | Git | Required to clone the training repository and manage your work |
| 4 | GitHub account | Needed to access the course repo and publish work when required |
| 5 | Atlassian account | Required for the Atlassian MCP exercise in Module 5 (Jira/Confluence access) |
| 6 | Claude Code CLI | The CLI used throughout the workshop for skills, plugins, and agent workflows |
| 7 | Course training repo | The workshop materials, sample project, and starter exercise files |

> You need both Cursor and Claude Code CLI. They are separate tools. Cursor is for editing files; Claude Code is the command-line AI shell used in the course.

---

## System Requirements

| Requirement | Minimum | Recommended |
|---|---|---|
| OS | macOS 12+, Windows 10+, Ubuntu 20.04+ | macOS 14+ or Ubuntu 22.04+ |
| RAM | 8 GB | 16 GB |
| Storage | 5 GB free | 10 GB free |
| Internet | Stable broadband | Required throughout the course |

> **Windows users:** Use [Windows Terminal](https://aka.ms/terminal) or [Git Bash](https://git-scm.com/downloads) instead of Command Prompt.

---

## Step 1 — Install Cursor IDE

1. Go to [cursor.com](https://cursor.com)
2. Download the installer for your OS and run it
3. Launch Cursor and sign in with GitHub or Google

**Recommended extensions**:
- Markdown All in One
- YAML
- GitLens

**Verify:** Cursor opens and you can create a new file.

---

## Step 2 — Install Node.js (LTS)

### macOS
- Download the LTS installer from [nodejs.org](https://nodejs.org)
- Or install via Homebrew: `brew install node`

### Windows
1. Download the LTS Windows Installer (.msi)
2. Run it and check "Automatically install necessary tools"
3. Close and reopen your terminal

### Linux (Ubuntu/Debian)
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
```

**Verify:**
```bash
node --version
npm --version
```

If `node` is not found, close and reopen the terminal.

---

## Step 3 — Install Git

### macOS
```bash
git --version
```
If not installed, use the prompt or run `brew install git`.

### Windows
1. Download from [git-scm.com/download/win](https://git-scm.com/download/win)
2. During install, choose "Git from the command line and also from 3rd-party software"
3. Choose "Checkout Windows-style, commit Unix-style"

### Linux
```bash
sudo apt-get install git
```

### Configure Git
```bash
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
```

**Verify:** `git --version`

---

## Step 4 — Create a GitHub Account

If you don't already have one, sign up at [github.com](https://github.com) and verify your email.

---

## Step 5 — Create an Atlassian Account

This is needed for the Atlassian MCP exercise in Module 5.

1. Go to [id.atlassian.com](https://id.atlassian.com/)
2. Use a personal Atlassian account you control
3. If needed, create or join a Jira project and Confluence space for the workshop
4. Keep your login ready for the Claude Code authorization flow

> Use a personal account or a sandbox/test workspace you control. Do not rely on a work-only account if your employer restricts third-party access or app authorization.

> If you are not using the Atlassian exercise yet, you can skip this for now.

---

## Step 6 — Install Claude Code CLI

Open a terminal and run:

```bash
npm install -g @anthropic-ai/claude-code
```

**Windows permissions error?** Open Windows Terminal as Administrator and re-run.

**macOS `EACCES` error?** See Troubleshooting below.

**Verify:**
```bash
claude --version
```

If `claude` is not found, close and reopen your terminal.

### Sign in / Authenticate
```bash
claude
```

Follow the prompts to sign in to your Claude/Anthropic account.

---

## Step 7 — Clone the Training Repo

```bash
cd ~/Documents
git clone https://github.com/AmanProjects/TWTAI-Batch4.git
cd TWTAI-Batch4
```

Open the folder in Cursor: File → Open Folder… and select `TWTAI-Batch4`.

---

## Step 8 — Build the Sample Project

```bash
cd sample-project
npm install
npm run build
```

**Verify the server starts:**
```bash
node dist/index.js
```

Press `Ctrl+C` to stop. If it started without errors, you're done.

---

## Step 9 — Full Environment Check

Run all of these. Each one should pass:

```bash
node --version
npm --version
git --version
claude --version
cd ~/Documents/TWTAI-Batch4/sample-project && npm run build
claude
```

All green? You're ready.

---

## Troubleshooting

### `node: command not found`
Close and reopen the terminal. On Windows, restart your machine.

### `npm install -g` fails with `EACCES` on macOS
Use a user-local npm prefix:

```bash
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zshrc
source ~/.zshrc
```

### `claude: command not found` after install
Check your npm prefix and add the bin folder to your `PATH`.

```bash
npm config get prefix
```

### Git authentication error
Install and authenticate the GitHub CLI:

```bash
brew install gh        # macOS
winget install gh      # Windows
gh auth login
```

### Atlassian MCP authorization fails
- Sign in with the correct Atlassian account
- Confirm you have access to the target Jira project or Confluence space
- Re-run `claude` and complete the browser authorization flow
- If needed, use a personal or sandbox account you control

### Cursor AI keeps interrupting focus
Toggle Cursor AI off in chat or disable inline suggestions in Settings.

---

## Quick Reference Card

```text
TOOL          VERIFY WITH                                 EXPECTED
Cursor        open the app                                window opens
Node.js       node --version                              v18+
npm           npm --version                               9+
Git           git --version                               2.x
Claude Code   claude --version                            any version
GitHub        github.com account                           active account
Atlassian     id.atlassian.com account                    active Jira/Confluence access
Repo          cd ~/Documents/TWTAI-Batch4 && ls           lists folders
Sample proj   cd sample-project && npm run build           no errors
```

---

*Tech Writer's Tribe | AI-Powered Documentation Mastery | Setup Guide v1.0 (Batch 4)*
