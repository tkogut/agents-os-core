# Jupyter notebooks
Source URL: https://antigravity.google/docs/jupyter-notebooks

Jupyter notebooks2-0Antigravity AppFeaturesJupyter notebooks Antigravity App FeaturesAntigravity AppAntigravity CLIAntigravity IDE
Features
Work with agents
Jupyter notebooks
Markdown
AVAILABLE ON:
Antigravity App
Antigravity CLI
Antigravity IDE
Jupyter notebooks
Section titled “Jupyter notebooks”

Inspect Jupyter notebooks (.ipynb) directly alongside your conversation, switch between rendered cells and raw JSON, leave inline comments on specific cells, and collaborate with the agent to create, update, and run notebooks.

Antigravity App
Antigravity CLI
Antigravity IDE
Antigravity CLI

In the Antigravity CLI, you can reference, inspect, create, update, and run Jupyter notebooks (.ipynb) from your terminal session:

Reference a notebook: Type @ followed by the path to a .ipynb file (for example, @notebooks/analysis.ipynb) to include it in your prompt.
Create or edit notebooks: Ask the agent to generate a new .ipynb file or update existing cells and metadata.
Run notebooks: Ask the agent to execute cells via jupyter nbconvert --to notebook --execute --inplace <notebook.ipynb> or papermill and report the outputs.
Inspect diffs: Run /diff to review changes to .ipynb files; Antigravity strips cell outputs from turn diffs so code and Markdown changes remain easy to read.
Next steps
Section titled “Next steps”
Learn how to reference files and quote selections in Mentions and quoting.
Inspect workspace edits in Review changes.
Explore other capabilities in Features.
Previous
Side panel and Overview panel
Next
Browser use
About Google
Google Products
Privacy
Terms