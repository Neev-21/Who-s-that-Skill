$filePath = "C:\personal DONT TOUCH\Zero Gravity\wiki\sources\Source - Agent Side Panel.md"
$content = Get-Content $filePath -Raw
$log = @()

if ($content -match "(?s)^---\r?\n(?<frontmatter>.*?)\r?\n---\r?\n(?<body>.*)$") {
    $frontmatter = $Matches['frontmatter']
    $body = $Matches['body']
    $lines = $frontmatter -split "\r?\n"
    
    foreach ($line in $lines) {
        if ($line -match "^\s*(?<key>[^:]+):\s*(?<value>.*)$") {
            $key = $Matches['key'].Trim()
            $value = $Matches['value'].Trim()
            $log += "Line: '$line'"
            $log += "Key: '$key', Value: '$value'"
            
            if ($key -eq "sources") {
                if ($value -match "\[\[.*\]\]") {
                    $log += "Matched wikilink regex"
                    # Split using comma as literal
                    $links = $value.Split(",") | ForEach-Object { $_.Trim() }
                    $log += "Links count: $($links.Count)"
                    if ($links.Count -gt 1) {
                        # ...
                    } else {
                        $linkFixed = $links[0]
                        $log += "LinkFixed before: '$linkFixed'"
                        if ($linkFixed -notmatch '^".*"$') {
                            $linkFixed = '"' + $linkFixed + '"'
                        }
                        $log += "LinkFixed after: '$linkFixed'"
                    }
                }
            }
        }
    }
}
$log | Out-File "C:\personal DONT TOUCH\Zero Gravity\debug_log.txt"
