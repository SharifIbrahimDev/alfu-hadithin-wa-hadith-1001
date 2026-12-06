Add-Type -AssemblyName System.Drawing

$srcIconPath = Join-Path $PSScriptRoot "..\mobile\assets\icon\app_icon.png"
$outputDir = Join-Path $PSScriptRoot "..\playstore_assets"

if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
}

$srcImg = [System.Drawing.Image]::FromFile($srcIconPath)
Write-Host "Source App Icon size: $($srcImg.Width)x$($srcImg.Height)"

# 1. Generate 512x512 App Icon
$icon512Path = Join-Path $outputDir "app_icon_512.png"
$targetIcon = New-Object System.Drawing.Bitmap 512, 512
$gIcon = [System.Drawing.Graphics]::FromImage($targetIcon)
$gIcon.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$gIcon.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
$gIcon.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
$gIcon.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality

$gIcon.DrawImage($srcImg, 0, 0, 512, 512)
$gIcon.Dispose()

$targetIcon.Save($icon512Path, [System.Drawing.Imaging.ImageFormat]::Png)
$targetIcon.Dispose()
Write-Host "Created 512x512 icon at: $icon512Path"

$srcImg.Dispose()
