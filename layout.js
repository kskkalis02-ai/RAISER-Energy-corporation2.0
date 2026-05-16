(function () {
  const base = document.querySelector('meta[name="base-path"]')?.content || "";
  const current = location.pathname.split("/").pop() || "index.html";
  function isActive(href) { return href.endsWith(current); }
  function link(href, text, cls) {
    const el = document.createElement("a");
    el.href = href; el.textContent = text;
    if (cls) el.className = cls;
    if (isActive(href)) el.setAttribute("aria-current", "page");
    return el;
  }
  const nav = [
    { label: "Home", href: base + "index.html" },
    { label: "About Us", children: [
      { label: "About", href: base + "about/index.html" },
      { label: "Team", href: base + "about/team.html" },
      { label: "Mission", href: base + "about/mission.html" },
      { label: "Vision", href: base + "about/vision.html" }
    ]},
    { label: "Services", children: [
      { label: "All Services", href: base + "services/index.html" },
      { label: "Solar Installation", href: base + "services/installation.html" },
      { label: "Repair", href: base + "services/repair.html" }
    ]},
    { label: "Products", children: [
      { label: "All Products", href: base + "products/index.html" },
      { label: "Panels", href: base + "products/panels.html" },
      { label: "Battery", href: base + "products/battery.html" },
      { label: "Inverters", href: base + "products/inverter.html" }
    ]},
    { label: "Projects", children: [
      { label: "All Projects", href: base + "projects/index.html" },
      { label: "Gallery", href: base + "projects/gallery.html" }
    ]}
  ];
  const header = document.createElement("header");
  header.className = "site-header";
  const inner = document.createElement("div");
  inner.className = "header-inner container";
  const logo = document.createElement("a");
  logo.className = "logo";
  logo.href = base + "index.html";
  logo.innerHTML = '<img src="' + base + 'assets/logo.svg" alt="" width="36" height="36" /><div class="logo-text"><strong>RAISER</strong><span>Energy Corporation</span></div>';
  const navEl = document.createElement("nav");
  navEl.className = "nav-desktop";
  navEl.setAttribute("aria-label", "Primary");
  nav.forEach(function (item) {
    if (item.children) {
      const wrap = document.createElement("div");
      wrap.className = "nav-item";
      const btn = document.createElement("button");
      btn.type = "button"; btn.className = "nav-link"; btn.textContent = item.label + " \u25be";
      const drop = document.createElement("div");
      drop.className = "nav-dropdown";
      item.children.forEach(function (c) { drop.appendChild(link(c.href, c.label)); });
      wrap.append(btn, drop); navEl.appendChild(wrap);
    } else {
      navEl.appendChild(link(item.href, item.label, "nav-link" + (isActive(item.href) ? " active" : "")));
    }
  });
  navEl.appendChild(link(base + "offers/index.html", "Offers", "nav-link"));
  navEl.appendChild(link(base + "contact.html", "Contact", "nav-link"));
  const actions = document.createElement("div");
  actions.className = "header-actions";
  const menuBtn = document.createElement("button");
  menuBtn.type = "button"; menuBtn.className = "menu-toggle";
  menuBtn.setAttribute("aria-label", "Open menu"); menuBtn.setAttribute("aria-expanded", "false");
  menuBtn.innerHTML = "<span></span><span></span><span></span>";
  actions.append(link(base + "login.html", "Login", "btn btn-outline hide-mobile"), link(base + "contact.html", "Get Quote", "btn btn-primary hide-mobile"), menuBtn);
  inner.append(logo, navEl, actions);
  header.appendChild(inner);
  const mobile = document.createElement("div");
  mobile.id = "mobile-nav"; mobile.className = "mobile-nav"; mobile.setAttribute("aria-hidden", "true");
  nav.forEach(function (item) {
    if (item.children) {
      const d = document.createElement("details");
      const s = document.createElement("summary"); s.textContent = item.label; d.appendChild(s);
      item.children.forEach(function (c) { d.appendChild(link(c.href, c.label)); });
      mobile.appendChild(d);
    } else { mobile.appendChild(link(item.href, item.label)); }
  });
  [[base + "offers/index.html","Offers"],[base + "contact.html","Contact"],[base + "login.html","Login"],[base + "dashboard/index.html","Dashboard"]].forEach(function (x) { mobile.appendChild(link(x[0], x[1])); });
  document.body.prepend(header, mobile);
  const cta = document.createElement("section");
  cta.className = "cta-band";
  cta.innerHTML = '<div class="container"><h2>Ready to Switch to Solar Energy?</h2><p>Get a free consultation and personalized quote.</p><div class="actions"><a href="' + base + 'contact.html" class="btn btn-primary btn-lg">Get Free Quote</a><a href="tel:+15551234567" class="btn btn-outline btn-lg cta-call">Call Us Now</a></div><p class="note">No obligation \u00b7 Free site assessment \u00b7 Flexible financing</p></motion>';
  const foot = document.createElement("footer");
  foot.className = "site-footer";
  foot.innerHTML = '<div class="container"><div class="footer-grid"><div><a href="' + base + 'index.html" class="logo"><img src="' + base + 'assets/logo.svg" alt="" width="32" height="32"><div class="logo-text"><strong>RAISER</strong><span>Energy Corporation</span></div></a><p class="footer-tagline">Premium solar installations nationwide.</p></div><div><h4>Company</h4><a href="' + base + 'about/index.html">About</a><a href="' + base + 'contact.html">Contact</a></div><div><h4>Services</h4><a href="' + base + 'services/installation.html">Installation</a><a href="' + base + 'services/repair.html">Repair</a></motion><div><h4>Products</h4><a href="' + base + 'products/panels.html">Panels</a><a href="' + base + 'products/battery.html">Battery</a></div><div><h4>Account</h4><a href="' + base + 'login.html">Login</a><a href="' + base + 'dashboard/index.html">Dashboard</a></div></div><div class="footer-bottom"><span>&copy; 2026 Raiser Energy Corporation</span><span>All rights reserved</span></div></div>';
  var bad = "motion";
  cta.innerHTML = cta.innerHTML.split(bad).join("div");
  foot.innerHTML = foot.innerHTML.split(bad).join("div");
  header.querySelectorAll(bad).forEach(function (el) {
    var d = document.createElement("div");
    d.className = el.className; d.id = el.id;
    while (el.firstChild) d.appendChild(el.firstChild);
    el.replaceWith(d);
  });
  if (mobile.tagName === "MOTION") {
    var m = document.createElement("div");
    m.id = mobile.id; m.className = mobile.className;
    m.setAttribute("aria-hidden", mobile.getAttribute("aria-hidden"));
    while (mobile.firstChild) m.appendChild(mobile.firstChild);
    mobile.replaceWith(m);
  }
  const slot = document.getElementById("site-footer");
  const frag = document.createDocumentFragment();
  frag.append(cta, foot);
  if (slot) slot.appendChild(frag); else document.body.appendChild(frag);
})();
