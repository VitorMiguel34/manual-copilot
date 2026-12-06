$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$CopilotDir = if ($env:COPILOT_HOME) { $env:COPILOT_HOME } else { Join-Path $HOME '.copilot' }
$Stamp = '{0}-{1}' -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'), $PID
$BackupDir = Join-Path $CopilotDir "manual-copilot-backups/$Stamp"
$script:Changed = $false

function Copy-WithBackup {
    param(
        [Parameter(Mandatory = $true)][string]$Source,
        [Parameter(Mandatory = $true)][string]$Destination
    )

    if (Test-Path -LiteralPath $Destination -PathType Container) {
        throw "Erro: o caminho de destino já é um diretório: $Destination"
    }

    if (Test-Path -LiteralPath $Destination -PathType Leaf) {
        $destinationItem = Get-Item -LiteralPath $Destination -Force
        if (($destinationItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw "Erro: o caminho de destino é um link, não um arquivo comum: $Destination"
        }
        $sourceHash = (Get-FileHash -LiteralPath $Source -Algorithm SHA256).Hash
        $destinationHash = (Get-FileHash -LiteralPath $Destination -Algorithm SHA256).Hash
        if ($sourceHash -eq $destinationHash) { return }

        $basePath = [IO.Path]::GetFullPath($CopilotDir).TrimEnd([char[]]@('\', '/')) + [IO.Path]::DirectorySeparatorChar
        $relative = [IO.Path]::GetFullPath($Destination).Substring($basePath.Length)
        $backupPath = Join-Path $BackupDir $relative
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $backupPath) | Out-Null
        Copy-Item -LiteralPath $Destination -Destination $backupPath
        Write-Host "Backup: $relative"
    }

    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Destination) | Out-Null
    Copy-Item -LiteralPath $Source -Destination $Destination -Force
    $script:Changed = $true
}

function Copy-Tree {
    param(
        [Parameter(Mandatory = $true)][string]$SourceDirectory,
        [Parameter(Mandatory = $true)][string]$DestinationDirectory
    )

    Get-ChildItem -LiteralPath $SourceDirectory -File -Recurse | ForEach-Object {
        $relative = $_.FullName.Substring(([IO.Path]::GetFullPath($SourceDirectory).TrimEnd([char[]]@('\', '/')) + [IO.Path]::DirectorySeparatorChar).Length)
        Copy-WithBackup -Source $_.FullName -Destination (Join-Path $DestinationDirectory $relative)
    }
}

New-Item -ItemType Directory -Force -Path $CopilotDir | Out-Null
Copy-WithBackup -Source (Join-Path $Root '.github/copilot-instructions.md') -Destination (Join-Path $CopilotDir 'copilot-instructions.md')
Copy-Tree -SourceDirectory (Join-Path $Root '.github/skills') -DestinationDirectory (Join-Path $CopilotDir 'skills')
Copy-Tree -SourceDirectory (Join-Path $Root '.github/agents') -DestinationDirectory (Join-Path $CopilotDir 'agents')
Copy-Tree -SourceDirectory (Join-Path $Root 'templates') -DestinationDirectory (Join-Path $CopilotDir 'manual-copilot/templates')

if ($script:Changed) {
    Write-Host "`nInstalação concluída. Backups (se houver): $BackupDir"
} else {
    Write-Host "`nA configuração já estava atualizada; nenhum arquivo foi alterado."
}
Write-Host 'Abra uma nova sessão do Copilot CLI e confira com /skills e copilot instruction list.'
Write-Host 'A opção includeCoAuthoredBy não foi alterada; consulte README.md para configurá-la.'
