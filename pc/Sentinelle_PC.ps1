$ErrorActionPreference = "Stop"
$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $base "Sentinelle_Poste.html"
if(-not (Test-Path $htmlPath)){
  Write-Host "Fichier introuvable : $htmlPath"
  Read-Host "Appuyez sur Entree pour fermer"
  exit 1
}
$bytes = [System.IO.File]::ReadAllBytes($htmlPath)
$port = 0
$listener = $null
for($p=8765; $p -le 8775; $p++){
  try{
    $l = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, $p)
    $l.Start()
    $listener = $l
    $port = $p
    break
  } catch { }
}
if($null -eq $listener){
  Write-Host "Aucun port libre entre 8765 et 8775."
  Read-Host "Appuyez sur Entree pour fermer"
  exit 1
}
$url = "http://localhost:$port/"
Write-Host ""
Write-Host "  SENTINELLE POSTE - version PC 1.5"
Write-Host "  Application : $url"
Write-Host "  Laissez cette fenetre ouverte pendant l'utilisation."
Write-Host "  Fermez-la pour arreter le serveur local."
Write-Host ""
$cands = @()
if($env:ProgramFiles){ $cands += (Join-Path $env:ProgramFiles "Google\Chrome\Application\chrome.exe") }
if(${env:ProgramFiles(x86)}){ $cands += (Join-Path ${env:ProgramFiles(x86)} "Google\Chrome\Application\chrome.exe") }
if($env:LOCALAPPDATA){ $cands += (Join-Path $env:LOCALAPPDATA "Google\Chrome\Application\chrome.exe") }
if(${env:ProgramFiles(x86)}){ $cands += (Join-Path ${env:ProgramFiles(x86)} "Microsoft\Edge\Application\msedge.exe") }
if($env:ProgramFiles){ $cands += (Join-Path $env:ProgramFiles "Microsoft\Edge\Application\msedge.exe") }
$opened = $false
foreach($b in $cands){
  if($b -and (Test-Path $b)){
    try{
      $prof = Join-Path $env:LOCALAPPDATA "SentinellePosteChrome"
      $argLine = '--app="' + $url + '" --disable-web-security --user-data-dir="' + $prof + '"'
      Start-Process -FilePath $b -ArgumentList $argLine
      $opened = $true
      break
    } catch { }
  }
}
if(-not $opened){ Start-Process $url }
while($true){
  $client = $listener.AcceptTcpClient()
  try{
    $stream = $client.GetStream()
    $stream.ReadTimeout = 3000
    $stream.WriteTimeout = 5000
    $reader = New-Object System.IO.StreamReader($stream, [System.Text.Encoding]::ASCII, $false, 1024, $true)
    $requestLine = $reader.ReadLine()
    while($true){
      $line = $reader.ReadLine()
      if($null -eq $line -or $line -eq ""){ break }
    }
    $path = "/"
    if($requestLine){
      $parts = $requestLine.Split(" ")
      if($parts.Length -ge 2){ $path = $parts[1] }
    }
    $status = "200 OK"
    $ctype = "text/html; charset=utf-8"
    $body = $bytes
    if($path -ne "/" -and $path -ne "/index.html" -and $path -ne "/Sentinelle_Poste.html"){
      $status = "404 Not Found"
      $ctype = "text/plain; charset=utf-8"
      $body = [System.Text.Encoding]::UTF8.GetBytes("Introuvable")
    }
    $head = "HTTP/1.1 $status`r`nContent-Type: $ctype`r`nContent-Length: $($body.Length)`r`nCache-Control: no-store`r`nConnection: close`r`n`r`n"
    $hb = [System.Text.Encoding]::ASCII.GetBytes($head)
    $stream.Write($hb, 0, $hb.Length)
    if($body.Length -gt 0){ $stream.Write($body, 0, $body.Length) }
    $stream.Flush()
  } catch { }
  finally { try { $client.Close() } catch { } }
}
