param([string]$Root, [int]$Port = 8765, [switch]$Open)
$head = '<!doctype html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><style>:root{color-scheme:light}body{margin:0;font:14px system-ui}img{max-width:100%}[hidden]{display:none!important}</style></head><body>'
$tail = '</body></html>'
if ($env:PORT) { $Port = [int]$env:PORT }
$l = New-Object System.Net.HttpListener
$l.Prefixes.Add("http://localhost:$Port/")
$l.Start()
Write-Output "listening on $Port"
if ($Open) {
  Write-Output "Fikir Matrisi calisiyor: http://localhost:$Port/  (Bu pencere acik kaldikca uygulama calisir. Kapatmak icin pencereyi kapat.)"
  Start-Process "http://localhost:$Port/"
}
while ($l.IsListening) {
  $ctx = $l.GetContext()
  $p = $ctx.Request.Url.AbsolutePath.TrimStart('/')
  if ($ctx.Request.HttpMethod -eq 'POST' -and $p -eq 'upload') {
    $ms = New-Object System.IO.MemoryStream; $ctx.Request.InputStream.CopyTo($ms)
    [IO.File]::WriteAllBytes((Join-Path $PSScriptRoot 'upload.pptx'), $ms.ToArray())
    $ctx.Response.StatusCode = 200; $ctx.Response.Close(); continue
  }
  if (-not $p) { $p = 'fikir-matrisi.html' }
  $f = Join-Path $Root $p
  if (Test-Path $f -PathType Leaf) {
    $mock = ''
    if ($ctx.Request.Url.Query -like '*mock*') { $mock = '<script>' + [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'mock.js'), [Text.Encoding]::UTF8) + '</script>' }
    $text = $head + $mock + [IO.File]::ReadAllText($f, [Text.Encoding]::UTF8) + $tail
    $b = [Text.Encoding]::UTF8.GetBytes($text)
    $ctx.Response.ContentType = 'text/html; charset=utf-8'
    $ctx.Response.OutputStream.Write($b, 0, $b.Length)
  } else { $ctx.Response.StatusCode = 404 }
  $ctx.Response.Close()
}
