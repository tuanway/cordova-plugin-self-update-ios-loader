# cordova-plugin-self-update-ios-loader

iOS-only Cordova plugin to switch WKWebView to an external `file://` entry using:

`loadFileURL:allowingReadAccessToURL:`

## Install

```bash
cordova plugin add /home/tuan/tmp/cordova-plugin-self-update-ios-loader
```

## JS API

```js
window.SelfUpdateIOSLoader.loadBundle(entryFileUrl, readAccessDirUrl, success, error);
window.SelfUpdateIOSLoader.getCurrentUrl(success, error);
```

- `entryFileUrl`: full `file://.../tienlen.html`
- `readAccessDirUrl`: full `file://.../<version_dir>/`

If `readAccessDirUrl` is empty, native code will use `entryFileUrl` parent directory.
