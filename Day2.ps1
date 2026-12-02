$program = @'
gogggvgoygogooooygggvyvrovogrovgyooyyrgggovogvogroryvorrgorrovvogvgogvroygoygvvovvgvroygoyrgvovvgoovyyrrroyvovvogrgvoorgggoovoyvvoogggrvroogyryygyyrogroorgogrgvyrvooyvvoggvgoygroogrovrgygggoygovgvvyrvvvovovorgggooorgvvgrrgyvgyoyogvgoyyovgoyrvvogvyvovoovoogrvggoggoooyoorgorrgrrvyrvyyggorggoogyrgyoovrgrgogorgyoovvrrovooorrovvorrryrvvorryrvgggvogrorrvoroggovvggoovovgoygvgrvgooorvvooooyyoogvroyrgorggrggogyygogggggyrogygrvgrooovoooorvoyrovvgygororvvvvrovroygyogryoogyyogogvygyororrgvgrggorgggvvvogrygrroyvoorovrovvgorgvygrvvovoyvovggyovoygggovrooygggovggogvrgvgrooogooooyoovrrgggggoogvyorvorvgggggyroryogrrgryoyvrgvgorgogoogovyvvyggvgrgroyrvgggogovvvovgrvvgooogggyvrggyrovvggrvvgggrrrvgvgoorvgogvryrvorvrvgoyoogoovgvgyygggyvgvyggoogrvoogovoyryvvvvgvrogovyovorrorgggyvvvvvgyvgvrgyvggvyggrogogrogoyrogoogoyoyovygoggvrgogovoggyyrgogggrggvoorvyooogyorooggrvyyogryggogrovvgvyvgyooovggrgyrrgovvgyroovyovggvyygggrgvrrggvvyggvvoovvvrovyvvgvovogrgvgvogoyrvovvogovgyvroorvgyovoyvgoooorgogrooyg
'@

# Part 1

$order = 'roygbv'
$pos = 0
$total = 0

foreach ($c in $program.Trim().ToCharArray()) {
    $target = $order.IndexOf($c)
    $dist = ($target - $pos + 6) % 6   # +6 keeps the result from going negative
    if ($dist -eq 0) { $dist = 6 }
    $total += $dist
    $pos = $target
}
$total

# Part 2
$counts = @(0, 0, 0, 0, 0, 0)
foreach ($c in $program.Trim().ToCharArray()) {
    $counts[$order.IndexOf($c)]++
}

$pos = 0
$total2 = 0
$remaining = ($counts | Measure-Object -Sum).Sum

while ($remaining -gt 0) {
    $bestDist = 0
    $bestColour = -1
    for ($t = 0; $t -lt 6; $t++) {
        if ($counts[$t] -eq 0) { continue }
        $dist = ($t - $pos + 6) % 6
        if ($dist -eq 0) { $dist = 6 }
        if ($dist -gt $bestDist) {
            $bestDist = $dist
            $bestColour = $t
        }
    }
    $counts[$bestColour]--
    $remaining--
    $total2 += $bestDist
    $pos = $bestColour
}

$total2
