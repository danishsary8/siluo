Add-Type -AssemblyName System.Drawing
$root = Split-Path -Parent $PSScriptRoot
$root = Split-Path -Parent $root
$bitmap = New-Object System.Drawing.Bitmap 1024, 1024
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$graphics.Clear([System.Drawing.Color]::FromArgb(15, 23, 42))
$fonts = New-Object System.Drawing.Text.PrivateFontCollection
$fonts.AddFontFile((Join-Path $root 'assets/google_fonts/PlusJakartaSans-ExtraBold.ttf'))
$font = New-Object System.Drawing.Font($fonts.Families[0], 570, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
$format = New-Object System.Drawing.StringFormat
$format.Alignment = [System.Drawing.StringAlignment]::Center
$format.LineAlignment = [System.Drawing.StringAlignment]::Center
$brush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$graphics.DrawString('S', $font, $brush, (New-Object System.Drawing.RectangleF(135, 105, 700, 770)), $format)
$coral = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 72, 56))
$graphics.FillEllipse($coral, 695, 689, 106, 106)
$bitmap.Save((Join-Path $root 'assets/icon/silou-icon.png'), [System.Drawing.Imaging.ImageFormat]::Png)
function Save-Icon([string]$path, [int]$size) {
  $out = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($out)
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  $g.DrawImage($bitmap, 0, 0, $size, $size)
  $out.Save((Join-Path $root $path), [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $out.Dispose()
}
@{ mdpi=48; hdpi=72; xhdpi=96; xxhdpi=144; xxxhdpi=192 }.GetEnumerator() | ForEach-Object { Save-Icon "android/app/src/main/res/mipmap-$($_.Key)/ic_launcher.png" $_.Value }
$contents = Get-Content (Join-Path $root 'ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json') -Raw | ConvertFrom-Json
foreach ($entry in $contents.images) {
  $size = [int]([double]($entry.size -split 'x')[0] * [int]($entry.scale -replace 'x',''))
  Save-Icon "ios/Runner/Assets.xcassets/AppIcon.appiconset/$($entry.filename)" $size
}
Save-Icon 'web/favicon.png' 32
Save-Icon 'web/icons/Icon-192.png' 192
Save-Icon 'web/icons/Icon-512.png' 512
Save-Icon 'web/icons/Icon-maskable-192.png' 192
Save-Icon 'web/icons/Icon-maskable-512.png' 512
$graphics.Dispose(); $bitmap.Dispose(); $fonts.Dispose(); $font.Dispose(); $format.Dispose(); $brush.Dispose(); $coral.Dispose()
