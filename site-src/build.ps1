$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$trips = Get-Content -Raw (Join-Path $PSScriptRoot 'destinations.json') | ConvertFrom-Json
$encoding = New-Object Text.UTF8Encoding($false)
function Save-Page($path, $title, $description, $prefix, $content) {
    $menu = ($trips | ForEach-Object { "<a href='$($prefix)packages/$($_.id).html'>$($_.name)</a>" }) -join "`n"
    $html = @"
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>$title | Air Fares LLC</title><meta name="description" content="$description">
<link rel="icon" href="${prefix}assets/mark.svg" type="image/svg+xml"><link rel="stylesheet" href="${prefix}assets/site.css"><script defer src="${prefix}assets/site.js"></script></head><body>
<a class="skip" href="#main">Skip to content</a>
<header><div class="bar"><a class="brand" href="${prefix}index.html"><img src="${prefix}assets/mark.svg" alt="" width="42" height="42"><span>Air Fares<small>TRAVEL AGENCY &nbsp;/&nbsp; LLC</small></span></a>
<nav aria-label="Main"><details><summary>Destinations</summary><div class="menu">$menu</div></details><a class="services-link" href="${prefix}index.html#services">Our services</a></nav>
<a class="button navy" href="tel:+17173123654">Talk to an agent <span aria-hidden="true">&#8599;</span></a></div></header>
<main id="main">$content</main>
<footer><div><strong>Air Fares LLC</strong><span>Independent travel planning</span></div><a href="tel:+17173123654">(717) 312-3654</a></footer>
</body></html>
"@
    [IO.File]::WriteAllText((Join-Path $root $path), $html, $encoding)
}
$cards = foreach ($t in $trips) {
@"
<a class="card" href="packages/$($t.id).html" data-region="$($t.region)"><div class="card-photo"><img loading="lazy" src="assets/photos/$($t.id).jpg" alt="$($t.alt)"><span class="badge">$($t.tag)</span></div>
<div class="card-info"><span class="kicker">$($t.country)</span><h3>$($t.name)</h3><div class="card-bottom"><span>$($t.nights) nights &middot; Est. `$$($t.price) / person</span><b aria-hidden="true">&#8599;</b></div></div></a>
"@
}
$homeContent = @"
<section class="hero"><img class="hero-photo" src="assets/photos/paris.jpg" fetchpriority="high" alt=""><div class="hero-inner">
<div class="eyebrow"><i></i> The travel edit <span>/</span> Vol. 01</div>
<h1>A world worth<br><em>exploring.</em></h1>
<p>From city streets to island shores, Air Fares pairs thoughtfully planned escapes with personal guidance on flights and stays.</p>
<a class="button paper" href="#collection">Explore destinations <span>&darr;</span></a></div>
<a class="caption" href="packages/paris.html"><span class="cross">&#8982;</span><span><small>ON THE COVER</small>Paris, France</span><span>&#8599;</span></a></section>
<section class="collection wrap" id="collection"><div class="eyebrow ink"><i></i> The destination collection</div>
<div class="section-title"><h2>Find your next chapter<span>.</span></h2><span class="index-count">01 &mdash; 09 &nbsp; / &nbsp; FIELD GUIDES</span></div>
<p class="lead">Nine places to go, with sample stays and flight budgets to help you choose.</p>
<div class="filters" aria-label="Filter destinations" role="group" hidden><button aria-pressed="true" data-filter="All">All destinations</button><button aria-pressed="false" data-filter="Europe">Europe</button><button aria-pressed="false" data-filter="Asia">Asia</button><button aria-pressed="false" data-filter="Americas">Americas</button></div>
<span class="sr" role="status" id="results"></span><div class="grid">$($cards -join "`n")</div></section>
<section id="services" class="services"><div class="wrap service-grid"><div><div class="eyebrow"><i></i> At your service</div><h2>Plan it with<br><em>a person.</em></h2></div><div><p>Have dates in mind, or just a destination? An Air Fares agent can compare airline ticket options, pair flights with a hotel, or shape a multi-city route around your time and budget.</p><a class="button paper" href="tel:+17173123654">Call (717) 312-3654 <span>&#8599;</span></a></div></div></section>
"@
Save-Page 'index.html' 'The Travel Edit' 'Explore nine travel packages and plan flights and hotel stays with Air Fares LLC.' '' $homeContent
[IO.Directory]::CreateDirectory((Join-Path $root 'packages')) | Out-Null
foreach ($t in $trips) {
    $stops = ($t.stops | ForEach-Object { "<li>$_</li>" }) -join "`n"
    $extra = if ($t.flightSource) { " &middot; <a href='$($t.flightSource)'>Flight benchmark</a>" }
    $detail = @"
<section class="detail-cover"><img src="../assets/photos/$($t.id).jpg" alt="$($t.alt)"><div class="wrap"><a class="back" href="../index.html#collection">&larr; Destination collection</a><div class="eyebrow"><i></i> $($t.region) &nbsp;/&nbsp; $($t.tag)</div><h1>$($t.name)</h1><p>$($t.country)</p></div></section>
<div class="wrap guide"><article><div class="eyebrow ink"><i></i> Field notes</div><h2>The destination.</h2><p>$($t.intro)</p><h3>Make time for</h3><ol>$stops</ol><a class="credit" href="$($t.photo)">Destination photograph &#8599;</a></article>
<aside><div class="eyebrow ink">Package snapshot</div><h2>`$$($t.price)</h2><p>Estimated USD per person</p><dl><dt>Departing from</dt><dd>$($t.gateway)</dd><dt>Hotel stay</dt><dd>$($t.nights) nights, two sharing</dd><dt>Flights</dt><dd>Round-trip economy</dd></dl>
<a class="button navy" href="tel:+17173123654">Discuss this trip <span>&#8599;</span></a><p class="fine">Planning estimate, not a live offer. Dates, availability, baggage and local fees can change the total. Suggested activities are not included.</p>
<p class="fine">November 2026 benchmark: <a href="$($t.source)">$($t.basis)</a>$extra. Gateways are illustrative unless specified by the source.</p></aside></div>
"@
    Save-Page "packages\$($t.id).html" "$($t.name) travel package" "Plan a $($t.nights)-night stay with round-trip flights and guidance from Air Fares LLC." '../' $detail
}
