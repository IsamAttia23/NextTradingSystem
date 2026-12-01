[CmdletBinding()]
param(
    [string]$RepositoryPath = 'C:\Users\Hp\source\repos\NextTradingSystem',
    [ValidatePattern('^v\d+\.\d+\.\d+$')][string]$Version = 'v1.0.0'
)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
function Invoke-Git([string[]]$Arguments) {
    & git @Arguments
    if ($LASTEXITCODE -ne 0) { throw "Git failed: $($Arguments -join ' ')" }
}
Push-Location -LiteralPath $RepositoryPath
try {
    if ((Invoke-Git -Arguments @('branch','--show-current')).Trim() -ne 'master') { throw 'Run this script on master.' }
    $remote = (Invoke-Git -Arguments @('remote','get-url','origin')).Trim().TrimEnd('/')
    if ($remote -notin @('https://github.com/IsamAttia23/NextTradingSystem','https://github.com/IsamAttia23/NextTradingSystem.git','git@github.com:IsamAttia23/NextTradingSystem.git')) { throw 'Unexpected origin repository.' }
    & git diff --cached --quiet
    if ($LASTEXITCODE -ne 0) { throw 'The index already contains staged changes. Review and commit or unstage them first.' }
    $root = [IO.Path]::GetFullPath((Get-Location).Path).TrimEnd('\','/') + [IO.Path]::DirectorySeparatorChar
    $paths = @(Get-Content -LiteralPath (Join-Path $PSScriptRoot '../docs/release-v1.0.0-files.txt') | Where-Object { $_.Trim().Length -gt 0 })
    foreach ($path in $paths) {
        if ([IO.Path]::IsPathRooted($path) -or -not [IO.Path]::GetFullPath((Join-Path $root $path)).StartsWith($root,[StringComparison]::OrdinalIgnoreCase)) { throw 'A release path escapes the repository.' }
    }
    $tracked = @(Invoke-Git -Arguments @('ls-files'))
    $paths = @($paths | Where-Object { (Test-Path -LiteralPath (Join-Path $root $_)) -or ($_ -cin $tracked) })
    & dotnet build NEXT.web/NEXT.web.csproj --configuration Release
    if ($LASTEXITCODE -ne 0) { throw 'Release build failed.' }
    Invoke-Git -Arguments (@('add','--all','--') + $paths)
    & git diff --cached --quiet
    if ($LASTEXITCODE -eq 1) { Invoke-Git -Arguments @('commit','-m',"release: NextTradingSystem $Version") }
    elseif ($LASTEXITCODE -ne 0) { throw 'Cannot inspect staged changes.' }
    Invoke-Git -Arguments @('fetch','origin')
    & git merge-base --is-ancestor origin/master HEAD
    if ($LASTEXITCODE -ne 0) { throw 'origin/master contains changes to merge locally before publishing. No force push was attempted.' }
    $headCommit = (Invoke-Git -Arguments @('rev-parse','HEAD')).Trim()
    & git show-ref --verify --quiet "refs/tags/$Version"
    $tagStatus = $LASTEXITCODE
    if ($tagStatus -eq 0) {
        $tagCommit = (Invoke-Git -Arguments @('rev-parse',"${Version}^{commit}")).Trim()
        if ($tagCommit -ne $headCommit) { throw "$Version already refers to another commit." }
    } elseif ($tagStatus -eq 1) { Invoke-Git -Arguments @('tag','-a',$Version,'-m',"NextTradingSystem $Version") }
    else { throw 'Cannot inspect the version tag.' }
    Invoke-Git -Arguments @('push','--atomic','origin','master',"refs/tags/$Version")
    Write-Host "Published master and $Version to GitHub. No database command was run."
} finally { Pop-Location }
