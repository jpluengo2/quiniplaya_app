{{flutter_js}}
{{flutter_build_config}}

// Cache-busting para evitar que la CDN de Hostinger (hcdn, max-age=604800) sirva versiones antiguas de main.dart.js
if (window._flutter && _flutter.buildConfig && Array.isArray(_flutter.buildConfig.builds)) {
  _flutter.buildConfig.builds.forEach(function (build) {
    if (build && build.mainJsPath && build.mainJsPath.indexOf('?') === -1) {
      build.mainJsPath = build.mainJsPath + '?v=1.1.0-r3';
    }
  });
}

_flutter.loader.load();
