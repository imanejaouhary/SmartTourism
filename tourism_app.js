/**
 * Smart Tourism Guide — Agadir
 * app.js  |  Interactivity only
 *
 * This file handles:
 *   - Tab switching between sections
 *   - Card filtering by category / price level
 *   - Animations
 *
 * It does NOT store any data.
 * All data comes from tourism_data.xml via tourism.xsl.
 */

// ─── TAB SWITCHING ───────────────────────────────────────────
/**
 * showSection(name, btn)
 * Hides all sections, shows the one matching `name`.
 * Updates the active state on the clicked tab button.
 */
function showSection(name, btn) {
  // Hide every section
  document.querySelectorAll(".section").forEach(function(s) {
    s.classList.remove("visible");
  });

  // Show the chosen section
  var target = document.getElementById("section-" + name);
  if (target) {
    target.classList.add("visible");
  }

  // Update tab button active states
  document.querySelectorAll(".tab-btn").forEach(function(b) {
    b.classList.remove("active");
  });
  if (btn) {
    btn.classList.add("active");
  }
}


// ─── CARD FILTERING ──────────────────────────────────────────
/**
 * filterCards(section, value, btn)
 * Shows only cards whose data-category or data-price-level
 * matches the selected filter value.
 *
 * @param section  "places" | "restaurants" | "activities"
 * @param value    filter string or "all"
 * @param btn      the clicked filter pill button
 */
function filterCards(section, value, btn) {
  var grid = document.getElementById("grid-" + section);
  if (!grid) return;

  var cards = grid.querySelectorAll(".card");

  cards.forEach(function(card) {
    if (value === "all") {
      card.style.display = "";
      card.style.animation = "fadeUp 0.25s ease both";
    } else {
      var cat   = card.getAttribute("data-category") || "";
      var level = card.getAttribute("data-price-level") || "";

      var matches = cat === value || level === value;
      card.style.display = matches ? "" : "none";

      if (matches) {
        card.style.animation = "none";
        // Force reflow so animation restarts
        void card.offsetWidth;
        card.style.animation = "fadeUp 0.25s ease both";
      }
    }
  });

  // Update active pill state within this section's filter bar
  var filterBar = document.getElementById("filter-" + section);
  if (filterBar) {
    filterBar.querySelectorAll(".filter-pill").forEach(function(p) {
      p.classList.remove("active");
    });
  }
  if (btn) {
    btn.classList.add("active");
  }
}


// ─── CARD HOVER ENHANCEMENT ──────────────────────────────────
/**
 * Adds a subtle zellige corner texture on hover.
 * This is purely decorative — CSS handles the main hover state.
 */
document.addEventListener("DOMContentLoaded", function() {
  var cards = document.querySelectorAll(".card");

  cards.forEach(function(card) {
    // Staggered entrance animation
    var index = Array.from(card.parentNode.children).indexOf(card);
    card.style.animationDelay = (index * 0.06) + "s";
    card.style.animation = "fadeUp 0.3s ease both";
    card.style.animationFillMode = "both";
  });
});


// ─── KEYBOARD NAVIGATION ─────────────────────────────────────
document.addEventListener("keydown", function(e) {
  var tabs = ["places", "restaurants", "activities"];
  var btns = document.querySelectorAll(".tab-btn");

  if (e.key === "1") { showSection("places",      btns[0]); }
  if (e.key === "2") { showSection("restaurants", btns[1]); }
  if (e.key === "3") { showSection("activities",  btns[2]); }
});
