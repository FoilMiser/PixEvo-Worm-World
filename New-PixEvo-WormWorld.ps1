$ErrorActionPreference = "Stop"

# --- folders
$dirs = @(
  ".vscode",
  "Unity/Assets/WormWorld/Runtime/Genomes",
  "Unity/Assets/WormWorld/Runtime/Systems",
  "Unity/Assets/WormWorld/Authoring",
  "Unity/Assets/WormWorld/Editor",
  "Unity/Assets/Genomes",
  "python/notebooks",
  "python/wormworld_builder",
  "data/genomes"
)
$dirs | ForEach-Object { New-Item -ItemType Directory -Force -Path $_ | Out-Null }

# --- .gitignore (Unity + Python)
@'
# Unity
[Ll]ibrary/
[Tt]emp/
[Oo]bj/
[Bb]uild*/
[Ll]ogs/
UserSettings/
MemoryCaptures/
*.unitypackage
# Python
__pycache__/
*.pyc
.venv/
.ipynb_checkpoints/
# OS
.DS_Store
Thumbs.db
'@ | Set-Content .gitignore -Encoding UTF8

# --- .editorconfig
@'
root = true

[*]
charset = utf-8
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true

[*.cs]
indent_style = space
indent_size = 4

[*.py]
indent_style = space
indent_size = 4
'@ | Set-Content .editorconfig -Encoding UTF8

# --- VS Code recommendations
@'
{
  "recommendations": [
    "ms-dotnettools.csharp",
    "visualstudiotoolsforunity.vstuc",
    "ms-python.python",
    "ms-toolsai.jupyter",
    "editorconfig.editorconfig"
  ]
}
'@ | Set-Content .vscode/extensions.json -Encoding UTF8

@'
{
  "files.exclude": {
    "**/Library": true, "**/Temp": true, "**/Obj": true, "**/Build*": true, "**/Logs": true
  },
  "python.analysis.typeCheckingMode": "basic",
  "python.formatting.provider": "black",
  "editor.formatOnSave": true
}
'@ | Set-Content .vscode/settings.json -Encoding UTF8

# --- README
@'
# PixEvo â€” WormWorld (DOTS-first)

Hybrid repo for a crisp Python reference builder and a Unity DOTS simulation.
- **Unity project** lives in `/Unity` (create via Unity Hub â†’ URP template; then install Entities/Entities Graphics).
- **Python** reference builder lives in `/python`.
- **Genomes** live in `/data/genomes`. A copy is kept in `/Unity/Assets/Genomes` for baking.

## Quick start

1. **Clone** this repo.
2. **Scaffold Unity project**: open Unity Hub â†’ New Project (URP), set location to `repo/Unity`.
3. Open the project. In Package Manager, add:
   - `com.unity.entities`, `com.unity.entities.graphics`, `com.unity.mathematics`, `com.unity.collections`, `com.unity.render-pipelines.universal`.
4. In Unity, open menu **WormWorld â†’ Sync Genomes** to copy genomes from `/data/genomes` to `Assets/Genomes`.
5. Drag `worm-00.json` (in `Assets/Genomes`) into a scene via **GenomeAuthoring** to spawn a seed organism.
6. Press Play â€” systems are stubbed; youâ€™ll see no visuals until you wire rendering, but the ECS scaffolding runs.

## Python env
```bash
cd python
python -m venv .venv
. .venv/Scripts/activate   # Windows PowerShell: .venv\Scripts\Activate.ps1
pip install numpy jupytext ipykernel
python -m ipykernel install --user --name wormworld
'@