const CACHE_NAME = "nova-one-shell-v8";
const APP_SHELL = [
  "./",
  "./index.html",
  "./operator.html",
  "./connect.html",
  "./manufacturers.html",
  "./products.html",
  "./fact-checker.html",
  "./manifest.webmanifest",
  "./icon.svg",
  "./docs/business-model.md",
  "./docs/backend-blueprint.md",
  "./docs/ai-operator-blueprint.md",
  "./docs/manufacturer-onboarding.md",
  "./docs/pilot-operations.md",
  "./docs/security-test-plan.md",
  "./docs/pilot-launch-checklist.md"
];
const APP_PATHS = new Set(APP_SHELL.map(path => new URL(path, self.location.href).pathname));

self.addEventListener("install", event => {
  event.waitUntil(caches.open(CACHE_NAME).then(cache => cache.addAll(APP_SHELL)));
  self.skipWaiting();
});

self.addEventListener("activate", event => {
  event.waitUntil(
    caches.keys()
      .then(keys => Promise.all(keys.filter(key => key !== CACHE_NAME).map(key => caches.delete(key))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener("fetch", event => {
  const request = event.request;
  if (request.method !== "GET") return;

  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return;

  // Never cache API or other dynamic responses. Only the explicit static
  // application shell is eligible for offline caching.
  if (url.pathname.startsWith("/api/")) return;

  if (request.mode === "navigate") {
    event.respondWith(
      fetch(request).catch(() => caches.match("./index.html"))
    );
    return;
  }

  if (!APP_PATHS.has(url.pathname)) return;

  event.respondWith(
    caches.match(request).then(cached => {
      if (cached) return cached;
      return fetch(request).then(response => {
        if (response.ok && response.type === "basic") {
          const copy = response.clone();
          caches.open(CACHE_NAME).then(cache => cache.put(request, copy));
        }
        return response;
      });
    })
  );
});
