# Numbered contact sheets of every image in a folder (12 per sheet, 4 columns), for reading many references at once.
#   powershell -ExecutionPolicy Bypass -File contact_sheet.ps1 -Source <folder> -Out <folder>
# Prints "n file WxH" per image; sheets are saved as sheet1.jpg, sheet2.jpg, ...
param([Parameter(Mandatory)] [string]$Source, [Parameter(Mandatory)] [string]$Out, [int]$Width = 480, [int]$Height = 270)
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force $Out | Out-Null
$files = Get-ChildItem $Source -File | Where-Object { $_.Extension -in ".jpg", ".jpeg", ".jpe", ".png", ".bmp" } | Sort-Object Name
$cols = 4; $per = 12
$font = New-Object System.Drawing.Font "Arial", 22, ([System.Drawing.FontStyle]::Bold)
for ($s = 0; $s -lt [math]::Ceiling($files.Count / $per); $s++) {
  $batch = @($files | Select-Object -Skip ($s * $per) -First $per)
  $rows = [math]::Ceiling($batch.Count / $cols)
  $sheet = New-Object System.Drawing.Bitmap ($Width * $cols), ($Height * $rows)
  $g = [System.Drawing.Graphics]::FromImage($sheet)
  $g.Clear([System.Drawing.Color]::Black)
  for ($i = 0; $i -lt $batch.Count; $i++) {
    $f = $batch[$i]; $n = $s * $per + $i + 1
    try { $img = [System.Drawing.Image]::FromFile($f.FullName) } catch { continue } # unreadable (e.g. webp): skipped
    $x = ($i % $cols) * $Width; $y = [math]::Floor($i / $cols) * $Height
    $scale = [math]::Min($Width / $img.Width, $Height / $img.Height)
    $dw = [int]($img.Width * $scale); $dh = [int]($img.Height * $scale)
    $g.DrawImage($img, $x + ($Width - $dw) / 2, $y + ($Height - $dh) / 2, $dw, $dh)
    $g.FillRectangle([System.Drawing.Brushes]::Black, $x, $y, 52, 34)
    $g.DrawString("$n", $font, [System.Drawing.Brushes]::Yellow, $x + 4, $y + 2)
    "$n $($f.Name) $($img.Width)x$($img.Height)"
    $img.Dispose()
  }
  $sheet.Save((Join-Path $Out "sheet$($s + 1).jpg"), [System.Drawing.Imaging.ImageFormat]::Jpeg)
  $g.Dispose(); $sheet.Dispose()
}
