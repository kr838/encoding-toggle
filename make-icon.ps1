Add-Type -AssemblyName System.Drawing

function New-RoundedPath {
  param(
    [int]$X,
    [int]$Y,
    [int]$Width,
    [int]$Height,
    [int]$Radius
  )

  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $Radius * 2
  $path.AddArc($X, $Y, $d, $d, 180, 90)
  $path.AddLine($X + $Radius, $Y, $X + $Width - $Radius, $Y)
  $path.AddArc($X + $Width - $d, $Y, $d, $d, 270, 90)
  $path.AddLine($X + $Width, $Y + $Radius, $X + $Width, $Y + $Height - $Radius)
  $path.AddArc($X + $Width - $d, $Y + $Height - $d, $d, $d, 0, 90)
  $path.AddLine($X + $Width - $Radius, $Y + $Height, $X + $Radius, $Y + $Height)
  $path.AddArc($X, $Y + $Height - $d, $d, $d, 90, 90)
  $path.CloseFigure()
  return $path
}

$size = 128
$bmp = New-Object System.Drawing.Bitmap $size, $size
$gfx = [System.Drawing.Graphics]::FromImage($bmp)
$gfx.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$gfx.Clear([System.Drawing.Color]::FromArgb(15, 23, 42))

$bgRect = New-Object System.Drawing.Rectangle 0, 0, 128, 128
$bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
  $bgRect,
  [System.Drawing.Color]::FromArgb(37, 99, 235),
  [System.Drawing.Color]::FromArgb(14, 165, 233),
  45
)
$gfx.FillRectangle($bgBrush, $bgRect)

$shadowPath = New-RoundedPath -X 17 -Y 17 -Width 94 -Height 94 -Radius 22
$shadowBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(55, 15, 23, 42))
$gfx.TranslateTransform(2, 3)
$gfx.FillPath($shadowBrush, $shadowPath)
$gfx.ResetTransform()

$cardPath = New-RoundedPath -X 16 -Y 15 -Width 94 -Height 94 -Radius 22
$cardBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(30, 41, 59))
$gfx.FillPath($cardBrush, $cardPath)

$pagePath = New-RoundedPath -X 30 -Y 24 -Width 66 -Height 80 -Radius 10
$pageBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(247, 250, 255))
$gfx.FillPath($pageBrush, $pagePath)

$foldBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(191, 219, 254))
$gfx.FillPolygon($foldBrush, @(
  [System.Drawing.Point]::new(68, 24),
  [System.Drawing.Point]::new(96, 24),
  [System.Drawing.Point]::new(96, 52)
))

$foldPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(96, 165, 250), 3)
$foldPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$foldPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$gfx.DrawLine($foldPen, 68, 24, 68, 52)
$gfx.DrawLine($foldPen, 68, 52, 96, 52)

$bluePen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(37, 99, 235), 8)
$bluePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$bluePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$orangePen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(234, 88, 12), 8)
$orangePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$orangePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round

$gfx.DrawLine($bluePen, 40, 58, 83, 58)
$gfx.DrawLine($bluePen, 71, 49, 83, 58)
$gfx.DrawLine($bluePen, 71, 67, 83, 58)

$gfx.DrawLine($orangePen, 88, 76, 45, 76)
$gfx.DrawLine($orangePen, 57, 67, 45, 76)
$gfx.DrawLine($orangePen, 57, 85, 45, 76)

$swapPen = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(148, 163, 184), 3)
$swapPen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$swapPen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$gfx.DrawArc($swapPen, 38, 44, 40, 22, 210, 140)
$gfx.DrawArc($swapPen, 38, 66, 40, 22, 30, 140)

$labelFont = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
$utfBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(30, 64, 175))
$gbBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(185, 28, 28))
$gfx.DrawString('UTF', $labelFont, $utfBrush, 33, 90)
$gfx.DrawString('GB', $labelFont, $gbBrush, 74, 90)

$out = 'D:\Desktop\vscode plugin\icon.png'
$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)

$gfx.Dispose()
$bmp.Dispose()
