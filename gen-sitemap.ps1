# gen-sitemap.ps1 —— 用法: .\gen-sitemap.ps1 -Base "https://waiav123.github.io/ai-sub-guide" -Root "."
param([string]$Base, [string]$Root = ".")

$rootPath = (Resolve-Path $Root).Path
$files = Get-ChildItem $Root -Recurse -Filter *.html |
         Where-Object { $_.Name -notlike "404*" -and $_.FullName -notmatch "\\\.git\\" }

$lines = foreach ($f in $files) {
  $rel = $f.FullName.Substring($rootPath.Length).TrimStart('\') -replace '\\','/'
  if ($rel -eq 'index.html') { $rel = '' }
  $url = "$Base/$rel" -replace '(?<!:)/{2,}','/'
  "  <url><loc>$url</loc><lastmod>$($f.LastWriteTime.ToString('yyyy-MM-dd'))</lastmod></url>"
}

$xml = "<?xml version=`"1.0`" encoding=`"UTF-8`"?>`n<urlset xmlns=`"http://www.sitemaps.org/schemas/sitemap/0.9`">`n" +
       ($lines -join "`n") + "`n</urlset>"

[IO.File]::WriteAllText((Join-Path $Root "sitemap.xml"), $xml, (New-Object Text.UTF8Encoding($false)))
"wrote $($files.Count) urls"
