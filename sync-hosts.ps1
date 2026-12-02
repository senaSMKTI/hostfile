$url = "https://raw.githubusercontent.com/senaSMKTI/hostfile/main/hosts.txt"
$dst = "$env:SystemRoot\System32\drivers\etc\hosts"
try {
    $new = (Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 10).Content
    # The marker check stops a 404 or error page from overwriting hosts
    if ($new -match "# LAB-HOSTS") {
        $old = Get-Content $dst -Raw -ErrorAction SilentlyContinue
        if ($new -ne $old) {
            Set-Content -Path $dst -Value $new -Encoding ASCII -Force
            ipconfig /flushdns | Out-Null
        }
    }
} catch {}
