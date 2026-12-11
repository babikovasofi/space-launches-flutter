'use strict';

const version = new URL(self.location.href).searchParams.get('v') || 'dev';
const cacheName = 'space-launches-shell-' + version;
const scopeUrl = new URL(self.registration.scope);
const scopePath = scopeUrl.pathname;
const appRoot = scopeUrl.toString();
const indexUrl = new URL('index.html', scopeUrl).toString();
const cachePrefix = 'space-launches-shell-';

const staticFiles = [
  'index.html',
  'flutter_bootstrap.js',
  'main.dart.js',
  'manifest.json',
  'favicon.png',
  'canvaskit/chromium/canvaskit.js',
  'canvaskit/chromium/canvaskit.wasm',
  'assets/AssetManifest.bin',
  'assets/AssetManifest.bin.json',
  'assets/FontManifest.json',
  'assets/fonts/MaterialIcons-Regular.otf',
];

const staticUrls = staticFiles.map((file) => new URL(file, scopeUrl).toString());

self.addEventListener('install', (event) => {
  event.waitUntil(
    (async () => {
      const cache = await caches.open(cacheName);
      const requests = [appRoot, ...staticUrls].map(
        (url) => new Request(url, { cache: 'reload' })
      );
      await cache.addAll(requests);
      await self.skipWaiting();
    })()
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    (async () => {
      const keys = await caches.keys();
      await Promise.all(
        keys
          .filter((key) => key.startsWith(cachePrefix) && key !== cacheName)
          .map((key) => caches.delete(key))
      );
      await self.clients.claim();
    })()
  );
});

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET') return;

  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return;

  if (request.mode === 'navigate') {
    const indexPath = new URL('index.html', scopeUrl).pathname;
    if (url.pathname === scopePath || url.pathname === indexPath) {
      event.respondWith(networkFirstNavigation(request));
    }
    return;
  }

  const path = url.pathname.startsWith(scopePath)
    ? url.pathname.slice(scopePath.length)
    : url.pathname.replace(/^\//, '');

  if (staticFiles.includes(path)) {
    event.respondWith(networkFirstAsset(request, path));
  }
});

async function networkFirstNavigation(request) {
  try {
    return await fetch(request);
  } catch (_) {
    const cache = await caches.open(cacheName);
    return (await cache.match(indexUrl)) || Response.error();
  }
}

async function networkFirstAsset(request, path) {
  const cache = await caches.open(cacheName);
  try {
    const response = await fetch(request);
    if (response.ok) {
      await cache.put(request, response.clone());
    }
    return response;
  } catch (_) {
    return (await cache.match(new URL(path, scopeUrl).toString())) || Response.error();
  }
}
