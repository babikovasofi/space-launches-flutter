{{flutter_js}}
{{flutter_build_config}}

(async function () {
  const serviceWorkerVersion = {{flutter_service_worker_version}};
  if (serviceWorkerVersion !== null && 'serviceWorker' in navigator) {
    try {
      await Promise.race([
        (async function () {
          await navigator.serviceWorker.register(
            'service_worker.js?v=' + serviceWorkerVersion
          );
          await navigator.serviceWorker.ready;
          if (!navigator.serviceWorker.controller) {
            await new Promise(function (resolve) {
              const timeout = setTimeout(resolve, 3000);
              navigator.serviceWorker.addEventListener('controllerchange', function () {
                clearTimeout(timeout);
                resolve();
              }, { once: true });
            });
          }
        })(),
        new Promise(function (resolve) {
          setTimeout(resolve, 4000);
        }),
      ]);
    } catch (error) {
      console.warn('Service worker registration failed:', error);
    }
  }
  await _flutter.loader.load();
})();
