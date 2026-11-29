# Puts a finished enemy PNG (art/final/*.png, transparent, any size) into the sEnemies sprite as a 401x501 frame.
# Usage: powershell -ExecutionPolicy Bypass -File tools/art/import-enemy-frame.ps1 -Source art/final/01-pirate-ruffian.png -Frame 8
# -Frame is the sEnemies index. A new index (the next free one) appends a frame; an existing one is overwritten.
# -Scale is the shrink factor; the same value for every enemy keeps the sizes you drew in relation to each other.
param(
	[Parameter(Mandatory = $true)][string]$Source,
	[Parameter(Mandatory = $true)][int]$Frame,
	[double]$Scale = 0.225 # regulars and creatures; elites use 0.30
)
Add-Type -AssemblyName System.Drawing
$root = Split-Path (Split-Path $PSScriptRoot)
$yy = Join-Path $root 'sprites/sEnemies/sEnemies.yy'
$FW = 401; $FH = 501; $OX = 214; $OY = 487 # frame size and the sprite origin (feet, centre)

# frame image: shrink, then put the figure's feet on the origin row and its centre on the origin column
$src = New-Object System.Drawing.Bitmap (Resolve-Path (Join-Path $root $Source)).Path
$minY = $src.Height; $maxY = 0
for ($y = 0; $y -lt $src.Height; $y++) { for ($x = 0; $x -lt $src.Width; $x += 2) { if ($src.GetPixel($x, $y).A -gt 40) { if ($y -lt $minY) { $minY = $y }; if ($y -gt $maxY) { $maxY = $y } } } }
$w = [int][math]::Round($src.Width * $Scale); $h = [int][math]::Round($src.Height * $Scale)
$dx = $OX - [int][math]::Round($w / 2)
$dy = $OY - [int][math]::Round(($maxY + 1) * $Scale)
$out = New-Object System.Drawing.Bitmap $FW, $FH, ([System.Drawing.Imaging.PixelFormat]::Format32bppPArgb)
$g = [System.Drawing.Graphics]::FromImage($out)
$g.InterpolationMode = 'HighQualityBicubic'; $g.SmoothingMode = 'HighQuality'; $g.PixelOffsetMode = 'HighQuality'; $g.CompositingQuality = 'HighQuality'
$g.DrawImage($src, $dx, $dy, $w, $h)
$g.Dispose(); $src.Dispose()
$top = $dy + [int][math]::Round($minY * $Scale)
if ($top -lt 0) { Write-Warning "figure is $(-$top)px too tall for the frame; lower -Scale" }

$text = [System.IO.File]::ReadAllText($yy)
$ids = [regex]::Matches($text, '"%Name":"([0-9a-f-]{36})","name":"\1","resourceType":"GMSpriteFrame"') | ForEach-Object { $_.Groups[1].Value }
$layer = [regex]::Match($text, '"%Name":"([0-9a-f-]{36})","blendMode":0').Groups[1].Value
if ($Frame -gt $ids.Count) { throw "next free frame is $($ids.Count)" }
if ($Frame -eq $ids.Count) {
	$id = [guid]::NewGuid().ToString(); $kid = [guid]::NewGuid().ToString()
	$frameLine = '    {"$GMSpriteFrame":"v1","%Name":"' + $id + '","name":"' + $id + '","resourceType":"GMSpriteFrame","resourceVersion":"2.0",},' + "`n"
	$text = $text.Replace("  ],`n  `"gridX`"", $frameLine + "  ],`n  `"gridX`"")
	$key = '            {"$Keyframe<SpriteFrameKeyframe>":"","Channels":{' + "`n" + '                "0":{"$SpriteFrameKeyframe":"","Id":{"name":"' + $id + '","path":"sprites/sEnemies/sEnemies.yy",},"resourceType":"SpriteFrameKeyframe","resourceVersion":"2.0",},' + "`n" + '              },"Disabled":false,"id":"' + $kid + '","IsCreationKey":false,"Key":' + $Frame + '.0,"Length":1.0,"resourceType":"Keyframe<SpriteFrameKeyframe>","resourceVersion":"2.0","Stretch":false,},' + "`n"
	$text = $text.Replace("          ],`"resourceType`":`"KeyframeStore<SpriteFrameKeyframe>`"", $key + "          ],`"resourceType`":`"KeyframeStore<SpriteFrameKeyframe>`"")
	$text = $text.Replace('"length":' + $Frame + '.0,', '"length":' + ($Frame + 1) + '.0,')
	[System.IO.File]::WriteAllText($yy, $text, (New-Object System.Text.UTF8Encoding $false))
} else { $id = $ids[$Frame] }

$dir = Join-Path $root 'sprites/sEnemies'
New-Item -ItemType Directory -Force (Join-Path $dir "layers/$id") | Out-Null
$out.Save((Join-Path $dir "$id.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$out.Save((Join-Path $dir "layers/$id/$layer.png"), [System.Drawing.Imaging.ImageFormat]::Png)
$out.Dispose()
Write-Output "frame $Frame = $id ($w x $h, figure top y=$top)"
