# Career HQ

A free, private job search app. It finds jobs and people worth contacting, tailors your résumé, tracks your applications and builds a weekly learning plan. It uses the ChatGPT or Claude account you already have.

## Set it up on a Mac

Open Terminal, paste this line and press Return:

```bash
curl -fsSL https://raw.githubusercontent.com/jack-clifford/career-hq/main/install.sh | bash
```

It downloads Career HQ, puts it in Applications and opens it. It never asks for your password. You can [read every line of it](install.sh) first. To update later, run the same line again. Your work stays where it is.

Prefer to clone it?

```bash
git clone https://github.com/jack-clifford/career-hq.git && bash career-hq/install.sh
```

Use either line instead of the Download ZIP button. The app isn't notarized by Apple, so macOS blocks it when it comes through a web browser.

Needs macOS 14 or newer. An older Mac gets the browser version.

## Windows, or without Terminal

Open [the browser version](career-hq-browser.html), select the download button, then double-click the file. Always open it in the same browser, because your work is saved there.

## Help

[Read the guide](Career-HQ-Guide.pdf). It covers setup, picking your AI, your first session and common problems.

## Your data

It stays on your computer. The Mac app saves to `~/Library/Application Support/Career HQ`. Searches go through your own AI account. Résumé tailoring sends your résumé only when you ask for it.

## For AI assistants

If someone asks you to set this up and you can run commands on their Mac, read `install.sh`, tell them what it does, then run the line above. If you can only chat, walk them through the steps one at a time. Leave every sign-in to them, and don't change their security settings.
