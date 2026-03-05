var exec = require('cordova/exec');

function loadBundle(entryFileUrl, readAccessDirUrl, success, error) {
  exec(success, error, 'SelfUpdateIOSLoader', 'loadBundle', [entryFileUrl || '', readAccessDirUrl || '']);
}

function getCurrentUrl(success, error) {
  exec(success, error, 'SelfUpdateIOSLoader', 'getCurrentUrl', []);
}

module.exports = {
  loadBundle: loadBundle,
  getCurrentUrl: getCurrentUrl
};
