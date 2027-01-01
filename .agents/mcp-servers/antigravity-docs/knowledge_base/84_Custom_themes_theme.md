# Custom themes/theme
Source URL: https://antigravity.google/docs/themes

Custom themesappAntigravity AppCommandsCustom themes Antigravity App CommandsAntigravity AppAntigravity CLI
Commands
Featured
Custom themes
Copy Markdown
AVAILABLE ON:
Antigravity App
App
Antigravity CLI
CLI
Custom themes
Section titled “Custom themes”

Customize the colors, syntax highlighting, and visual style of Google Antigravity. Run /theme in chat to scaffold theme plugins in Antigravity App (bundling color palettes and optional wallpapers), or use /theme in Antigravity CLI to switch schemes, import community terminal themes, and author native JSON color schemes.

Antigravity App
App
Antigravity CLI
CLI
Antigravity App

Antigravity App (v2.42.0+) loads custom UI themes from enabled global plugins under ~/.gemini/config/plugins/. A theme plugin can bundle light and dark color palettes, Prism syntax highlighting overrides, and optional wallpapers for the Home and Chat views.

Availability

Custom theme plugins require Antigravity App v2.42.0+ (local desktop app; not yet supported in Antigravity Web).

Create with /theme
Section titled “Create with /theme”

Invoke /theme in chat to have the agent scaffold, preview, and package a custom theme plugin for you. Tell the agent the mood, palette, light or dark mode, and whether you want Home or Chat wallpapers.

After the agent writes or updates the plugin files, Antigravity refreshes the plugin automatically without switching your active theme:

Click the plugin link the agent returns in chat (or open the plugin under Plugins > Installed) and click Apply on the theme card under Themes:

Switch presets or revert to Default anytime under Settings > Appearance > Preset:

Example prompts
Section titled “Example prompts”

Try one of these starter prompts in Antigravity App chat to combine custom palettes, syntax highlighting, and CSS-animated SVG wallpapers in a single plugin:

Kyoto midnight rain
Section titled “Kyoto midnight rain”

Moody rainy-night shrine palette with animated falling rain, flickering amber lanterns, and drifting sakura petals:

/
theme
 Create a cozy rainy-night dark theme inspired by midnight Kyoto shrines, with warm amber lantern accents, soft sakura highlights, and a CSS-animated SVG wallpaper of falling rain, puddle ripples, flickering lanterns, and drifting petals for Home and Chat while keeping the reading column clear.
Open in App

Antigravity App Home view styled with the Kyoto Midnight Rain theme plugin, pairing a dark shrine palette and amber accents with a CSS-animated SVG wallpaper of midnight rain, glowing lanterns, and drifting sakura petals.

Abyssal biolume
Section titled “Abyssal biolume”

Deep-sea dark palette with bioluminescent swimming jellyfish, caustic light rays, and marine snow:

/
theme
 Design a deep-sea bioluminescent dark theme with aqua, coral-pink, and violet accents and a CSS-animated SVG wallpaper of glowing swimming jellyfish, swaying caustic rays, and drifting marine snow for Home and Chat, keeping the reading column clear and legible.
Open in App

Antigravity App Home view styled with the Abyssal Biolume theme plugin, featuring a deep-sea dark palette and a CSS-animated SVG wallpaper with bioluminescent swimming jellyfish and caustic light rays.

Sunken dragon
Section titled “Sunken dragon”

Dark Monokai-inspired palette with an animated fire-breathing dragon and sunken castle:

/
theme
 Create a dark Monokai-inspired theme with a CSS-animated fire-breathing dragon perched atop a sunken gothic castle for the Home and Chat backgrounds, keeping the center chat column legible while the flames and embers animate around the edges.
Open in App

Antigravity App Home view styled with the Sunken Dragon theme plugin, combining a dark Monokai palette with a CSS-animated fire-breathing dragon and sunken castle SVG wallpaper.

Floating greenhouse
Section titled “Floating greenhouse”

Paired light and dark theme with 16-bit animated SVG wallpapers:

/
theme
 Create a paired Light and Dark theme plugin inspired by a 16-bit floating greenhouse ("Daylight" and "Starlight") with CSS-animated SVG wallpapers for Home and Chat (drifting clouds by day, fireflies by night, honoring prefers-reduced-motion), crisp syntax highlighting, and WCAG AA contrast.
Open in App

Edit or share theme plugins
Section titled “Edit or share theme plugins”

Themes created with /theme are saved as standard global plugins under ~/.gemini/config/plugins/<plugin-dir>/, with JSONC theme definitions in themes/<id>.json and any bundled SVG, WebP, PNG, or JPEG wallpapers in assets/.

Ask /theme to adjust colors, syntax highlighting, contrast, or wallpapers at any time, or edit the generated files directly—Antigravity reloads plugin updates automatically.
To package and distribute a theme plugin to teammates, see Build plugins.
See also
Section titled “See also”
Settings: Configure appearance presets in Antigravity App and colorScheme options in Antigravity CLI.
Build plugins: Package theme definitions, skills, MCP servers, and hooks into distributable plugins.
CLI reference: Full reference for slash commands, keybindings, flags, and settings.json keys.
Status line customization: Customize the CLI status bar.
Previous
Automations
Next
Dynamic workflows
About Google
Google products
Privacy
Terms