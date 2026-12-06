Add-Type -AssemblyName System.Drawing

$userUploaded = "C:\Users\USER\.gemini\antigravity-ide\brain\6d56c09c-fe47-4b05-b2ee-1d07c43c456d\.user_uploaded"
$files = Get-ChildItem -Path $userUploaded -Filter "*.jpg" | Sort-Object CreationTime

foreach ($f in $files) {
    $img = [System.Drawing.Image]::FromFile($f.FullName)
    Write-Host "$($f.Name): $($img.Width) x $($img.Height)"
    $img.Dispose()
}
