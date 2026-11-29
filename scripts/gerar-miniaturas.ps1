# Gera as miniaturas de 1200 px usadas na galeria a partir das capturas cheias.
# Uso: powershell -ExecutionPolicy Bypass -File scripts/gerar-miniaturas.ps1
param(
    [string]$Origem = (Join-Path $PSScriptRoot "..\assets\telas"),
    [string]$Destino = (Join-Path $PSScriptRoot "..\assets\telas\mini"),
    [int]$Largura = 1200,
    [int]$Qualidade = 82
)

Add-Type -AssemblyName System.Drawing

$Origem = [IO.Path]::GetFullPath($Origem)
$Destino = [IO.Path]::GetFullPath($Destino)
New-Item -ItemType Directory -Force -Path $Destino | Out-Null

function Get-JpegEncoder {
    [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() |
        Where-Object { $_.MimeType -eq "image/jpeg" } |
        Select-Object -First 1
}

$encoder = Get-JpegEncoder
$parametros = New-Object System.Drawing.Imaging.EncoderParameters(1)
$parametros.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter(
    [System.Drawing.Imaging.Encoder]::Quality,
    [long]$Qualidade
)

$arquivos = Get-ChildItem -Path $Origem -Filter *.jpg -File |
    Where-Object { $_.Name -ne "arvore-familiar.jpg" } |
    Sort-Object Name

foreach ($arquivo in $arquivos) {
    $imagem = [System.Drawing.Image]::FromFile($arquivo.FullName)
    try {
        $altura = [int][Math]::Round($imagem.Height * $Largura / $imagem.Width)
        $bitmap = New-Object System.Drawing.Bitmap($Largura, $altura)
        $grafico = [System.Drawing.Graphics]::FromImage($bitmap)
        try {
            $grafico.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
            $grafico.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $grafico.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
            $grafico.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
            $grafico.Clear([System.Drawing.Color]::White)
            $grafico.DrawImage($imagem, 0, 0, $Largura, $altura)
        }
        finally {
            $grafico.Dispose()
        }

        $saida = Join-Path $Destino $arquivo.Name
        $bitmap.Save($saida, $encoder, $parametros)
        $bitmap.Dispose()

        [pscustomobject]@{
            Arquivo = $arquivo.Name
            Largura = $Largura
            Altura  = $altura
            Bytes   = (Get-Item $saida).Length
        }
    }
    finally {
        $imagem.Dispose()
    }
}
