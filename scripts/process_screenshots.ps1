Add-Type -AssemblyName System.Drawing

$userUploaded = "C:\Users\USER\.gemini\antigravity-ide\brain\6d56c09c-fe47-4b05-b2ee-1d07c43c456d\.user_uploaded"
$outputDir = Join-Path $PSScriptRoot "..\playstore_assets\screenshots"

if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
}

$files = @(
    @{ Src = "media_1791479417083.jpg"; Name = "01_welcome_splash.png" },
    @{ Src = "media_1791479440873.jpg"; Name = "02_home_daily_hadith.png" },
    @{ Src = "media_1791479454664.jpg"; Name = "03_thematic_chapters.png" },
    @{ Src = "media_1791479462293.jpg"; Name = "04_about_compendium.png" },
    @{ Src = "media_1791479469977.jpg"; Name = "05_navigation_drawer.png" }
)

# Standard Play Store HD Phone Screenshot Resolution: 1080 x 2400 px
$targetW = 1080
$targetH = 2400

foreach ($item in $files) {
    $srcPath = Join-Path $userUploaded $item.Src
    if (Test-Path $srcPath) {
        $srcImg = [System.Drawing.Image]::FromFile($srcPath)
        
        $bmp = New-Object System.Drawing.Bitmap $targetW, $targetH
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
        $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
        
        # Scale to 1080x2400
        $destRect = New-Object System.Drawing.Rectangle 0, 0, $targetW, $targetH
        $srcRect = New-Object System.Drawing.Rectangle 0, 0, $srcImg.Width, $srcImg.Height
        $g.DrawImage($srcImg, $destRect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)
        $g.Dispose()

        $outPath = Join-Path $outputDir $item.Name
        $bmp.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)
        $bmp.Dispose()
        $srcImg.Dispose()

        Write-Host "Exported HD screenshot: $($item.Name) ($targetW x $targetH)"
    }
}
