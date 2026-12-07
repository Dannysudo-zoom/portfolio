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

$cream = "#FBF9CA"
$butter = "#F2F098"
$sage = "#9CB687"
$moss = "#7B9268"
$deep = "#536648"
$ink = "#232A1C"

$bmp = New-Object System.Drawing.Bitmap($Width, $Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

$g.Clear([System.Drawing.ColorTranslator]::FromHtml($cream))

# Subtle dotted field
$dotBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(38, 123, 146, 104))
for ($x = 12; $x -lt $Width; $x += 34) {
    for ($y = 12; $y -lt $Height; $y += 34) {
        $g.FillEllipse($dotBrush, $x, $y, 3, 3)
    }
}

# Sun
$sunBrush = New-Brush $sage
$g.FillEllipse($sunBrush, 740, 60, 440, 440)

$ringPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(120, 123, 146, 104)), 1.5
$g.DrawEllipse($ringPen, 715, 35, 490, 490)
$ringPen.DashStyle = [System.Drawing.Drawing2D.DashStyle]::Dash
$g.DrawEllipse($ringPen, 685, 5, 550, 550)

# Horizon line
$horizonPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(110, 123, 146, 104)), 1.5
$g.DrawLine($horizonPen, 660, 280, 1200, 280)

# Rolling hills
$sageBrush = New-Brush $sage
$mossBrush = New-Brush $moss
$deepBrush = New-Brush $deep

$hill1 = New-Object System.Drawing.Drawing2D.GraphicsPath
$hill1.AddBezier(0, 545, 220, 492, 400, 585, 650, 540)
$hill1.AddBezier(650, 540, 850, 505, 1030, 560, 1200, 520)
$hill1.AddLine(1200, 630, 0, 630)
$hill1.CloseFigure()
$g.FillPath($sageBrush, $hill1)

$hill2 = New-Object System.Drawing.Drawing2D.GraphicsPath
$hill2.AddBezier(0, 592, 260, 540, 430, 628, 710, 585)
$hill2.AddBezier(710, 585, 910, 555, 1060, 610, 1200, 575)
$hill2.AddLine(1200, 630, 0, 630)
$hill2.CloseFigure()
$g.FillPath($mossBrush, $hill2)

$hill3 = New-Object System.Drawing.Drawing2D.GraphicsPath
$hill3.AddBezier(0, 622, 300, 590, 520, 640, 760, 612)
$hill3.AddBezier(760, 612, 960, 592, 1080, 628, 1200, 608)
$hill3.AddLine(1200, 630, 0, 630)
$hill3.CloseFigure()
$g.FillPath($deepBrush, $hill3)

# Type
$labelFont = New-Object System.Drawing.Font("Consolas", 21, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$smallFont = New-Object System.Drawing.Font("Consolas", 19, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$nameFont = New-Object System.Drawing.Font("Georgia", 138, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
$nameItalicFont = New-Object System.Drawing.Font("Georgia", 138, [System.Drawing.FontStyle]::Italic, [System.Drawing.GraphicsUnit]::Pixel)

$inkBrush = New-Brush $ink
$deepBrushText = New-Brush $deep
$softBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(185, 35, 42, 28))

$g.DrawString("COMPUTER SCIENCE STUDENT  /  BUILDER", $labelFont, $deepBrushText, 80, 118)
$g.DrawString("Daniel", $nameFont, $inkBrush, 70, 158)
$g.DrawString("Efrem", $nameItalicFont, $deepBrushText, 70, 300)

$dividerPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(120, 83, 102, 72)), 2
$g.DrawLine($dividerPen, 82, 492, 560, 492)

$g.DrawString("PORTFOLIO  /  2026", $smallFont, $softBrush, 82, 512)

# Reset smoothing state before saving
$g.Flush()
$bmp.Save($OutPath, [System.Drawing.Imaging.ImageFormat]::Png)

$g.Dispose()
$bmp.Dispose()
$sunBrush.Dispose()
$sageBrush.Dispose()
$mossBrush.Dispose()
$deepBrush.Dispose()
$inkBrush.Dispose()
$deepBrushText.Dispose()
$softBrush.Dispose()
$dotBrush.Dispose()
$ringPen.Dispose()
$horizonPen.Dispose()
$dividerPen.Dispose()
$labelFont.Dispose()
$smallFont.Dispose()
$nameFont.Dispose()
$nameItalicFont.Dispose()
$hill1.Dispose()
$hill2.Dispose()
$hill3.Dispose()

Write-Host "Wrote $OutPath"
