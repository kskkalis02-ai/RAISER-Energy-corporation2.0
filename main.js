(function () {
  "use strict";

  const menuToggle = document.querySelector(".menu-toggle");
  const mobileNav = document.getElementById("mobile-nav");

  if (menuToggle && mobileNav) {
    menuToggle.addEventListener("click", () => {
      const open = mobileNav.classList.toggle("open");
      menuToggle.setAttribute("aria-expanded", String(open));
      mobileNav.setAttribute("aria-hidden", String(!open));
    });
    mobileNav.querySelectorAll("a").forEach((link) => {
      link.addEventListener("click", () => {
        mobileNav.classList.remove("open");
        menuToggle.setAttribute("aria-expanded", "false");
        mobileNav.setAttribute("aria-hidden", "true");
      });
    });
  }

  document.querySelectorAll(".filter-tabs").forEach((tabs) => {
    const grid = tabs.nextElementSibling;
    if (!grid) return;
    const cards = grid.querySelectorAll("[data-category]");
    tabs.addEventListener("click", (e) => {
      const btn = e.target.closest("button");
      if (!btn) return;
      tabs.querySelectorAll("button").forEach((b) => b.classList.remove("active"));
      btn.classList.add("active");
      const filter = btn.dataset.filter;
      cards.forEach((card) => {
        card.style.display =
          filter === "all" || card.dataset.category === filter ? "" : "none";
      });
    });
  });

  document.querySelectorAll("form[data-demo]").forEach((form) => {
    form.addEventListener("submit", (e) => {
      e.preventDefault();
      const btn = form.querySelector('button[type="submit"]');
      if (!btn) return;
      const prev = btn.textContent;
      btn.textContent = "Sent!";
      btn.disabled = true;
      setTimeout(() => {
        btn.textContent = prev;
        btn.disabled = false;
        form.reset();
      }, 2200);
    });
  });

  const dash = document.querySelector("[data-dashboard]");
  if (dash) {
    const page = location.pathname.split("/").pop().replace(".html", "") || "index";
    dash.querySelectorAll(".dashboard-sidebar a").forEach((a) => {
      const key = a.getAttribute("data-dash");
      if (key === page || (page === "index" && key === "index")) {
        a.classList.add("active");
      }
    });
  }

  const heroVideo = document.querySelector("[data-video-trigger]");
  if (heroVideo) {
    heroVideo.addEventListener("click", (e) => {
      e.preventDefault();
      alert("Installation overview video — connect your media URL here.");
    });
  }

  if (!window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
    const observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add("is-visible");
            observer.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.1, rootMargin: "0px 0px -30px 0px" }
    );
    document.querySelectorAll(".reveal").forEach((el) => observer.observe(el));
  } else {
    document.querySelectorAll(".reveal").forEach((el) => el.classList.add("is-visible"));
  }
})();
