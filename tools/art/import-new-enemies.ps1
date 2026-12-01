# Imports every new or changed enemy PNG from art/final/regular and art/final/elite into sEnemies.
# Usage (GameMaker closed): powershell -ExecutionPolicy Bypass -File tools/art/import-new-enemies.ps1
# -DryRun lists what would be imported and changes nothing.
# The folder sets the scale. A new file gets the next free frame; a file already imported and then re-saved
# (its hash changed) overwrites its own frame. art/final/import-log.json remembers file -> frame.
# Files are taken in name order, so NN- prefixes (08-brine-hag.png) decide frame order.
param([switch]$DryRun)

$root = Split-Path (Split-Path $PSScriptRoot)
$importer = Join-Path $PSScriptRoot 'import-enemy-frame.ps1'
$yy = Join-Path $root 'sprites/sEnemies/sEnemies.yy'
$logPath = Join-Path $root 'art/final/import-log.json'
$sets = @(
	@{ Folder = 'regular'; Scale = 0.225 }, # regulars and creatures
	@{ Folder = 'elite'; Scale = 0.30 }
)

if ((Get-Process -Name 'GameMaker*' -ErrorAction SilentlyContinue) -and -not $DryRun) {
	throw 'Close GameMaker first: it rewrites sEnemies.yy when it is open.'
}

$log = @()
if (Test-Path $logPath) { $log = @(Get-Content $logPath -Raw | ConvertFrom-Json) }
$frameCount = ([regex]::Matches([System.IO.File]::ReadAllText($yy), '"resourceType":"GMSpriteFrame"')).Count

$done = @()
foreach ($set in $sets) {
	$dir = Join-Path $root "art/final/$($set.Folder)"
	if (-not (Test-Path $dir)) { continue }
	foreach ($file in (Get-ChildItem $dir -Filter *.png | Sort-Object Name)) {
		$rel = "art/final/$($set.Folder)/$($file.Name)"
		$hash = (Get-FileHash $file.FullName).Hash
		$entry = $log | Where-Object { $_.path -eq $rel } | Select-Object -First 1
		if ($entry -and $entry.hash -eq $hash) { continue }
		if ($entry) { $frame = [int]$entry.frame; $what = 'updated' } else { $frame = $frameCount; $what = 'new' }
		if ($DryRun) {
			Write-Output "would import $rel -> frame $frame ($what, scale $($set.Scale))"
		} else {
			Write-Output (& $importer -Source $rel -Frame $frame -Scale $set.Scale)
			if ($what -eq 'new') { $frameCount++ ; $log += [pscustomobject]@{ path = $rel; frame = $frame; hash = $hash } }
			else { $entry.hash = $hash }
			# saved after every file so a failure later does not lose the ones already in the sprite
			Set-Content $logPath (ConvertTo-Json -InputObject @($log) -Depth 3) -Encoding UTF8
		}
		$done += [pscustomobject]@{ File = $file.Name; Frame = $frame; Scale = $set.Scale; What = $what }
	}
}

if ($done.Count -eq 0) { Write-Output 'nothing new in art/final/regular or art/final/elite'; return }
Write-Output ''
Write-Output 'Next: set each frame as the second argument of the enemy''s enemy_create, colour c_white and size 1 in enemy_look,'
Write-Output 'and add these rows to the frame table in docs/art/enemy-pipeline.md:'
foreach ($d in $done) { Write-Output ("| {0} | {1} ({2}) |" -f $d.Frame, $d.File, $d.Scale) }
