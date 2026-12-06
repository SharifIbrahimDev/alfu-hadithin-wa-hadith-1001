$src = "c:\Users\USER\flutter_projects\Alfu Hadithin Wa Hadith 1001\mobile\build\app\outputs\bundle\release\app-release.aab"
$dst = "c:\Users\USER\flutter_projects\Alfu Hadithin Wa Hadith 1001\playstore_assets\app-release.aab"
Copy-Item -Path $src -Destination $dst -Force
Write-Host "Copied successfully to $dst"
