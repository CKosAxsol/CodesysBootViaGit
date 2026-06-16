$source = "$PSScriptRoot\.boot\*"
$target = "$PSScriptRoot\.."

Copy-Item -Path $source -Destination $target -Recurse -Force