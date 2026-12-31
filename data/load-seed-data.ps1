param([Parameter(Mandatory=$true)][string]$Org, [string]$DataDir)
$ErrorActionPreference = 'Stop'
if (-not $DataDir) { $DataDir = $PSScriptRoot }
$utf8 = New-Object Text.UTF8Encoding($false)
$work = Join-Path $env:TEMP 'seed-load'
if (Test-Path $work) { Remove-Item $work -Recurse -Force }
New-Item $work -ItemType Directory | Out-Null

$exported = [datetime]::ParseExact((Get-Content "$DataDir\export-date.txt").Trim(), 'yyyy-MM-dd', $null)
$days = ((Get-Date).Date - $exported).Days
$types = @{}
(sf data query -q "SELECT Id, SobjectType, DeveloperName FROM RecordType" -o $Org --json | ConvertFrom-Json).result.records |
    ForEach-Object { $types["@RT:$($_.SobjectType).$($_.DeveloperName)"] = $_.Id }

foreach ($file in Get-ChildItem "$DataDir\*.json" -Exclude plan.json) {
    $text = [IO.File]::ReadAllText($file.FullName)
    foreach ($key in $types.Keys) { $text = $text.Replace($key, $types[$key]) }
    $text = [regex]::Replace($text, '"(\d{4}-\d{2}-\d{2})"', { param($m) '"' + [datetime]::ParseExact($m.Groups[1].Value, 'yyyy-MM-dd', $null).AddDays($days).ToString('yyyy-MM-dd') + '"' })
    [IO.File]::WriteAllText("$work\$($file.Name)", $text, $utf8)
}

function Import-Step($arguments) {
    $result = sf data import tree @arguments -o $Org --json | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0) { throw ($result | ConvertTo-Json -Depth 8) }
    $result.result
}

$accounts = Import-Step @('--files', "$work\Account.json")
$persons = @{}
(sf data query -q "SELECT Id, PersonContactId FROM Account WHERE IsPersonAccount = true AND LastName LIKE '%(Demo)'" -o $Org --json | ConvertFrom-Json).result.records |
    ForEach-Object { $persons[$_.Id] = $_.PersonContactId }

$order = 'Loan_Product__c','Contact','Lead','Opportunity','Loan_Application__c','Application_Party__c','Required_Document__c','Credit_Report__c','Loan__c','Installment__c','Payment__c','Payment_Allocation__c','Case'
foreach ($name in $order) {
    $path = "$work\$name.json"
    $text = [IO.File]::ReadAllText($path)
    foreach ($a in $accounts) {
        $text = $text.Replace('"@' + $a.refId + '"', '"' + $a.id + '"')
        if ($persons[$a.id]) { $text = $text.Replace('"@Person:' + $a.refId + '"', '"' + $persons[$a.id] + '"') }
    }
    [IO.File]::WriteAllText($path, $text, $utf8)
}
$plan = @($order | ForEach-Object { @{ sobject = $_; files = @("$_.json") } })
[IO.File]::WriteAllText("$work\plan.json", (ConvertTo-Json -InputObject $plan -Depth 4), $utf8)
$rest = Import-Step @('--plan', "$work\plan.json")
"Loaded records: $(@($accounts).Count + @($rest).Count)"