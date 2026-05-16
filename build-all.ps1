$root = $PSScriptRoot

function PageHead([string]$b, [string]$t) {
  return "<!DOCTYPE html><html lang=en><head><meta charset=UTF-8><meta name=viewport content=`"width=device-width,initial-scale=1`"><meta name=base-path content=`"$b`"><title>$t | RAISER</title><link href=`"https://fonts.googleapis.com/css2?family=Cinzel:wght@600&family=DM+Sans:wght@400;600;700&display=swap`" rel=stylesheet><link rel=stylesheet href=`"${b}css/styles.css`"></head><body><main>"
}

function PageFoot([string]$b) {
  return "</main><div id=site-footer></motion><script src=`"${b}js/layout.js`"></script><script src=`"${b}js/main.js`"></script></body></html>"
}

function WritePage([string]$path, [string]$html) {
  $dir = Split-Path $path
  if ($dir) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  $html = $html.Replace('<motion', '<div').Replace('</motion>', '</div>')
  Set-Content -Path $path -Value $html -NoNewline -Encoding UTF8
}

$b = "../"
$dashSide = '<div class=dashboard-layout><aside class=dashboard-sidebar><a href=index.html>Overview</a><a href=quotes.html>Quotes</a><a href=payments.html>Payments</a><a href=settings.html>Settings</a><a href=support.html>Support</a></aside><div>'
$dashEnd = '</motion></div>'

WritePage "$root\about\index.html" (PageHead $b "About") + '<section class=page-hero><div class=container><span class=eyebrow>About Us</span><h1>Powering a Sustainable Future</h1><p>Since 2010, Raiser Energy helps homes and businesses transition to clean solar power.</p></div></section><section class=section><div class="container stats-bar"><motion class=stat-item><strong>500+</strong><span>Projects</span></div><div class=stat-item><strong>15+</strong><span>Years</span></div><div class=stat-item><strong>98%</strong><span>Satisfaction</span></div><div class=stat-item><strong>50MW+</strong><span>Capacity</span></div></div></section>' + (PageFoot $b)

WritePage "$root\about\team.html" (PageHead $b "Team") + '<section class=page-hero><div class=container><h1>Meet Our Team</h1></motion></section><section class=section><div class=container team-grid><article class=team-card><div class=avatar></div><h3>John Smith</h3><p>CEO</p></article><article class=team-card><div class=avatar></div><h3>Sarah Johnson</h3><p>CTO</p></article></div></section>' + (PageFoot $b)

WritePage "$root\about\mission.html" (PageHead $b "Mission") + '<section class=page-hero><div class=container><h1>Our Mission</h1></div></section><section class=section><div class=container><article class=card><p>Provide affordable, high-quality solar solutions for every customer.</p></article></div></section>' + (PageFoot $b)

WritePage "$root\about\vision.html" (PageHead $b "Vision") + '<section class=page-hero><div class=container><h1>Our Vision</h1></div></section><section class=section><div class=container><article class=card><p>Clean energy as the standard for every home and business.</p></article></div></section>' + (PageFoot $b)

WritePage "$root\services\index.html" (PageHead $b "Services") + '<section class=page-hero><div class=container><h1>Complete Solar Solutions</h1></div></section><section class=section><div class=container card-grid><article class=card><h3>Installation</h3><a href=installation.html>Learn more</a></article><article class=card><h3>Repair</h3><a href=repair.html>Learn more</a></article></div></section>' + (PageFoot $b)

WritePage "$root\services\installation.html" (PageHead $b "Installation") + '<section class=page-hero><div class=container><a class=back-link href=index.html>Services</a><h1>Solar Installation</h1><a href=../contact.html class=btn btn-primary>Get Quote</a></div></section><section class=section><motion class=container><ul class=check-list><li>Free consultation</li><li>Permits handled</li><li>1-3 day install</li></ul></motion></section>' + (PageFoot $b)

WritePage "$root\services\repair.html" (PageHead $b "Repair") + '<section class=page-hero><div class=container><a class=back-link href=index.html>Services</a><h1>Repair & Maintenance</h1></div></section><section class=section><div class=container><ul class=check-list><li>Inspections</li><li>Cleaning</li><li>Emergency repair</li></ul></div></section>' + (PageFoot $b)

WritePage "$root\products\index.html" (PageHead $b "Products") + '<section class=page-hero><div class=container><h1>Premium Solar Equipment</h1></div></section><section class=section><div class=container card-grid><article class=card><h3>Panels</h3><a href=panels.html>Details</a></article><article class=card><h3>Battery</h3><a href=battery.html>Details</a></article><article class=card><h3>Inverters</h3><a href=inverter.html>Details</a></article></div></section>' + (PageFoot $b)

WritePage "$root\products\panels.html" (PageHead $b "Panels") + '<section class=page-hero><div class=container><h1>Solar Panels</h1><p>Up to 22% efficiency · 25-year warranty</p></div></section>' + (PageFoot $b)

WritePage "$root\products\battery.html" (PageHead $b "Battery") + '<section class=page-hero><div class=container><h1>Battery Storage</h1><p>10-20kWh · Smart monitoring</p></div></section>' + (PageFoot $b)

WritePage "$root\products\inverter.html" (PageHead $b "Inverters") + '<section class=page-hero><div class=container><h1>Inverters</h1><p>98% efficiency · Real-time monitoring</p></motion></section>' + (PageFoot $b)

WritePage "$root\projects\index.html" (PageHead $b "Projects") + '<section class=page-hero><div class=container><h1>Our Projects</h1></div></section><section class=section><div class=container project-grid><article class=project-card><div class=thumb></div><div class=body><h3>Residential</h3><p>8.5 kW</p></div></article></div><p style=text-align:center><a href=gallery.html class=btn btn-primary>Gallery</a></p></section>' + (PageFoot $b)

WritePage "$root\projects\gallery.html" (PageHead $b "Gallery") + '<section class=page-hero><div class=container><a class=back-link href=index.html>Projects</a><h1>Project Gallery</h1></div></section><section class=section><div class=container project-grid><article class=project-card><div class=thumb></div><motion class=body><h3>Atlanta Home</h3><p>10 kW</p></div></article></div></section>' + (PageFoot $b)

WritePage "$root\offers\index.html" (PageHead $b "Offers") + '<section class=page-hero><div class=container><h1>Pricing & Offers</h1></div></section><section class=section><div class=container pricing-grid><article class=price-card><h3>Starter</h3><p class=price-amount>$4,999</p></article><article class="price-card featured"><span class=badge-pop>Popular</span><h3>Pro</h3><p class=price-amount>$9,999</p></article><article class=price-card><h3>Enterprise</h3><p class=price-amount>$19,999</p></article></div></section>' + (PageFoot $b)

WritePage "$root\dashboard\index.html" (PageHead $b "Dashboard") + $dashSide + '<h1>Dashboard</h1><div class=metric-grid><article class=metric-card><motion class=label>Energy</div><div class=value>2,456 kWh</motion></article></div>' + $dashEnd + (PageFoot $b)

WritePage "$root\dashboard\quotes.html" (PageHead $b "Quotes") + $dashSide + '<h1>Quotes</h1><article class=quote-card><span class="status status-approved">Approved</span><h3>QT-2024-001</h3></article>' + $dashEnd + (PageFoot $b)

WritePage "$root\dashboard\payments.html" (PageHead $b "Payments") + $dashSide + '<h1>Payments</h1><article class=card><p>Last payment $142.50</p></article>' + $dashEnd + (PageFoot $b)

WritePage "$root\dashboard\settings.html" (PageHead $b "Settings") + $dashSide + '<h1>Settings</h1><form data-demo><label>Notifications</label><select><option>On</option></select><button class=btn btn-primary>Save</button></form>' + $dashEnd + (PageFoot $b)

WritePage "$root\dashboard\support.html" (PageHead $b "Support") + $dashSide + '<h1>Support</h1><a href=../contact.html class=btn btn-primary>Contact</a>' + $dashEnd + (PageFoot $b)

Write-Host "Done"
