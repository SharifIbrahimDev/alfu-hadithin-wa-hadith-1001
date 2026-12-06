Add-Type -AssemblyName System.Drawing

$brainDir = "C:\Users\USER\.gemini\antigravity-ide\brain\6d56c09c-fe47-4b05-b2ee-1d07c43c456d"
$rawGraphic = Join-Path $brainDir "feature_graphic_raw_1791479099474.jpg"
$outputDir = Join-Path $PSScriptRoot "..\playstore_assets"

if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
}

if (Test-Path $rawGraphic) {
    $srcImg = [System.Drawing.Image]::FromFile($rawGraphic)
    Write-Host "Raw Graphic size: $($srcImg.Width)x$($srcImg.Height)"

    # Target: 1024 x 500
    $targetW = 1024
    $targetH = 500
    $targetBmp = New-Object System.Drawing.Bitmap $targetW, $targetH
    $g = [System.Drawing.Graphics]::FromImage($targetBmp)
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
    $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality

    # Calculate crop/fit to preserve aspect ratio without letterbox black bars
    $scale = [Math]::Max([double]$targetW / $srcImg.Width, [double]$targetH / $srcImg.Height)
    $drawW = [int]($srcImg.Width * $scale)
    $drawH = [int]($srcImg.Height * $scale)
    $offsetX = [int](($targetW - $drawW) / 2)
    $offsetY = [int](($targetH - $drawH) / 2)

    $destRect = New-Object System.Drawing.Rectangle $offsetX, $offsetY, $drawW, $drawH
    $srcRect = New-Object System.Drawing.Rectangle 0, 0, $srcImg.Width, $srcImg.Height

    $g.DrawImage($srcImg, $destRect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)
    $g.Dispose()

    $outPng = Join-Path $outputDir "feature_graphic_1024x500.png"
    $targetBmp.Save($outPng, [System.Drawing.Imaging.ImageFormat]::Png)
    Write-Host "Created exact 1024x500 Feature Graphic PNG: $outPng"

    $outJpg = Join-Path $outputDir "feature_graphic_1024x500.jpg"
    $targetBmp.Save($outJpg, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    Write-Host "Created exact 1024x500 Feature Graphic JPG: $outJpg"

    $targetBmp.Dispose()
    $srcImg.Dispose()
} else {
    Write-Error "Could not find raw graphic at $rawGraphic"
}
