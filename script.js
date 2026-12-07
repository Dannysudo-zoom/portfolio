/* ==========================================================================
   Daniel Efrem — portfolio interactions
   ========================================================================== */

(() => {
  "use strict";

  const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  const finePointer = window.matchMedia("(hover: hover) and (pointer: fine)").matches;

  /* ---------- Current year ---------- */
  const yearEl = document.getElementById("year");
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());

  /* ---------- Local clock ---------- */
  const clockEl = document.getElementById("clock");
  if (clockEl) {
    const formatter = new Intl.DateTimeFormat(undefined, {
      hour: "numeric",
      minute: "2-digit",
    });
    const tickClock = () => {
      clockEl.textContent = formatter.format(new Date());
    };
    tickClock();
    window.setInterval(tickClock, 30000);
  }

  /* ---------- Scroll progress + sticky nav ---------- */
  const nav = document.getElementById("nav");
  const progressBar = document.getElementById("progressBar");

  const onScroll = () => {
    const scrollTop = window.scrollY;
    const scrollable = document.documentElement.scrollHeight - window.innerHeight;

    if (nav) nav.classList.toggle("scrolled", scrollTop > 24);
    if (progressBar) {
      progressBar.style.width = scrollable > 0 ? `${(scrollTop / scrollable) * 100}%` : "0%";
    }
  };

  window.addEventListener("scroll", onScroll, { passive: true });
  onScroll();

  /* ---------- Reveal on scroll ---------- */
  const revealEls = document.querySelectorAll(".reveal");

  if (!reduceMotion && "IntersectionObserver" in window) {
    const revealObserver = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add("in");
            revealObserver.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.12, rootMargin: "0px 0px -8% 0px" }
    );

    revealEls.forEach((el) => revealObserver.observe(el));
  } else {
    revealEls.forEach((el) => el.classList.add("in"));
  }

  /* ---------- Active nav link ---------- */
  const navLinks = Array.from(document.querySelectorAll("[data-nav]"));
  const sections = navLinks
    .map((link) => document.querySelector(link.getAttribute("href")))
    .filter(Boolean);

  if (sections.length && "IntersectionObserver" in window) {
    const sectionObserver = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (!entry.isIntersecting) return;
          navLinks.forEach((link) => {
            const isCurrent = link.getAttribute("href") === `#${entry.target.id}`;
            link.classList.toggle("active", isCurrent);
            if (isCurrent) link.setAttribute("aria-current", "true");
            else link.removeAttribute("aria-current");
          });
        });
      },
      { rootMargin: "-42% 0px -52% 0px", threshold: 0 }
    );

    sections.forEach((section) => sectionObserver.observe(section));
  }

  /* ---------- Custom cursor ---------- */
  if (finePointer && !reduceMotion) {
    const cursor = document.querySelector(".cursor");
    if (cursor) {
      document.documentElement.classList.add("has-cursor");

      let targetX = window.innerWidth / 2;
      let targetY = window.innerHeight / 2;
      let currentX = targetX;
      let currentY = targetY;

      window.addEventListener("mousemove", (event) => {
        targetX = event.clientX;
        targetY = event.clientY;
      });

      const renderCursor = () => {
        currentX += (targetX - currentX) * 0.18;
        currentY += (targetY - currentY) * 0.18;
        cursor.style.transform = `translate(${currentX}px, ${currentY}px) translate(-50%, -50%)`;
        window.requestAnimationFrame(renderCursor);
      };
      renderCursor();

      const interactive = document.querySelectorAll("a, button, [data-cursor]");
      interactive.forEach((el) => {
        el.addEventListener("mouseenter", () => cursor.classList.add("grow"));
        el.addEventListener("mouseleave", () => cursor.classList.remove("grow"));
      });
    }
  }

  /* ---------- Magnetic buttons ---------- */
  if (finePointer && !reduceMotion) {
    document.querySelectorAll("[data-magnetic]").forEach((el) => {
      el.addEventListener("mousemove", (event) => {
        const rect = el.getBoundingClientRect();
        const offsetX = event.clientX - (rect.left + rect.width / 2);
        const offsetY = event.clientY - (rect.top + rect.height / 2);
        el.style.transform = `translate(${offsetX * 0.16}px, ${offsetY * 0.16}px)`;
      });

      el.addEventListener("mouseleave", () => {
        el.style.transform = "";
      });
    });
  }

  /* ---------- Hero artwork parallax ---------- */
  if (finePointer && !reduceMotion) {
    const hero = document.querySelector(".hero");
    const artFrame = document.querySelector(".hero-art .art-frame");

    if (hero && artFrame) {
      hero.addEventListener("mousemove", (event) => {
        const rect = hero.getBoundingClientRect();
        const x = (event.clientX - rect.left) / rect.width - 0.5;
        const y = (event.clientY - rect.top) / rect.height - 0.5;
        artFrame.style.transform = `translate(${x * 12}px, ${y * 12}px)`;
      });

      hero.addEventListener("mouseleave", () => {
        artFrame.style.transform = "";
      });
    }
  }
})();
