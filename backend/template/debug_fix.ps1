$filePath = "C:\personal DONT TOUCH\Zero Gravity\wiki\sources\Source - Agent Manager.md"
$content = Get-Content $filePath -Raw

if ($content -match "(?s)^---\r?\n(?<frontmatter>.*?)\r?\n---\r?\n(?<body>.*)$") {
    $frontmatter = $Matches['frontmatter']
    $body = $Matches['body']
    $lines = $frontmatter -split "\r?\n"
    $newFrontmatterLines = @()
    
    foreach ($line in $lines) {
        if ($line -match "^\s*(?<key>[^:]+):\s*(?<value>.*)$") {
            $key = $Matches['key'].Trim()
            $value = $Matches['value'].Trim()
            Write-Host "Key: '$key', Value: '$value'"
            
            if ($key -eq "sources") {
                if ($value -match "\[\[.*\]\]") {
                    $links = $value.Split(",") | ForEach-Object { $_.Trim() }
                    Write-Host "Links count: $($links.Count)"
                    if ($links.Count -gt 1) {
                        $newFrontmatterLines += "${key}:"
                        foreach ($link in $links) {
                            $linkFixed = $link
                            if ($linkFixed -notmatch '^".*"$') {
                                $linkFixed = '"' + $linkFixed + '"'
                            }
                            $newFrontmatterLines += "  - $linkFixed"
                        }
                    } else {
                        $linkFixed = $links[0]
                        Write-Host "LinkFixed before quoting: '$linkFixed'"
                        if ($linkFixed -notmatch '^".*"$') {
                            $linkFixed = '"' + $linkFixed + '"'
                        }
                        Write-Host "LinkFixed after quoting: '$linkFixed'"
                        $newFrontmatterLines += "${key}: $linkFixed"
                    }
                } else {
                    $newFrontmatterLines += $line
                }
            } else {
                $newFrontmatterLines += $line
            }
        } else {
            $newFrontmatterLines += $line
        }
    }
    $newFrontmatter = $newFrontmatterLines -join "`n"
    Write-Host "New Frontmatter:`n$newFrontmatter"
}
