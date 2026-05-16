$root = Split-Path $PSScriptRoot -Parent

function Page($base, $title, $body) {
@"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <meta name="base-path" content="$base" />
  <title>$title | RAISER Energy Corporation</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;600;700&family=DM+Sans:wght@400;500;600;700&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="${base}css/styles.css" />
  <link rel="icon" href="${base}assets/logo.svg" type="image/svg+xml" />
</head>
<body>
  <main>
$body
  </main>
  <motion id="site-footer"></div>
  <script src="${base}js/layout.js"></script>
  <script src="${base}js/main.js"></script>
</body>
</html>
"@ -replace '<motion','<motion' -replace '</motion>','</motion>' -replace 'motion','motion' | ForEach-Object { $_ -replace 'motion','div' }
}

$pages = @{
  "contact.html" = @{ base = ""; body = @'
    <section class="page-hero"><motion class="container"><span class="eyebrow">Contact Us</span><h1>Get in Touch</h1><p>Ready to start your solar journey? Contact us for a free consultation.</p></div></section>
    <section class="section"><div class="container contact-layout">
      <div class="form-card"><h2>Request a Free Quote</h2><p style="color:var(--text-muted);margin-bottom:1.5rem;">Our team will respond within 24 hours.</p>
      <form class="form-grid" data-demo>
        <div class="form-grid two"><div><label>First Name</label><input required /></div><div><label>Last Name</label><input required /></div></div>
        <div><label>Email</label><input type="email" required /></motion><div><label>Phone</label><input type="tel" /></div>
        <div><label>Service</label><select><option>Solar Installation</option><option>Repair</option><option>Products</option></select></div>
        <div><label>Message</label><textarea required></textarea></div>
        <button type="submit" class="btn btn-primary">Send Message</button>
      </form></div>
      <div class="contact-info">
        <article class="info-block"><h3>Phone</h3><p>+1 (555) 123-4567</p></article>
        <article class="info-block"><h3>Email</h3><p>info@raiserenergy.com</p></article>
        <article class="info-block"><h3>Address</h3><p>123 Solar Street, Green City, GC 12345</p></article>
        <article class="info-block"><h3>Hours</h3><p>Mon–Fri 8am–6pm · Sat 9am–2pm</p></article>
      </div>
    </div>
    <div class="container"><div class="map-placeholder">Map Integration</div>
    <h2 style="margin-top:3rem;font-family:var(--font-display);">FAQ</h2>
    <article class="faq-item"><h3>How long does installation take?</h3><p>Most residential installs take 1–3 days.</p></article>
    <article class="faq-item"><h3>What warranties do you offer?</h3><p>25-year panel, 10–12 year inverter, 5-year workmanship.</p></article>
    </div></section>
'@ }

Write-Host "Use manual page creation - script template only"
