'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';
const RESOURCES = {
  "assets/AssetManifest.json": "b3fb786562d2aa3631c8f572f8813e38",
"assets/assets/fonts/cairo/Cairo-VariableFont_wght.TTF": "6d64639716c5d1ba9af0d3443b93be6c",
"assets/assets/fonts/cairo/static/Cairo-Black.TTF": "c3da5664903bac89a1e5a6f38e47a778",
"assets/assets/fonts/cairo/static/Cairo-Bold.TTF": "ef55322bc2031017175022b779940cb0",
"assets/assets/fonts/cairo/static/Cairo-ExtraBold.TTF": "0645b8a99ffdc54a258b3eb7f6d160b9",
"assets/assets/fonts/cairo/static/Cairo-ExtraLight.TTF": "a20fc041a3249119d5ac5232a72aab6d",
"assets/assets/fonts/cairo/static/Cairo-Light.TTF": "ce6526395448171bce996359f9b41af7",
"assets/assets/fonts/cairo/static/Cairo-Medium.TTF": "dcb85dee1c4674ba69ab76c7275b515e",
"assets/assets/fonts/cairo/static/Cairo-Regular.TTF": "374ef4fe60ef13426296c292bba5e237",
"assets/assets/fonts/cairo/static/Cairo-SemiBold.TTF": "b9eb3a03009d618aa53a0ca8eaa6ab4b",
"assets/assets/gif/b.gif": "ae257cc627809a8e64218fe3d9c1df69",
"assets/assets/gif/g.gif": "25d9bec6bdcfbc7d34280a816ec5e9e0",
"assets/assets/gif/v.gif": "65211ecc5e405dc6ae5057b42837df9e",
"assets/assets/gif/w.gif": "23477eeb0e11eb1a77ab2dd4a898d6a7",
"assets/assets/icons/about.svg": "27868debbfb787076443cedf425f50c6",
"assets/assets/icons/building1.svg": "90266c7cb68cf986332a21a468891039",
"assets/assets/icons/ecobuild.png": "a51efedcd8fbc4820480a67785085dd3",
"assets/assets/icons/electric-station-svgrepo-com.svg": "3df4fa9e4380d29bd473909c4e83f3d2",
"assets/assets/icons/electricity1.svg": "b1af395fb79c1da0831549c020e1b6fb",
"assets/assets/icons/fire.svg": "d39ddef41dffbe9b1b3ca777ab84d745",
"assets/assets/icons/gas.svg": "82de89673caee7c058e01715ff12a7aa",
"assets/assets/icons/hardware-chip.svg": "bb46834bccfa1b8659ae661a0ee304fc",
"assets/assets/icons/hexabitz.png": "974a4dc79888c2fd3b19365a23a1eb26",
"assets/assets/icons/loading.png": "65875c6d5eaa7a686d9009c233c4183d",
"assets/assets/icons/logout.svg": "a034ca7bc91b960027d0ce1e4776ddea",
"assets/assets/icons/menu_analysis.svg": "65da7796b65b089b8439528caece8c4d",
"assets/assets/icons/menu_consumption.svg": "6d42541a47912112db7618d734d293dd",
"assets/assets/icons/menu_dashbord.svg": "b2cdf62e9ce9ca35f3fc72f1c1fcc7d4",
"assets/assets/icons/menu_meter.svg": "f32e3eb511e6266073c50b73d5f3642e",
"assets/assets/icons/menu_parameter.svg": "20aa2ca55faee6679e31b912a0191351",
"assets/assets/icons/menu_profile.svg": "fe56f998a7c1b307809ea3653a1b62f9",
"assets/assets/icons/menu_reporting.svg": "099297099b3adac6406600463409788a",
"assets/assets/icons/menu_setting.svg": "d0e24d5d0956729e0e2ab09cb4327e32",
"assets/assets/icons/menu_theme.svg": "e3fd4053e22bcbc756b7111e973a9599",
"assets/assets/icons/menu_zoning.svg": "46ae94a6efcf095457a775fd8991e751",
"assets/assets/icons/notification.svg": "1fe4ded2a13ecf32b4c9b323a70b3c7e",
"assets/assets/icons/water-tap-svgrepo-com(2).svg": "bb0293245f0405c7a61cc86a25bb2f1f",
"assets/assets/icons/water-tap2.svg": "cd197fd7780aa5535384a38bb90d37c5",
"assets/assets/images/admin_theme01.png": "7bad8169e99050ae474c6f2efd733081",
"assets/assets/images/admin_theme02.png": "97f9314fcf7ab01a956973580cdb2182",
"assets/assets/images/admin_theme03.png": "78897bddd040e9d4a630584f53a741db",
"assets/assets/images/dart.png": "a373803553497b247c7fb1fc7c0b0507",
"assets/assets/images/ECOBUILD%2520LOGO%2520JBG.jpg": "af295d037d3668530f2b45d9ed8eea4a",
"assets/assets/images/ECOBUILD_Demo_LOGO_WHITE_PNG.png": "4432880607f5a07303ac64e38f1bd34b",
"assets/assets/images/eco_build_logo.png": "2a169726609a1153da9d7164f03f6d32",
"assets/assets/images/eco_build_logo2.png": "c458ed1b5773fd6622597f655d2a7135",
"assets/assets/images/favicon.ico": "8f5d8dd1aab344800a3ed42714e5b108",
"assets/assets/images/Form_theme02.png": "e14bf78e374cb1b2f8e8f232ead257a4",
"assets/assets/images/icon.png": "c37bc577c76d95dcdfd400b8a28c4fb3",
"assets/assets/images/loading.png": "346cbaaf0889259a0356ea1116a92156",
"assets/assets/images/logo.ico": "d695847a6c18b04f425ac6e8a8f0be13",
"assets/assets/images/logo.png": "a51efedcd8fbc4820480a67785085dd3",
"assets/assets/images/pdf_viewer/continuous_page.png": "e72081509f8cb52b87ace61deab408c1",
"assets/assets/images/pdf_viewer/horizontal_scrolling.png": "1c00f441b5eab9a0d452e0bb09641adc",
"assets/assets/images/pdf_viewer/page_by_page.png": "9a28a4595d6d75717502b15d01b0620d",
"assets/assets/images/pdf_viewer/vertical_scrolling.png": "1e59abf16163b997c4744bb53a9926c0",
"assets/assets/images/signature.png": "974a4dc79888c2fd3b19365a23a1eb26",
"assets/assets/images/slide1.jpg": "d95491bf67337d3710c8201a5480e7ee",
"assets/assets/images/slide2.jpg": "fde02cc7a42ba93acddc3d99384894ee",
"assets/assets/images/slide3.jpg": "dd1779dfb79088ed7cc0f52ac0483d92",
"assets/assets/images/svg/eco_build_Logo.svg": "0d12d13e1152fa5460de7ffa912a0bda",
"assets/assets/images/user_avatar.png": "7667cdbf9f576278551cac63268d3760",
"assets/assets/images/user_theme01.png": "3d36ccddb6dc3c830b973493119c9f85",
"assets/assets/images/user_theme02.png": "fac0bcf534f358de89507a8a734d3a85",
"assets/FontManifest.json": "1717a64aa269aa40d5ed6abea8ba6cca",
"assets/fonts/MaterialIcons-Regular.otf": "95db9098c58fd6db106f1116bae85a0b",
"assets/NOTICES": "b26bd7accef306464b2d860ee927a81f",
"assets/packages/awesome_dialog/assets/flare/error.flr": "e3b124665e57682dab45f4ee8a16b3c9",
"assets/packages/awesome_dialog/assets/flare/info.flr": "bc654ba9a96055d7309f0922746fe7a7",
"assets/packages/awesome_dialog/assets/flare/info2.flr": "21af33cb65751b76639d98e106835cfb",
"assets/packages/awesome_dialog/assets/flare/info_without_loop.flr": "cf106e19d7dee9846bbc1ac29296a43f",
"assets/packages/awesome_dialog/assets/flare/question.flr": "1c31ec57688a19de5899338f898290f0",
"assets/packages/awesome_dialog/assets/flare/succes.flr": "ebae20460b624d738bb48269fb492edf",
"assets/packages/awesome_dialog/assets/flare/succes_without_loop.flr": "3d8b3b3552370677bf3fb55d0d56a152",
"assets/packages/awesome_dialog/assets/flare/warning.flr": "68898234dacef62093ae95ff4772509b",
"assets/packages/awesome_dialog/assets/flare/warning_without_loop.flr": "c84f528c7e7afe91a929898988012291",
"assets/packages/awesome_dialog/assets/rive/error.riv": "e74e21f8b53de4b541dd037c667027c1",
"assets/packages/awesome_dialog/assets/rive/info.riv": "2a425920b11404228f613bc51b30b2fb",
"assets/packages/awesome_dialog/assets/rive/info_reverse.riv": "c6e814d66c0e469f1574a2f171a13a76",
"assets/packages/awesome_dialog/assets/rive/question.riv": "00f02da4d08c2960079d4cd8211c930c",
"assets/packages/awesome_dialog/assets/rive/success.riv": "73618ab4166b406e130c2042dc595f42",
"assets/packages/awesome_dialog/assets/rive/warning.riv": "0becf971559a68f9a74c8f0c6e0f8335",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "6d342eb68f170c97609e9da345464e5e",
"assets/packages/font_awesome_flutter/lib/fonts/fa-brands-400.ttf": "d1722d5cf2c7855862f68edb85e31f88",
"assets/packages/font_awesome_flutter/lib/fonts/fa-regular-400.ttf": "613e4cc1af0eb5148b8ce409ad35446d",
"assets/packages/font_awesome_flutter/lib/fonts/fa-solid-900.ttf": "dd3c4233029270506ecc994d67785a37",
"assets/packages/line_awesome_flutter/lib/fonts/LineAwesome.ttf": "bcc78af7963d22efd760444145073cd3",
"assets/shaders/ink_sparkle.frag": "2d38b7f12699b43062591b9059a0bba3",
"canvaskit/canvaskit.js": "2bc454a691c631b07a9307ac4ca47797",
"canvaskit/canvaskit.wasm": "bf50631470eb967688cca13ee181af62",
"canvaskit/profiling/canvaskit.js": "38164e5a72bdad0faa4ce740c9b8e564",
"canvaskit/profiling/canvaskit.wasm": "95a45378b69e77af5ed2bc72b2209b94",
"favicon.png": "2103a21e0d9dde541287f828239f131a",
"flutter.js": "f85e6fb278b0fd20c349186fb46ae36d",
"icons/Icon-192.png": "b97bf89c0396e392e74bcb468103a247",
"icons/Icon-512.png": "516c654804a846bb6c7c3f4e7ac56d05",
"icons/Icon-maskable-192.png": "b97bf89c0396e392e74bcb468103a247",
"icons/Icon-maskable-512.png": "516c654804a846bb6c7c3f4e7ac56d05",
"index.html": "537ae5ea45e75e02416cc0e4c1f15990",
"/": "537ae5ea45e75e02416cc0e4c1f15990",
"main.dart.js": "f6aacb3850847d5a13dddef98d6c0ba8",
"manifest.json": "c5a44f4f693a814a369d49fcfabad785",
"version.json": "9e392b35bef1c99d28efc39971763a80"
};

// The application shell files that are downloaded before a service worker can
// start.
const CORE = [
  "main.dart.js",
"index.html",
"assets/AssetManifest.json",
"assets/FontManifest.json"];
// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});

// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});

// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});

self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});

// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}

// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
