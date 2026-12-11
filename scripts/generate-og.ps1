# Generates the 1200x630 Open Graph / social preview image.
# Requires Windows PowerShell (System.Drawing is built in).
# Usage: powershell -ExecutionPolicy Bypass -File scripts/generate-og.ps1

Add-Type -AssemblyName System.Drawing

$Width = 1200
$Height = 630
$OutPath = Join-Path $PSScriptRoot "..\og-image.png"

function New-Brush([string]$hex) {
    return New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($hex))
}

function New-BrushA([int]$a, [int]$r, [int]$g, [int]$b) {
    return New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($a, $r, $g, $b))
}

$bg      = "#0A1410"
$text    = "#F7F9F1"
$sage    = "#9CB687"
$moss    = "#7B9268"
$butter  = "#F2F098"
$cream   = "#FBF9CA"

$bmp = New-Object System.Drawing.Bitmap($Width, $Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

$g.Clear([System.Drawing.ColorTranslator]::FromHtml($bg))

# Soft color glows
$glowSage = New-BrushA 34 156 182 135
$glowButter = New-BrushA 16 242 240 152
$g.FillEllipse($glowSage, 640, -260, 820, 820)
$g.FillEllipse($glowButter, -320, 360, 700, 700)

# Dot grid
$dotBrush = New-BrushA 26 156 182 135
for ($x = 24; $x -lt $Width; $x += 34) {
    for ($y = 24; $y -lt $Height; $y += 34) {
        $g.FillEllipse($dotBrush, $x, $y, 2, 2)
    }
}

# Right-side mark
$sageBrush = New-Brush $sage
$butterBrush = New-Brush $butter
$mossBrush = New-Brush $moss

$g.FillEllipse($sageBrush, 760, 95, 400, 400)
$g.FillEllipse($butterBrush, 900, 235, 120, 120)

$ringPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(110, 156, 182, 135)), 1.5
$g.DrawEllipse($ringPen, 730, 65, 460, 460)

$ringPen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash
$g.DrawEllipse($ringPen, 690, 25, 540, 540)

# Thin horizon rule
$rulePen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(90, 233, 239, 225)), 1
$g.DrawLine($rulePen, 80, 470, 560, 470)

# Type
$labelFont = New-Object System.Drawing.Font("Consolas", 19, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$nameFont = New-Object System.Drawing.Font("Segoe UI", 128, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
$nameSemi = New-Object System.Drawing.Font("Segoe UI", 128, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$smallFont = New-Object System.Drawing.Font("Consolas", 18, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)

$textBrush = New-Brush $text
$sageTextBrush = New-Brush $sage
$butterTextBrush = New-Brush $butter
$softBrush = New-BrushA 190 233 239 225
$faintBrush = New-BrushA 140 154 171 147

$g.DrawString("COMPUTER SCIENCE STUDENT  /  SOFTWARE ENGINEER", $labelFont, $sageTextBrush, 80, 104)
$g.DrawString("Daniel", $nameFont, $textBrush, 72, 150)
$g.DrawString("Efrem", $nameSemi, $sageTextBrush, 72, 288)

$g.DrawString("dannysudo-zoom.github.io/portfolio", $smallFont, $softBrush, 80, 500)
$g.DrawString("PORTFOLIO  /  2026", $smallFont, $butterTextBrush, 80, 540)

$g.Flush()
$bmp.Save($OutPath, [System.Drawing.Imaging.ImageFormat]::Png)

$g.Dispose()
$bmp.Dispose()
$sageBrush.Dispose()
$butterBrush.Dispose()
$mossBrush.Dispose()
$textBrush.Dispose()
$sageTextBrush.Dispose()
$butterTextBrush.Dispose()
$softBrush.Dispose()
$faintBrush.Dispose()
$glowSage.Dispose()
$glowButter.Dispose()
$dotBrush.Dispose()
$ringPen.Dispose()
$rulePen.Dispose()
$labelFont.Dispose()
$nameFont.Dispose()
$nameSemi.Dispose()
$smallFont.Dispose()

Write-Host "Wrote $OutPath"
