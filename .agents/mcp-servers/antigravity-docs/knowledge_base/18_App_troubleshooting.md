# App troubleshooting
Source URL: https://antigravity.google/docs/troubleshooting

App troubleshootingappAntigravity AppGet startedApp troubleshooting Antigravity App Get startedAntigravity App
Get started
Help and resources
App troubleshooting
Copy Markdown
App troubleshooting
Section titled “App troubleshooting”

Fix common problems with starting the Antigravity App, signing in, and errors you might see in chat.

Quick reference
Section titled “Quick reference”
What you see	Go to
Blank or dark window on launch	App shows a blank window
App times out or closes while starting	App doesn’t finish starting
Download failed during install or update, or the App stops updating	Download or update fails
Browser doesn’t open, sign-in never finishes, or your account can’t sign in	Sign-in doesn’t finish
Sign-in times out on a work network	Sign-in times out behind a proxy
Missing X server or $DISPLAY error on ChromeOS	ChromeOS display errors
Model unavailable, retrying	Model unavailable, retrying
Agent execution terminated due to error	Agent execution terminated due to error

Tip

Many startup and sign-in problems are already fixed in recent releases. Before you try anything else, update to the latest version from the download page.

App shows a blank window
Section titled “App shows a blank window”
Symptom
Section titled “Symptom”

The App opens to a blank or dark window and never loads.

Cause
Section titled “Cause”

A known cause is antivirus or endpoint security software interfering with the App while it loads.

Resolution
Section titled “Resolution”
Update to the latest version from the download page.
If you use antivirus or endpoint security software, allow Antigravity in it.
Quit the App fully and open it again.
If the window is still blank on the latest version, you can’t reach the in-app feedback form, so get help from the FAQ instead. Gemini Enterprise users on macOS can find the App log path in Collect diagnostic logs for support.
App doesn’t finish starting
Section titled “App doesn’t finish starting”
Symptom
Section titled “Symptom”

The App times out while starting, or closes right after you open it.

Cause
Section titled “Cause”

The App runs a background service on your computer. Startup can fail if security software blocks that service or if your disk is full.

Resolution
Section titled “Resolution”
Quit the App fully and open it again.
If you use antivirus or endpoint security software, check that it isn’t blocking Antigravity.
Free up disk space. A full disk can cause the App to crash while writing logs (version 2.40.0 fixed full-disk crashes).
Update to the latest version from the download page.
Download or update fails
Section titled “Download or update fails”
Symptom
Section titled “Symptom”

Installing or updating the App fails with a download error, or the App stops updating.

Cause
Section titled “Cause”

The download was interrupted, or a firewall or proxy on your network blocks the hosts the App uses to check for and download updates. When the update hosts are blocked, the App stops updating without showing an error.

Resolution
Section titled “Resolution”
Download the latest installer directly from the download page and install it.
Upgrading from an older Linux install: See Upgrading from an older Linux install to switch to the auto-updating .deb or .AppImage package.
On a work network, ask your administrator to allow the update and download hosts listed in Network allowlists and mTLS endpoints.
Sign-in doesn’t finish
Section titled “Sign-in doesn’t finish”
Symptom
Section titled “Symptom”

The browser doesn’t open when you click sign in, the App stays on the sign-in screen after the browser says you’re signed in, or the App says your account can’t sign in.

Resolution
Section titled “Resolution”
If the browser doesn’t open, select Copy sign-in link, paste the link into your browser, and finish signing in there.
If the App keeps waiting after you sign in, select Back on the sign-in screen and sign in again.
If the App says your account can’t sign in, check the account requirements for your account type:
Personal Google Account: Why can’t I sign in with my personal Google Account?
Google Workspace account: Can I use Antigravity with my Google Workspace account?
Gemini Enterprise: sign in with Continue with Google using your work account (or Use enterprise SSO (Workforce Identity Federation) for external identity providers), and see Enterprise authentication and Common sign-in and license issues.
If sign-in still fails, select the Having trouble signing in? link on the sign-in screen and send a report with your logs.
Sign-in times out behind a proxy
Section titled “Sign-in times out behind a proxy”
Symptom
Section titled “Symptom”

Sign-in or requests to Antigravity time out on a work network that uses a proxy.

Resolution
Section titled “Resolution”
Windows and macOS: update to the latest version from the download page. The App uses your system proxy settings.
Linux: set the HTTPS_PROXY environment variable (and NO_PROXY for hosts that should skip the proxy), then start the App from that same terminal so it picks them up.
If your network still blocks the connection, ask your administrator to allow the hosts listed in Network allowlists and mTLS endpoints.
ChromeOS display errors
Section titled “ChromeOS display errors”
Symptom
Section titled “Symptom”

Launching Antigravity on ChromeOS fails with a Missing X server or $DISPLAY error.

Resolution
Section titled “Resolution”

Launch Antigravity with Wayland/X11 auto-detection from the Linux Terminal:

antigravity-app --ozone-platform-hint=auto

Missing shared libraries (.tar.gz archive): If launching an extracted .tar.gz build fails with missing Linux shared libraries (such as libnss3 or libnspr4), install the .deb package (sudo apt install ./Antigravity.deb) so apt resolves all required Linux dependencies automatically.

If display errors persist, right-click Terminal in the ChromeOS shelf, select Shut down Linux, reopen Terminal, and launch Antigravity again.

For full Chromebook setup steps (including running in Chrome with no local install), see Installing on ChromeOS.

Errors in chat
Section titled “Errors in chat”
Model unavailable, retrying
Section titled “Model unavailable, retrying”

The model is temporarily busy or the connection had a brief problem, so Antigravity retries automatically and shows a countdown. Reaching your plan’s usage limit shows a separate limit message instead. If retries keep failing, select a different model and try again.

Agent execution terminated due to error
Section titled “Agent execution terminated due to error”

The turn stopped because of an error that Antigravity couldn’t recover from, such as a dropped connection. Send your message again. If it keeps happening in the same conversation, start a new conversation. When you send feedback, include the Error ID if one is shown with the message.

Get help
Section titled “Get help”

If these steps don’t fix the problem, go to Settings > Give Feedback, or type /feedback in the message box. Describe what happened and leave Attach Antigravity server logs turned on. The logs help the team find what went wrong.

If the App won’t open far enough to send feedback, visit the FAQ.

Next steps
Section titled “Next steps”
CLI troubleshooting: Fix PATH, keyring, clipboard, and update problems in the Antigravity CLI.
Antigravity in Gemini Enterprise: Set up business sign-in and network allowlists.
FAQ: Check which accounts can sign in and where Antigravity is available.
Previous
FAQ
Next
Overview
About Google
Google products
Privacy
Terms