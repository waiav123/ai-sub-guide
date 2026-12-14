# indexnow.ps1 —— 提交指定 URL 到 IndexNow（Bing / Yandex / Seznam / Naver）
# 用法: .\indexnow.ps1 -Host_ "waiav123.github.io" -Key "你的32位key" -Urls @("https://...","https://...")
param(
  [Parameter(Mandatory=$true)][string]$Host_,
  [Parameter(Mandatory=$true)][string]$Key,
  [Parameter(Mandatory=$true)][string[]]$Urls
)
$keyLocation = "https://$Host_/$Key.txt"
$body = @{ host = $Host_; key = $Key; keyLocation = $keyLocation; urlList = $Urls } | ConvertTo-Json -Depth 4
Write-Output "keyLocation: $keyLocation"
Write-Output "urls: $($Urls.Count)"
try {
  $r = Invoke-WebRequest -Method Post -Uri "https://api.indexnow.org/indexnow" `
       -ContentType "application/json; charset=utf-8" -Body $body
  Write-Output "StatusCode: $($r.StatusCode)"
} catch {
  $code = $_.Exception.Response.StatusCode.value__
  Write-Output "StatusCode: $code"
  switch ($code) {
    400 { Write-Output "格式错：查 JSON 字段名" }
    403 { Write-Output "key 无效：查 {key}.txt 内容是否与 key 完全一致" }
    422 { Write-Output "host/URL 与 key 位置不匹配：项目页的 key 文件要放 user.github.io 仓库根，不在 repo 子路径" }
    429 { Write-Output "提交过频：隔天再提交" }
    default { Write-Output $_.Exception.Message }
  }
}
