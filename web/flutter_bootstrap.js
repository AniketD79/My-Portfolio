{{flutter_js}}
{{flutter_build_config}}

// Cache-busting for fonts/images: scripts/deploy.sh replaces the placeholder
// below with "v/<build>/" and moves build/web/assets there, so every deploy
// serves assets from new URLs (a stale cached icon font can't hide new icons).
// Left as the placeholder (e.g. `flutter run`), assets load from /assets.
const assetBase = "__ASSET_BASE__";

_flutter.loader.load({
  config: assetBase.startsWith("__") ? {} : { assetBase: assetBase },
});
