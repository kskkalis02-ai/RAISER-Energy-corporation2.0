$R = Split-Path $PSScriptRoot -Parent
$M = -join ([char[]](109,111,116,105,111,110))

function Save([string]$Path, [string]$Html) {
  $dir = Split-Path $Path
  if ($dir) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  $Html = $Html.Replace("<$M", "<div").Replace("</$M>", "</div>")
  [IO.File]::WriteAllText($Path, $Html)
}

function P([string]$b, [string]$t, [string]$body) {
  $html = @"
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="base-path" content="$b">
<title>$t | RAISER Energy Corporation</title>
<link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;600;700&family=DM+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${b}css/styles.css">
<link rel="icon" href="${b}assets/logo.svg" type="image/svg+xml">
</head>
<body>
<main>
$body
</main>
<div id="site-footer"></motion>
<script src="${b}js/layout.js"></script>
<script src="${b}js/main.js"></script>
</body>
</html>
"@
  return $html.Replace("<$M", "<div").Replace("</$M>", "</div>")
}

$b = "../"
$dash = '<div class="dashboard-layout" data-dashboard><aside class="dashboard-sidebar"><a href="index.html" data-dash="index">Overview</a><a href="quotes.html" data-dash="quotes">Quotes</a><a href="payments.html" data-dash="payments">Payments</a><a href="settings.html" data-dash="settings">Settings</a><a href="support.html" data-dash="support">Support</a></aside><div class="dashboard-main">'
$dashEnd = '</div></motion>'

Save "$R\about\team.html" (P $b "Team" @'
<section class="page-hero"><div class="container"><h1>Meet Our Team</h1><p>Dedicated professionals committed to clean energy solutions.</p></div></section>
<section class="section"><motion class="container team-grid">
<article class="team-card"><div class="avatar"></div><h3>John Smith</h3><p class="role">CEO & Founder</p><p>20+ years in renewable energy</p></article>
<article class="team-card"><div class="avatar"></div><h3>Sarah Johnson</h3><p class="role">CTO</p><p>Solar technology & smart grid expert</p></article>
<article class="team-card"><div class="avatar"></div><h3>Michael Chen</h3><p class="role">Head of Operations</p><p>500+ installations annually</p></article>
<article class="team-card"><div class="avatar"></div><h3>Emily Davis</h3><p class="role">Sales Director</p><p>10 years helping families go solar</p></article>
<article class="team-card"><div class="avatar"></motion><h3>David Wilson</h3><p class="role">Lead Engineer</p><p>Certified installation expert</p></article>
<article class="team-card"><div class="avatar"></div><h3>Lisa Brown</h3><p class="role">Customer Success</p><p>Seamless customer experience</p></article>
</div></section>
'@)

Save "$R\about\mission.html" (P $b "Mission" @'
<section class="page-hero"><div class="container"><h1>Our Mission</h1></div></section>
<section class="section"><div class="container content-narrow"><article class="card"><p>To accelerate the world transition to sustainable energy by providing high-quality, affordable solar solutions that empower individuals and businesses to take control of their energy future.</p></article></div></section>
'@)

Save "$R\about\vision.html" (P $b "Vision" @'
<section class="page-hero"><div class="container"><h1>Our Vision</h1></div></section>
<section class="section"><div class="container content-narrow"><article class="card"><p>A world where clean, renewable energy powers every home and business — where sustainable living is the standard for generations to come.</p></article></div></section>
'@)

Save "$R\services\index.html" (P $b "Services" @'
<section class="page-hero"><div class="container"><span class="eyebrow">Our Services</span><h1>Complete Solar Solutions</h1><p>End-to-end solar services from installation to maintenance.</p></div></section>
<section class="section"><div class="container card-grid">
<article class="card"><div class="card-icon">&#128736;</div><h3>Solar Installation</h3><p>Professional high-efficiency panel installation.</p><ul class="check-list"><li>Site assessment</li><li>Permit handling</li><li>Grid connection</li></ul><a href="installation.html" class="btn btn-primary btn-sm">Learn more</a></article>
<article class="card"><div class="card-icon">&#9889;</div><h3>Repair & Maintenance</h3><p>Keep your system at peak performance.</p><ul class="check-list"><li>Inspections</li><li>Cleaning</li><li>Emergency repair</li></ul><a href="repair.html" class="btn btn-outline btn-sm">Learn more</a></article>
</div></section>
<section class="section section-alt"><div class="container"><header class="section-header"><h2>Additional Services</h2></header><div class="card-grid">
<article class="card"><h3>Warranty Support</h3><p>Industry-leading product and workmanship coverage.</p></article>
<article class="card"><h3>Energy Consultation</h3><p>Custom recommendations for your property.</p></article>
<article class="card"><h3>Performance Monitoring</h3><p>Real-time production tracking via app.</p></article>
<article class="card"><h3>24/7 Support</h3><p>Always-on customer service team.</p></article>
</div></div></section>
<section class="section"><div class="container"><header class="section-header"><h2>Our Process</h2></header><div class="process-grid">
<article class="process-step"><motion class="num">01</div><h3>Consultation</h3><p>Free energy assessment</p></article>
<article class="process-step"><div class="num">02</div><h3>Design</h3><p>Custom system design</p></article>
<article class="process-step"><div class="num">03</div><h3>Installation</h3><p>Professional install</p></article>
<article class="process-step"><div class="num">04</div><h3>Activation</h3><p>Monitoring setup</p></article>
</div></div></section>
'@)

Save "$R\services\installation.html" (P $b "Solar Installation" @'
<section class="page-hero"><div class="container"><a class="back-link" href="index.html">&larr; Back to Services</a><h1>Solar Panel Installation</h1><p>Certified installation for maximum energy generation and lasting value.</p><div class="hero-actions" style="margin-top:1rem"><a href="../contact.html" class="btn btn-primary">Get Free Quote</a><a href="#process" class="btn btn-outline">View Process</a></div></div></section>
<section class="section"><div class="container card-grid">
<article class="card"><h3>Up to 70% Savings</h3><p>Reduce electricity bills dramatically.</p></article>
<article class="card"><h3>25-Year Warranty</h3><p>Industry-leading protection.</p></article>
<article class="card"><h3>1-3 Day Install</h3><p>Fast residential turnaround.</p></article>
<article class="card"><h3>Certified Technicians</h3><p>Licensed factory-trained pros.</p></article>
</motion></section>
<section id="process" class="section section-alt"><div class="container"><header class="section-header"><h2>Installation Process</h2></header><div class="process-grid">
<article class="process-step"><div class="num">01</div><h3>Free Consultation</h3><p>Assess energy needs and roof condition.</p></article>
<article class="process-step"><div class="num">02</div><h3>System Design</h3><p>Custom optimized design.</p></article>
<article class="process-step"><div class="num">03</div><h3>Permits</h3><p>We handle all paperwork.</p></article>
<article class="process-step"><div class="num">04</div><h3>Installation</h3><p>1-3 days for most homes.</p></article>
<article class="process-step"><div class="num">05</motion><h3>Inspection</h3><p>Final approval and activation.</p></article>
<article class="process-step"><div class="num">06</div><h3>Monitoring</h3><p>Ongoing support and tracking.</p></article>
</div></div></section>
<section class="section"><div class="container content-narrow"><h2>What is Included</h2><ul class="check-list"><li>Premium panels with 25-year warranty</li><li>High-efficiency inverter</li><li>Mounting hardware & wiring</li><li>Permits & inspections</li><li>Grid connection</li><li>Monitoring setup</li></ul></div></section>
'@)

Save "$R\services\repair.html" (P $b "Repair & Maintenance" @'
<section class="page-hero"><div class="container"><a class="back-link" href="index.html">&larr; Back to Services</a><h1>Repair & Maintenance</h1><p>Comprehensive services to keep your solar system running at peak performance.</p></div></section>
<section class="section"><div class="container split-section"><div><ul class="check-list"><li>Regular system inspections</li><li>Panel cleaning services</li><li>Inverter diagnostics</li><li>Wiring and connection checks</li><li>Performance optimization</li><li>Emergency repairs</li></ul><a href="../contact.html" class="btn btn-primary">Request Service</a></div><div class="card"><h3>24/7 Emergency Line</h3><p>Call <a href="tel:+15551234567">+1 (555) 123-4567</a> for urgent system issues.</p></motion></div></section>
'@)

Save "$R\products\index.html" (P $b "Products" @'
<section class="page-hero"><div class="container"><span class="eyebrow">Our Products</span><h1>Premium Solar Equipment</h1><p>Reliable products from world-leading manufacturers.</p></div></section>
<section class="section"><div class="container card-grid">
<article class="card product-card"><h3>Solar Panels</h3><p>Up to 22% efficiency, 25-year warranty.</p><a href="panels.html" class="card-link">View panels &rarr;</a></article>
<article class="card product-card"><h3>Battery Storage</h3><p>10-20kWh lithium backup systems.</p><a href="battery.html" class="card-link">View batteries &rarr;</a></article>
<article class="card product-card"><h3>Inverters</h3><p>98% efficiency with monitoring.</p><a href="inverter.html" class="card-link">View inverters &rarr;</a></article>
</div><div class="brand-logos"><span>SunPower</span><span>LG Solar</span><span>Panasonic</span><span>Tesla</span><span>Enphase</span><span>SolarEdge</span></div></section>
'@)

Save "$R\products\panels.html" (P $b "Solar Panels" @'
<section class="page-hero"><div class="container"><a class="back-link" href="index.html">Products</a><h1>Solar Panels</h1><p>High-efficiency monocrystalline and polycrystalline panels.</p></div></section>
<section class="section"><div class="container product-detail"><motion class="spec-grid"><div class="spec-item"><strong>Efficiency</strong>Up to 22%</motion><div class="spec-item"><strong>Warranty</strong>25 years</div><div class="spec-item"><strong>Output</strong>400-600W</div><div class="spec-item"><strong>Type</strong>Mono/Poly</div></div><ul class="check-list"><li>PERC technology</li><li>Anti-reflective coating</li><li>Weather resistant</li><li>Low degradation</li></ul><a href="../contact.html" class="btn btn-primary">Get a Quote</a></div></section>
'@)

Save "$R\products\battery.html" (P $b "Battery Storage" @'
<section class="page-hero"><motion class="container"><a class="back-link" href="index.html">Products</a><h1>Battery Storage</h1><p>Store excess energy for peak hours and outages.</p></div></section>
<section class="section"><div class="container product-detail"><div class="spec-grid"><motion class="spec-item"><strong>Capacity</strong>10-20kWh</div><div class="spec-item"><strong>Warranty</strong>10 years</div><motion class="spec-item"><strong>Efficiency</strong>95%+</div><div class="spec-item"><strong>Cycles</strong>6000+</div></div><ul class="check-list"><li>Lithium-ion technology</li><li>Seamless backup</li><li>Smart management</li><li>Scalable capacity</li></ul></div></section>
'@)

Save "$R\products\inverter.html" (P $b "Inverters" @'
<section class="page-hero"><div class="container"><a class="back-link" href="index.html">Products</a><h1>Inverters</h1><p>String and micro inverters for optimal performance.</p></div></section>
<section class="section"><div class="container product-detail"><div class="spec-grid"><div class="spec-item"><strong>Efficiency</strong>98%</div><div class="spec-item"><strong>Warranty</strong>12 years</div><div class="spec-item"><strong>Type</strong>String/Micro</div><div class="spec-item"><strong>Monitoring</strong>Real-time</div></div><ul class="check-list"><li>MPPT tracking</li><li>Grid-tie ready</li><li>Remote monitoring</li></ul></div></section>
'@)

Save "$R\projects\index.html" (P $b "Projects" @'
<section class="page-hero"><div class="container"><h1>Our Projects</h1><p>Successful installations across residential and commercial properties.</p></motion></section>
<section class="section"><div class="container"><motion class="filter-tabs"><button type="button" class="active" data-filter="all">All</button><button type="button" data-filter="residential">Residential</button><button type="button" data-filter="commercial">Commercial</button></div>
<div class="project-grid">
<article class="project-card" data-category="residential"><div class="thumb"></div><div class="body"><span class="tag">residential</span><h3>Modern Family Residence</h3><p>Greenville, SC &middot; 8.5 kW</p></article>
<article class="project-card" data-category="commercial"><div class="thumb commercial"></div><div class="body"><span class="tag">commercial</span><h3>Tech Office Complex</h3><p>Charlotte, NC &middot; 150 kW</p></article>
<article class="project-card" data-category="residential"><div class="thumb"></div><div class="body"><span class="tag">residential</span><h3>Suburban Dream Home</h3><p>Atlanta, GA &middot; 12 kW</p></article>
<article class="project-card" data-category="commercial"><div class="thumb commercial"></motion><div class="body"><span class="tag">commercial</span><h3>Manufacturing Facility</h3><p>Nashville, TN &middot; 200 kW</p></article>
</div><p style="text-align:center;margin-top:2rem"><a href="gallery.html" class="btn btn-primary">Full Gallery</a></p></div></section>
'@)

Save "$R\projects\gallery.html" (P $b "Gallery" @'
<section class="page-hero"><div class="container"><a class="back-link" href="index.html">Projects</a><h1>Project Gallery</h1><p>Explore our portfolio of solar installations.</p></div></section>
<section class="section"><div class="container project-grid">
<article class="project-card"><div class="thumb"></div><div class="body"><h3>Modern Residential</h3><p>Atlanta, GA &middot; 10 kW</p></article>
<article class="project-card"><div class="thumb commercial"></div><div class="body"><h3>Family Home</h3><p>Charlotte, NC &middot; 8.5 kW</p></article>
<article class="project-card"><div class="thumb"></div><div class="body"><h3>Office Complex</h3><p>Nashville, TN &middot; 150 kW</p></article>
<article class="project-card"><div class="thumb"></div><div class="body"><h3>Eco Villa</h3><p>Raleigh, NC &middot; 15 kW</p></article>
<article class="project-card"><div class="thumb commercial"></div><div class="body"><h3>Shopping Center</h3><p>Columbia, SC &middot; 300 kW</p></article>
<article class="project-card"><motion class="thumb"></div><motion class="body"><h3>Battery Install</h3><p>Charleston &middot; 20 kWh</p></article>
</div></section>
'@)

Save "$R\offers\index.html" (P $b "Offers" @'
<section class="page-hero"><div class="container"><span class="eyebrow">Special Offers</span><h1>Pricing &amp; Offers</h1><p>Transparent pricing, discounts, and flexible EMI plans.</p></div></section>
<section class="section"><div class="container"><header class="section-header"><h2>Pricing Plans</h2></header><div class="pricing-grid">
<article class="price-card"><h3>Starter</h3><p class="subtitle">Small homes</p><p class="price-amount">$4,999 <small>starting</small></p><ul class="price-features"><li>3-5 kW system</li><li>5-10 panels</li><li>10-year warranty</li></ul><a href="../contact.html" class="btn btn-outline" style="width:100%">Get Quote</a></article>
<article class="price-card featured"><span class="badge-pop">Most Popular</span><h3>Professional</h3><p class="subtitle">Families</p><p class="price-amount">$9,999 <small>starting</small></p><ul class="price-features"><li>6-10 kW system</li><li>25-year warranty</li><li>Smart monitoring</li><li>Priority support</li></ul><a href="../contact.html" class="btn btn-primary" style="width:100%">Get Quote</a></article>
<article class="price-card"><h3>Enterprise</h3><p class="subtitle">Commercial</p><p class="price-amount">$19,999 <small>starting</small></p><ul class="price-features"><li>15+ kW system</li><li>Battery included</li><li>24/7 support</li></ul><a href="../contact.html" class="btn btn-outline" style="width:100%">Contact Sales</a></article>
</div></motion></section>
<section class="section section-alt"><div class="container"><header class="section-header"><h2>Current Discounts</h2></header><div class="card-grid">
<article class="card"><h3>10% OFF Early Bird</h3><p>Book within 30 days of consultation.</p></article>
<article class="card"><h3>$500 Referral Bonus</h3><p>Credit for you and your friend.</p></article>
<article class="card"><h3>15% Bundle Savings</h3><p>Panels + battery package discount.</p></article>
</div></div></section>
<section class="section"><div class="container"><header class="section-header"><h2>EMI Payment Options</h2></header><div class="card-grid">
<article class="card"><h3>12 Months</h3><p><strong>0% APR</strong> &middot; Min $5,000</p></article>
<article class="card"><h3>36 Months</h3><p><strong>5.99% APR</strong> &middot; Min $10,000</p></article>
<article class="card"><h3>60 Months</h3><p><strong>7.99% APR</strong> &middot; Min $15,000</p></article>
<article class="card"><h3>84 Months</h3><p><strong>9.99% APR</strong> &middot; Min $25,000</p></article>
</div><p style="text-align:center;color:var(--text-muted);margin-top:1.5rem">Subject to credit approval.</p></div></section>
'@)

$dashEnd = '</div></div>'
Save "$R\dashboard\index.html" (P $b "Dashboard" ($dash + @'
<h1 style="font-family:var(--font-display);margin:0 0 1.5rem">Dashboard</h1>
<div class="metric-grid">
<article class="metric-card"><div class="label">Energy Generated</motion><div class="value">2,456 kWh</div><div class="delta">+12% from last month</div></article>
<article class="metric-card"><div class="label">Savings</div><div class="value">$342.50</div><div class="delta">+8%</div></article>
<article class="metric-card"><div class="label">Efficiency</div><div class="value">94.2%</div></article>
<article class="metric-card"><div class="label">CO2 Offset</div><motion class="value">1.8 tons</div></article>
</div>
<div class="dashboard-panels" style="margin-top:1.5rem">
<div class="card"><h3>Energy Production</h3><div class="chart-placeholder">Weekly generation chart</div></div>
<div class="card"><h3>System Status</h3><ul class="status-list"><li>Panel Efficiency <strong>94%</strong></li><li>Battery <strong>78%</strong></li><li>Grid Export <strong>62%</strong></li></ul><p class="status-ok">All systems operational</p></div>
</div>
<div class="card" style="margin-top:1.5rem"><h3>Recent Activity</h3><ul class="activity-list"><li><span>Monthly payment</span><time>May 10</time></li><li><span>Maintenance scheduled</span><time>May 8</time></li><li><span>Peak day 32 kWh</span><time>May 5</time></li></ul></div>
'@ + $dashEnd))

Save "$R\dashboard\quotes.html" (P $b "Quotes" ($dash + @'
<h1>Quotes</h1>
<article class="quote-card"><span class="status status-approved">Approved</span><h3>QT-2024-001</h3><p>Created Mar 15 &middot; Valid until Apr 15</p><p><strong>5kW</strong> &middot; Rs. 150,000</p><div class="quote-actions"><a href="#">View</a><a href="#">PDF</a></div></article>
<article class="quote-card"><span class="status status-expired">Expired</span><h3>QT-2024-002</h3><p>3kW &middot; Rs. 95,000</p></article>
<article class="quote-card"><span class="status status-pending">Pending</span><h3>QT-2024-003</h3><p>10kW &middot; Rs. 280,000</p></article>
<aside class="card" style="margin-top:1.5rem"><h3>Quick Tips</h3><ul class="check-list"><li>Quotes valid 30 days</li><li>Free site survey</li><li>EMI available</li></ul></aside>
'@ + $dashEnd))

Save "$R\dashboard\payments.html" (P $b "Payments" ($dash + '<h1>Payments</h1><article class="card"><p><strong>May 10, 2024</strong> — Monthly payment $142.50</p></article><article class="card"><p><strong>Apr 10, 2024</strong> — Monthly payment $138.20</p></article>' + $dashEnd))
Save "$R\dashboard\settings.html" (P $b "Settings" ($dash + '<h1>Settings</h1><form class="form-grid" data-demo style="max-width:400px"><div><label>Email</label><input type="email" value="customer@email.com"></div><div><label>Notifications</label><select><option>Enabled</option><option>Disabled</option></select></div><button class="btn btn-primary">Save Changes</button></form>' + $dashEnd))
Save "$R\dashboard\support.html" (P $b "Support" ($dash + '<h1>Support</h1><article class="card"><h3>24/7 Online Support</h3><p>We are here to help with any system questions.</p><a href="../contact.html" class="btn btn-primary">Contact Support</a></article>' + $dashEnd))

Save "$R\contact.html" (P "" "Contact" @'
<section class="page-hero"><div class="container"><span class="eyebrow">Contact Us</span><h1>Get in Touch</h1><p>Free consultation and personalized quote within 24 hours.</p></div></section>
<section class="section"><div class="container contact-layout">
<div class="form-card"><h2>Request a Free Quote</h2><form class="form-grid" data-demo>
<div class="form-grid two"><div><label>First Name</label><input required></div><div><label>Last Name</label><input required></div></div>
<div><label>Email</label><input type="email" required></div><div><label>Phone</label><input type="tel"></div>
<div><label>Service</label><select><option>Solar Installation</option><option>Repair</option><option>Products</option><option>Financing</option></select></div>
<div><label>Message</label><textarea required placeholder="Tell us about your property..."></textarea></div>
<button type="submit" class="btn btn-primary">Send Message</button>
</form></div>
<div class="contact-info">
<article class="info-block"><h3>Phone</h3><p><a href="tel:+15551234567">+1 (555) 123-4567</a><br><a href="tel:+15559876543">+1 (555) 987-6543</a></p></article>
<article class="info-block"><h3>Email</h3><p>info@raiserenergy.com<br>support@raiserenergy.com</p></article>
<article class="info-block"><h3>Address</h3><p>123 Solar Street<br>Green City, GC 12345</p></article>
<article class="info-block"><h3>Hours</h3><p>Mon-Fri 8am-6pm<br>Sat 9am-2pm</p></article>
</div></div>
<div class="container"><div class="map-placeholder">Interactive map — Green City, GC</div>
<h2 style="font-family:var(--font-display);margin-top:3rem">FAQ</h2>
<article class="faq-item"><h3>How long does installation take?</h3><p>Most residential installs: 1-3 days.</p></article>
<article class="faq-item"><h3>What warranties apply?</h3><p>25-year panels, 10-12 year inverter, 5-year workmanship.</p></article>
<article class="faq-item"><h3>Do you handle permits?</h3><p>Yes, included with installation.</p></article>
<article class="faq-item"><h3>Financing options?</h3><p>0% for 12 months and up to 84 months. <a href="offers/index.html">View EMI plans</a></p></article>
</div></section>
'@)

Save "$R\login.html" (P "" "Login" @'
<section class="auth-layout"><div class="auth-card">
<div class="auth-tabs"><a href="login.html" class="active">Login</a><a href="register.html">Register</a></div>
<form class="form-grid" data-demo><motion><label>Email</label><input type="email" required></div><div><label>Password</label><input type="password" required></motion>
<p class="auth-forgot"><a href="#">Forgot password?</a></p>
<button type="submit" class="btn btn-primary" style="width:100%">Sign In</button>
</form>
<p class="auth-note">By continuing you agree to our Terms and Privacy Policy.</p>
<ul class="portal-perks"><li>View Quotes</li><li>Track Installation</li><li>Make Payments</li><li>Get Support</li></ul>
</div></section>
'@)

Save "$R\register.html" (P "" "Register" @'
<section class="auth-layout"><div class="auth-card">
<div class="auth-tabs"><a href="login.html">Login</a><a href="register.html" class="active">Register</a></div>
<form class="form-grid" data-demo>
<div class="form-grid two"><div><label>First Name</label><input required></div><motion><label>Last Name</label><input required></div></div>
<div><label>Email</label><input type="email" required></div><div><label>Password</label><input type="password" required minlength="8"></div>
<button type="submit" class="btn btn-primary" style="width:100%">Create Account</button>
</form>
<ul class="portal-perks"><li>Access customer portal</li><li>Track quotes &amp; installs</li><li>Manage payments online</li></ul>
</div></section>
'@)

# Fix all html in project
Get-ChildItem $R -Recurse -Filter *.html | ForEach-Object {
  $c = [IO.File]::ReadAllText($_.FullName)
  $n = $c.Replace("<$M", "<div").Replace("</$M>", "</div>")
  if ($c -ne $n) { [IO.File]::WriteAllText($_.FullName, $n) }
}
Write-Host "All pages complete"

