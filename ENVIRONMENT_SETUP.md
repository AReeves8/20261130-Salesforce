# Salesforce Developer Environment Setup

Set up your machine for Apex development: Git, the Salesforce CLI, VS Code, and its
Salesforce extensions. Do this **before Week 3 Tuesday's lecture**. It takes about 35
minutes, most of it waiting for downloads. When you're done, continue with
[Connect VS Code to Your Org](CONNECT_VSCODE_TO_ORG.md).

## What you're installing, and why

| Tool | What it does | Needed for |
|---|---|---|
| **Git** | Version control on your machine | Every code week. Assignments are submitted as GitHub repositories |
| **Node.js (LTS)** | JavaScript runtime | Installing the CLI with npm (below); LWC tests in Week 7 |
| **Salesforce CLI (`sf`)** | Command line for projects, org logins, deploys, and running Apex | Everything. VS Code's Salesforce commands call it underneath |
| **Java JDK** | Runs the Apex language server in VS Code | Autocomplete, error highlighting, and go-to-definition for Apex |
| **Visual Studio Code** | The editor | Everything |
| **Salesforce Extension Pack** | Salesforce commands, Apex/LWC/Aura/Visualforce support | Everything |

**Before you start:**
- You need permission to install software on your machine.
- Install in the order below. The CLI needs Node, and the extensions need Java and the
  CLI.

---

## 1. Git

**Windows** (PowerShell):
```powershell
winget install --id Git.Git -e
```
Or download *Git for Windows* ([LINK](https://git-scm.com/install/windows)) and accept the defaults. The
defaults include **Git Credential Manager**, which handles GitHub sign-in later.

**macOS:**
```bash
xcode-select --install      # installs Apple's command-line tools, including Git
# or, with Homebrew:
brew install git
```

**Then, on every OS,** tell Git who you are. Use the email address on your GitHub
account.
```bash
git config --global user.name "[YOUR_NAME]"
git config --global user.email "[YOUR_GITHUB_EMAIL]"
git config --global init.defaultBranch main
```

**GitHub account:** create one if you don't have one. Choose a professional username;
employers will see it on your assignment repositories.

---

## 2. Node.js (LTS)

Install the **LTS** (long-term support) version, not "Current."

**Windows:**
```powershell
winget install --id OpenJS.NodeJS.LTS -e
```
**macOS:**
```bash
brew install node
```
Or use the official installer: *Node.js downloads* ([LINK](https://nodejs.org/en/download)).

---

## 3. Salesforce CLI (`sf`)

**Pick one install method and stick to it.** Two copies of `sf` on the same machine
cause confusing version problems.

**Option A: npm** (same command on every OS):
```bash
npm install @salesforce/cli --global
```
**Option B: the installer** (`.exe` for Windows, `.pkg` for macOS), from *Salesforce
CLI* downloads in the *Salesforce CLI Setup Guide* ([LINK](https://developer.salesforce.com/docs/platform/sfdx-setup/guide/sfdx-setup-intro.html)).

**Close and reopen your terminal,** then check:
```bash
sf version
```
You should see `@salesforce/cli/2.x.x …`.

**Keep it current.** Salesforce releases CLI updates weekly. Update at least once a week:
- npm install: `npm update --global @salesforce/cli`
- Installer: `sf update`

> **Never use the old `sfdx` command or `sfdx force:*` commands** you'll see in older
> tutorials. `sf` replaced them. For example, `sfdx force:source:deploy` is now
> `sf project deploy start`.

---

## 4. Java JDK

The Apex language server in VS Code runs on Java. Install a JDK version the
extension supports. The *Java Setup* page in the *Salesforce Extensions for Visual
Studio Code* documentation lists them ([LINK](https://developer.salesforce.com/docs/platform/sfvscode-extensions/guide/java-setup.html)).
**JDK 21** is a safe choice.

**Windows:**
```powershell
winget install --id EclipseAdoptium.Temurin.21.JDK -e
```
**macOS:**
```bash
brew install --cask temurin@21
```
If either package name isn't found, run `winget search Temurin` or `brew search
temurin` to find the current name.

Check it:
```bash
java -version       # should mention version 21 (or the version you installed)
```

---

## 5. Visual Studio Code

**Windows:**
```powershell
winget install --id Microsoft.VisualStudioCode -e
```
**macOS:**
```bash
brew install --cask visual-studio-code
```
Or download it from the *Visual Studio Code* site ([LINK](https://code.visualstudio.com/download)).

**Let VS Code run from a terminal,** which saves time all program long:
- Windows: the installer adds `code` to your PATH (leave that option checked).
- macOS: open VS Code → Command Palette (`Cmd+Shift+P`) → **Shell Command: Install
  'code' command in PATH**.

```bash
code --version
```

---

## 6. VS Code extensions

**Required: Salesforce Extension Pack** (publisher: Salesforce). Install it from the
Extensions view (`Ctrl+Shift+X` / `Cmd+Shift+X`; search *Salesforce Extension Pack*),
or from a terminal:
```bash
code --install-extension salesforce.salesforcedx-vscode
```
It installs a bundle: Apex, Lightning Web Components, Aura, Visualforce, the
Replay Debugger, and the core Salesforce CLI integration.

> There's also a **Salesforce Extension Pack (Expanded)** with extra formatting and
> linting tools. Either works for this program *(instructor: state which one you
> want trainees to install)*.

**Recommended:** the same list every SFDX project suggests in
`.vscode/extensions.json`. VS Code offers to install them when you open a project.
```bash
code --install-extension redhat.vscode-xml           # metadata XML files
code --install-extension esbenp.prettier-vscode      # code formatting
code --install-extension dbaeumer.vscode-eslint      # JavaScript/LWC linting (Week 7)
code --install-extension financialforce.lana         # Apex Log Analyzer (Week 4 debugging)
```

**AI assistant: Agentforce Vibes** (the Platform Developer exam calls it *Agentforce
for Developers*). Search *Agentforce Vibes* in the Extensions view and install the one
published by Salesforce. Follow its sign-in prompts *(instructor: confirm the current
install and sign-in steps)*. Follow the program's AI-use policy for assignments.

**Restart VS Code** after installing extensions.

---

## 7. Check everything

Run these in a **new** terminal. Every command should print a version, not an error.
```bash
git --version
node --version          # an LTS version (even-numbered, such as v22 or v24)
sf version
java -version
code --version
code --list-extensions | grep -i salesforce            # macOS / Git Bash
code --list-extensions | Select-String salesforce      # PowerShell
```
If one fails, see **Troubleshooting** at the end.

---

## 8. Connect Git to GitHub (one-time check)

You'll push your first repository in class. To make sure authentication works first:
- **Windows:** Git Credential Manager came with Git. The first `git push` opens a
  browser sign-in to GitHub.
- **macOS:** install the GitHub CLI (`brew install gh`), then run `gh auth login` and
  choose **HTTPS** and **Login with a web browser**.

GitHub doesn't accept your account password for Git over HTTPS. **Never paste a
personal access token into a file or commit it.**

---

## Next: connect VS Code to your org

Everything is installed. Continue with
[Connect VS Code to Your Org](CONNECT_VSCODE_TO_ORG.md) to create a project, authorize
your org, and run your first Apex.

---

## Troubleshooting

| Symptom | Fix |
|---|---|
| `sf`, `code`, `git`, or `java` is "not recognized" / "command not found" | Close **every** terminal and VS Code window, then reopen. New installs only reach new terminals. Still failing: reinstall, and make sure "add to PATH" is checked |
| PowerShell: *"sf.ps1 cannot be loaded because running scripts is disabled"* (npm install) | Use Command Prompt or Git Bash for `sf`, or reinstall the CLI with the installer (Option B). Changing PowerShell's execution policy may need IT approval on a managed laptop |
| `sf version` shows an old version, or two different versions | Two installs (npm and installer). Uninstall one: `npm uninstall --global @salesforce/cli`, or remove the installed app |
| A Java error from the Apex extension, or no Apex autocomplete | Java is missing or an unsupported version. Install a supported JDK, then set **Settings → search `salesforcedx-vscode-apex.java.home`** to the JDK's folder and reload the window |
| `git push` asks for a password | Sign in through the browser prompt (Windows) or `gh auth login` (macOS). Account passwords don't work |
| Corporate laptop blocks installs | Tell the instructor before class, not during it |

Problems creating a project, connecting to your org, or running Apex are covered in
[Connect VS Code to Your Org](CONNECT_VSCODE_TO_ORG.md).
