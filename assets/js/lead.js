/* Club Pedal — captura de leads (Supabase REST o almacenamiento local) */
(function () {
  "use strict";

  var cfg = window.APP_CONFIG || {};
  var forms = document.querySelectorAll("[data-lead-form]");
  if (!forms.length) return;

  function validEmail(value) {
    return /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(value);
  }

  function saveLocal(payload) {
    try {
      var key = "cp_leads";
      var list = JSON.parse(localStorage.getItem(key) || "[]");
      list.push(payload);
      localStorage.setItem(key, JSON.stringify(list));
      return true;
    } catch (err) {
      return false;
    }
  }

  function sendToSupabase(payload) {
    var url = cfg.supabaseUrl.replace(/\/$/, "") + "/rest/v1/leads";
    return fetch(url, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        apikey: cfg.supabaseAnonKey,
        Authorization: "Bearer " + cfg.supabaseAnonKey,
        Prefer: "return=minimal",
      },
      body: JSON.stringify(payload),
    });
  }

  forms.forEach(function (form) {
    var status = form.querySelector("[data-form-status]");
    var success = form.parentElement.querySelector("[data-lead-success]");
    var button = form.querySelector("button[type=submit]");
    var originalLabel = button ? button.textContent : "";

    form.addEventListener("submit", function (e) {
      e.preventDefault();

      var data = new FormData(form);
      var name = String(data.get("name") || "").trim();
      var email = String(data.get("email") || "").trim().toLowerCase();
      var goal = String(data.get("goal") || "").trim();
      var consent = data.get("consent");
      var honeypot = String(data.get("website") || "");

      if (honeypot) return; // bots

      function error(message) {
        if (status) {
          status.textContent = message;
          status.className = "form-status is-error";
        }
      }

      if (name.length < 2) return error("Escribe tu nombre para personalizar el plan.");
      if (!validEmail(email)) return error("Revisa tu correo: parece incompleto.");
      if (!consent) return error("Necesitamos tu consentimiento para enviarte el plan.");

      var payload = {
        name: name,
        email: email,
        goal: goal || null,
        source: form.getAttribute("data-source") || "web",
        consent: true,
      };

      if (button) {
        button.disabled = true;
        button.textContent = "Enviando…";
      }
      if (status) {
        status.textContent = "";
        status.className = "form-status";
      }

      var request;
      if (cfg.supabaseUrl && cfg.supabaseAnonKey) {
        request = sendToSupabase(payload).then(function (res) {
          if (res.ok) return true;
          if (res.status === 409) throw new Error("duplicate");
          throw new Error("network");
        });
      } else {
        // Modo desarrollo: guarda en el navegador para poder probar el flujo.
        request = new Promise(function (resolve) {
          setTimeout(function () {
            resolve(saveLocal(payload));
          }, 550);
        });
      }

      request
        .then(function () {
          try {
            localStorage.setItem("cp_lead_name", name);
          } catch (err) { /* noop */ }

          form.hidden = true;
          if (success) {
            success.hidden = false;
            var nameSlot = success.querySelector("[data-success-name]");
            if (nameSlot) nameSlot.textContent = name;
            success.focus({ preventScroll: true });
            success.scrollIntoView({ behavior: "smooth", block: "center" });
          }
          if (window.showToast) {
            window.showToast("Listo. Revisa tu correo en unos minutos.");
          }
        })
        .catch(function (err) {
          if (err && err.message === "duplicate") {
            error("Ese correo ya está en la lista. Revisa tu bandeja o escríbenos.");
          } else {
            error("No pudimos guardar tus datos. Intenta de nuevo o escríbenos por correo.");
          }
        })
        .finally(function () {
          if (button) {
            button.disabled = false;
            button.textContent = originalLabel;
          }
        });
    });
  });

  /* Saludo personalizado si ya dejó su correo antes */
  var storedName = null;
  try { storedName = localStorage.getItem("cp_lead_name"); } catch (err) { /* noop */ }
  if (storedName) {
    document.querySelectorAll("[data-returning-name]").forEach(function (el) {
      el.textContent = storedName;
    });
  }
})();
