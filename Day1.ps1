$crate_ids = @(input)

# Part 1
$top_crate_ids = $crate_ids | Group-Object | Sort-Object Count -Descending | Select-Object -First 3

$top_product = [bigint]1
foreach ($id in $top_crate_ids) {
    $top_product *= [int]$id.Name
}

$top_product

# Part 2
$bottom_crate_ids = $crate_ids | Group-Object | Sort-Object Count -Descending | Select-Object -Last 3

$bottom_product = [bigint]1
foreach ($id in $bottom_crate_ids) {
    $bottom_product *= [int]$id.Name
}

$bottom_product
