# Setup and launch the Titanic Flask app.
# Run from PowerShell in the project folder.
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Definition
$venvPath = Join-Path $projectRoot 'venv'

if (-not (Test-Path $venvPath)) {
    python -m venv $venvPath
}

& "$venvPath\Scripts\Activate.ps1"
python -m pip install --upgrade pip
pip install -r "$projectRoot\requirements.txt"
python "$projectRoot\app.py"
