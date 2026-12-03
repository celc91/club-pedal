/* Club Pedal — interacciones base (sin dependencias) */
(function () {
  "use strict";

  var cfg = window.APP_CONFIG || {};
  var doc = document;

  /* ---------- Header con sombra al hacer scroll ---------- */
  var header = doc.querySelector("[data-header]");
  if (header) {
    var onScroll = function () {
      header.classList.toggle("is-scrolled", window.scrollY > 8);
    };
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
  }

  /* ---------- Menú móvil ---------- */
  var toggle = doc.querySelector("[data-nav-toggle]");
  var nav = doc.querySelector("[data-nav]");
  if (toggle && nav) {
    toggle.addEventListener("click", function () {
      var open = nav.classList.toggle("is-open");
      toggle.setAttribute("aria-expanded", open ? "true" : "false");
      toggle.setAttribute("aria-label", open ? "Cerrar menú" : "Abrir menú");
    });
    nav.addEventListener("click", function (e) {
      if (e.target.closest("a")) {
        nav.classList.remove("is-open");
        toggle.setAttribute("aria-expanded", "false");
      }
    });
    doc.addEventListener("keydown", function (e) {
      if (e.key === "Escape" && nav.classList.contains("is-open")) {
        nav.classList.remove("is-open");
        toggle.setAttribute("aria-expanded", "false");
        toggle.focus();
      }
    });
  }

  /* ---------- Año en el footer ---------- */
  doc.querySelectorAll("[data-year]").forEach(function (el) {
    el.textContent = String(new Date().getFullYear());
  });

  /* ---------- Toast ---------- */
  var toast = doc.querySelector("[data-toast]");
  if (!toast) {
    toast = doc.createElement("div");
    toast.className = "toast";
    toast.setAttribute("role", "status");
    toast.setAttribute("aria-live", "polite");
    toast.setAttribute("data-toast", "");
    doc.body.appendChild(toast);
  }
  var toastTimer;
  function showToast(message) {
    toast.textContent = message;
    toast.classList.add("is-visible");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(function () {
      toast.classList.remove("is-visible");
    }, 4200);
  }
  window.showToast = window.showToast || showToast;

  /* ---------- WhatsApp ---------- */
  var waLinks = doc.querySelectorAll("[data-whatsapp]");
  if (cfg.whatsapp) {
    waLinks.forEach(function (el) {
      var text = el.getAttribute("data-whatsapp") || "Hola, quiero información sobre Club Pedal.";
      el.href = "https://wa.me/" + cfg.whatsapp + "?text=" + encodeURIComponent(text);
      el.target = "_blank";
      el.rel = "noopener";
    });
  } else {
    waLinks.forEach(function (el) {
      el.hidden = true;
      var item = el.closest("li");
      if (item) item.hidden = true;
    });
  }

  /* ---------- Links de pago ---------- */
  var checkoutLinks = doc.querySelectorAll("[data-checkout]");
  checkoutLinks.forEach(function (el) {
    var key = el.getAttribute("data-checkout");
    var url = cfg.checkout && cfg.checkout[key];
    if (url) {
      el.href = url;
      el.target = "_blank";
      el.rel = "noopener";
    } else {
      el.setAttribute("aria-disabled", "true");
      el.addEventListener("click", function (e) {
        e.preventDefault();
        showToast("Checkout pendiente: configura el link de pago en assets/js/config.js");
      });
    }
  });

  /* ---------- Video de muestra (pendiente) ---------- */
  doc.querySelectorAll("[data-sample-video]").forEach(function (btn) {
    btn.addEventListener("click", function () {
      showToast("El video de muestra estará disponible cuando se grabe el programa.");
    });
  });

  /* ---------- CTA móvil: ocultar al llegar al final ---------- */
  var mobileCta = doc.querySelector("[data-mobile-cta]");
  if (mobileCta) {
    var footer = doc.querySelector(".site-footer");
    if (footer && "IntersectionObserver" in window) {
      var fio = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
          mobileCta.style.opacity = entry.isIntersecting ? "0" : "1";
          mobileCta.style.pointerEvents = entry.isIntersecting ? "none" : "auto";
        });
      }, { threshold: 0.1 });
      fio.observe(footer);
    }
  }

  /* ---------- Redes ---------- */
  doc.querySelectorAll("[data-instagram]").forEach(function (el) {
    if (cfg.instagram) el.href = cfg.instagram;
  });
  doc.querySelectorAll("[data-tiktok]").forEach(function (el) {
    if (cfg.tiktok) el.href = cfg.tiktok;
  });
})();
