# Packs the example projects of the audio editor into the files that the library publishes (README.md).
#
#   pwsh tools/pack-examples.ps1 examples test
#
# For each project folder that holds exactly one `.dfp` it writes `<name>.zip` with the project folder at the root of
# the zip, then `library.xml` that lists the projects by name. A folder with no `.dfp` or with two stops the script.
# The same input gives the same zips: the entries are in ordinal order and carry a fixed time stamp.
param(
    [Parameter(Mandatory = $true, Position = 0)][string]$Examples,
    [Parameter(Mandatory = $true, Position = 1)][string]$Output
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$stamp = [DateTimeOffset]::new(2000, 1, 1, 0, 0, 0, [TimeSpan]::Zero)

# The items sorted by ordinal comparison of their names, the same on every machine.
function Sort-Ordinal([string[]]$Names) {
    $sorted = [string[]]$Names.Clone()
    [Array]::Sort($sorted, [System.StringComparer]::Ordinal)
    return $sorted
}

$examplesPath = (Resolve-Path -LiteralPath $Examples).Path
New-Item -ItemType Directory -Force -Path $Output | Out-Null
$outputPath = (Resolve-Path -LiteralPath $Output).Path

$folderNames = Sort-Ordinal @(Get-ChildItem -LiteralPath $examplesPath -Directory | ForEach-Object { $_.Name })
$projects = @()
foreach ($name in $folderNames) {
    $folderPath = Join-Path $examplesPath $name
    $dfps = @(Get-ChildItem -LiteralPath $folderPath -File -Filter '*.dfp')
    if ($dfps.Count -ne 1) {
        throw "The folder '$name' holds $($dfps.Count) .dfp files, it must hold exactly one."
    }

    $zipPath = Join-Path $outputPath "$name.zip"
    if (Test-Path -LiteralPath $zipPath) { Remove-Item -LiteralPath $zipPath }

    $entries = @{}
    foreach ($file in Get-ChildItem -LiteralPath $folderPath -File -Recurse) {
        $relative = $file.FullName.Substring($folderPath.Length + 1).Replace('\', '/')
        $entries["$name/$relative"] = $file.FullName
    }

    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        foreach ($entryName in (Sort-Ordinal @($entries.Keys))) {
            $entry = $zip.CreateEntry($entryName, [System.IO.Compression.CompressionLevel]::Optimal)
            $entry.LastWriteTime = $stamp
            $target = $entry.Open()
            try {
                $source = [System.IO.File]::OpenRead($entries[$entryName])
                try { $source.CopyTo($target) } finally { $source.Dispose() }
            } finally { $target.Dispose() }
        }
    } finally { $zip.Dispose() }

    $projects += [pscustomobject]@{ Name = $name; Bytes = (Get-Item -LiteralPath $zipPath).Length }
}

$xml = '<library>'
foreach ($project in $projects) {
    $xml += "<project name='$($project.Name)' file='$($project.Name).zip' bytes='$($project.Bytes)'/>"
}
$xml += '</library>'
[System.IO.File]::WriteAllText((Join-Path $outputPath 'library.xml'), $xml, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "Packed $($projects.Count) project(s) into $outputPath"
