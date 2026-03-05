param(
    [string]$EnvName = ".venv",
    [switch]$Recreate
)

# Ejecutar:  powershell -ExecutionPolicy Bypass -File .\setup_env.ps1

if ($Recreate -and (Test-Path $EnvName)) {
    Remove-Item -Recurse -Force $EnvName
}

python -m venv $EnvName

& "$EnvName\\Scripts\\Activate.ps1"

python -m pip install --upgrade pip
pip install -r requirements.txt

# Registra el kernel de Jupyter para usarlo en el notebook
python -m ipykernel install --user --name "calorias-yolo" --display-name "Python (calorias-yolo)"

Write-Host "Entorno listo. Activa con: `n.\\$EnvName\\Scripts\\Activate.ps1"











