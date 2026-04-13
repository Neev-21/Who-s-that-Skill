$root = "C:\personal DONT TOUCH\Zero Gravity"
$dirs = @("wiki\sources", "wiki\entities", "wiki\maps")

foreach ($dir in $dirs) {
    $dirPath = Join-Path $root $dir
    if (-not (Test-Path $dirPath)) { continue }
    
    $files = Get-ChildItem -Path $dirPath -Filter "*.md"
    foreach ($file in $files) {
        $filePath = $file.FullName
        $content = Get-Content $filePath -Raw
        
        # Use (?s) for dot-all, and handle optional \r
        if ($content -match "(?s)^---\r?\n(?<frontmatter>.*?)\r?\n---\r?\n(?<body>.*)$") {
            $frontmatter = $Matches['frontmatter']
            $body = $Matches['body']
            $lines = $frontmatter -split "\r?\n"
            $newFrontmatterLines = @()
            
            $i = 0
            while ($i -lt $lines.Count) {
                $line = $lines[$i]
                if ($line -match "^\s*(?<key>[^:]+):\s*(?<value>.*)$") {
                    $key = $Matches['key'].Trim()
                    $value = $Matches['value'].Trim()
                    
                    if ($key -eq "tags" -or $key -eq "sources") {
                        if ($value -eq "") {
                            # Check if next lines are a list
                            $listItems = @()
                            $j = $i + 1
                            while ($j -lt $lines.Count -and ($lines[$j] -match "^\s*-\s*(?<item>.*)$" -or $lines[$j] -match "^\s+$")) {
                                if ($lines[$j] -match "^\s*-\s*(?<item>.*)$") {
                                    $item = $Matches['item'].Trim()
                                    # Fix wiki links in list items
                                    if ($item -match "\[\[.*\]\]" -and $item -notmatch '^".*"$') {
                                        $item = '"' + $item + '"'
                                    }
                                    $listItems += $item
                                }
                                $j++
                            }
                            
                            if ($listItems.Count -gt 0) {
                                $newFrontmatterLines += "${key}:"
                                foreach ($item in $listItems) {
                                    $newFrontmatterLines += "  - $item"
                                }
                                $i = $j - 1
                            } else {
                                $newFrontmatterLines += $line
                            }
                        } else {
                            # Value is on the same line
                            if ($value -match "\[\[.*\]\]") {
                                $links = $value -split "," | ForEach-Object { $_.Trim() }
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
                                    if ($linkFixed -notmatch '^".*"$') {
                                        $linkFixed = '"' + $linkFixed + '"'
                                    }
                                    $newFrontmatterLines += "${key}: $linkFixed"
                                }
                            } elseif ($key -eq "tags") {
                                # If tags are comma separated on one line, make them a list if more than one
                                $tags = $value -split "," | ForEach-Object { $_.Trim() }
                                if ($tags.Count -gt 1) {
                                    $newFrontmatterLines += "tags:"
                                    foreach ($tag in $tags) {
                                        $newFrontmatterLines += "  - $tag"
                                    }
                                } else {
                                    $newFrontmatterLines += "tags: $value"
                                }
                            } else {
                                $newFrontmatterLines += $line
                            }
                        }
                    } else {
                        $newFrontmatterLines += $line
                    }
                } else {
                    $newFrontmatterLines += $line
                }
                $i++
            }
            
            $newFrontmatter = $newFrontmatterLines -join "`n"
            $newContent = "---`n$newFrontmatter`n---`n$body"
            
            # Normalize line endings for comparison
            $oldContentNorm = $content -replace "\r\n", "`n"
            $newContentNorm = $newContent -replace "\r\n", "`n"
            
            if ($newContentNorm -ne $oldContentNorm) {
                Set-Content $filePath -Value $newContent -Encoding utf8
                Write-Host "Updated $filePath"
            }
        } else {
            Write-Host "No match for $filePath"
        }
    }
}
