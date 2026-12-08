# resize-icons.ps1
# Makes small copies of every PNG in the XP icon pack. The originals are not touched.
#
# Run from PowerShell:
#   powershell -ExecutionPolicy Bypass -File .\tools\resize-icons.ps1
# Other size:
#   powershell -ExecutionPolicy Bypass -File .\tools\resize-icons.ps1 -Size 48

param(
    [string]$Source = "z:\Personal Website\source-assets\Windows XP High Resolution Icon Pack",
    [string]$Output = "z:\Personal Website\public\assets\icons",
    [int]$Size = 32
)

Add-Type -AssemblyName System.Drawing

# source folder name  ->  output folder name (no spaces, URL-friendly)
$folders = [ordered]@{
    "Windows XP Icons"          = "xp"
    "Whistler Icons"            = "whistler"
    "Service Pack 2 Beta Icons" = "sp2-beta"
    "Longhorn Icons"            = "longhorn"
}

foreach ($entry in $folders.GetEnumerator()) {
    $inDir  = Join-Path $Source $entry.Key
    $outDir = Join-Path (Join-Path $Output $Size) $entry.Value

    if (-not (Test-Path $inDir)) { Write-Warning "Not found, skipped: $inDir"; continue }
    New-Item -ItemType Directory -Force $outDir | Out-Null

    $count = 0
    foreach ($file in Get-ChildItem $inDir -Filter *.png -File) {
        # "My Network Places.png" -> "my-network-places.png"
        $name = ($file.BaseName.ToLower() -replace '[^a-z0-9]+', '-').Trim('-')

        $src  = [System.Drawing.Image]::FromFile($file.FullName)
        $dst  = New-Object System.Drawing.Bitmap $Size, $Size, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
        $g    = [System.Drawing.Graphics]::FromImage($dst)
        $attr = New-Object System.Drawing.Imaging.ImageAttributes

        $g.InterpolationMode  = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.PixelOffsetMode    = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
        $attr.SetWrapMode([System.Drawing.Drawing2D.WrapMode]::TileFlipXY)   # prevents faint lines at the edges

        $rect = New-Object System.Drawing.Rectangle 0, 0, $Size, $Size
        $g.DrawImage($src, $rect, 0, 0, $src.Width, $src.Height, [System.Drawing.GraphicsUnit]::Pixel, $attr)
        $dst.Save((Join-Path $outDir "$name.png"), [System.Drawing.Imaging.ImageFormat]::Png)

        $attr.Dispose(); $g.Dispose(); $dst.Dispose(); $src.Dispose()
        $count++
    }
    "{0,-26} -> {1}  ({2} icons)" -f $entry.Key, $outDir, $count
}
