# Android Studio
Source URL: https://antigravity.google/docs/ide/extensions/android-studio

Android Studio - IDE ExtensionsideIDE ExtensionsGet StartedAndroid Studio - IDE Extensions IDE Extensions Get StartedIDE Extensions
Get Started
IDE extensions
Android Studio
Markdown
Android Studio
Section titled “Android Studio”

In Android Studio, Antigravity is available directly via the ACP Registry.

Prerequisites
Section titled “Prerequisites”

Ensure that you meet the following prerequisites before installing the agent:

Android Studio: An Android Studio release with Bring Your Own Agent (ACP) support.
Antigravity entitlement: A Google Account with any Antigravity plan (including the free tier) or Gemini Enterprise (enterprise support is in Preview).
Installation and setup
Section titled “Installation and setup”

To start a session:

Open the Agent tool window.
Click the agent picker at the top of the panel and choose Google Antigravity. If it isn’t installed yet, Android Studio installs it for you.
Sign in when prompted.
Type a prompt. The model and thinking level pickers appear below the prompt box.

You can also install and manage agents in Settings > Tools > AI > Agents, on the Marketplace tab. To learn more, refer to Bring Your Own Agent in the Android Studio documentation.

Authentication and licensing
Section titled “Authentication and licensing”

Note

Gemini Enterprise authentication for Android Studio is currently in Preview.

Google Accounts (Individual)
Gemini Enterprise (OAuth - Preview)
Gemini API (API Key)
Gemini Enterprise (API Key / ADC - Preview)
Google Accounts

For individual Google AI subscription plans (including Free, Pro, and Ultra):

{
  "auth": {
    "type": "oauth-personal"
  }
}
Previous
JetBrains IDEs
Next
Zed
About Google
Google Products
Privacy
Terms