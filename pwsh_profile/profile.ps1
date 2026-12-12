# XDG config
$env:BAT_CONFIG_DIR = "$HOME.config\bat"
$env:EZA_CONFIG_DIR = "$HOME.config\eza"

# OMP config
oh-my-posh init pwsh --config 'https://raw.githubusercontent.com/JanDeDobbeleer/oh-my-posh/main/themes/uew.omp.json' | Invoke-Expression

# Aliases
function gethist() { (Get-PSReadlineOption).HistorySavePath }
function ll() { eza -l --icons --group-directories-first $args }
function sysupdate() { winget upgrade --all --accept-package-agreements --accept-source-agreements }
function scoopup() { scoop update && scoop update * }

# FNM config
fnm env --use-on-cd --shell powershell | Out-String | Invoke-Expression
