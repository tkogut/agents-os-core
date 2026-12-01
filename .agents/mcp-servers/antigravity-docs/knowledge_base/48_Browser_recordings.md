# Browser recordings
Source URL: https://antigravity.google/docs/ide/browser-recordings

Browser recordings - IDE ExtensionsideIDE ExtensionsFeaturesBrowser recordings - IDE Extensions IDE Extensions FeaturesIDE ExtensionsAntigravity IDE
Features
Work with agents
Browser
Browser recordings
Markdown
AVAILABLE ON:
IDE extensions
Antigravity IDE
Browser recordings
Section titled “Browser recordings”

In Antigravity IDE (v2.6.0+), the browser subagent runs when you type /browser in the Antigravity panel. It drives your own Google Chrome through the Chrome DevTools MCP server (npx), so Node.js must be on your PATH and Chrome must already be running locally with remote debugging turned on. For setup steps, refer to Set up Chrome.

When the subagent interacts with a page, such as clicking, typing, or filling in a form, Antigravity IDE can record those actions as a WebM video. Recording isn’t guaranteed: sessions that only open pages or take screenshots don’t produce a recording, and a session that interacts with a page might not produce one either.

When a recording is produced, it’s saved as recording.webm in the browser subagent’s artifacts after the subagent finishes, and the agent lets you know it’s available.

Previous
IDE browser overview
Next
Chrome profile
About Google
Google Products
Privacy
Terms