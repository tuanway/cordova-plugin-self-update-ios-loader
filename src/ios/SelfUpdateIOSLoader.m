#import <Cordova/CDV.h>
#import <WebKit/WebKit.h>

@interface SelfUpdateIOSLoader : CDVPlugin
- (void)loadBundle:(CDVInvokedUrlCommand *)command;
- (void)getCurrentUrl:(CDVInvokedUrlCommand *)command;
@end

@implementation SelfUpdateIOSLoader

- (WKWebView *)resolveWebView {
    id engineWebView = nil;
    if (self.webViewEngine && [self.webViewEngine respondsToSelector:@selector(engineWebView)]) {
        engineWebView = [self.webViewEngine engineWebView];
    }
    if ([engineWebView isKindOfClass:[WKWebView class]]) {
        return (WKWebView *)engineWebView;
    }
    if ([self.webView isKindOfClass:[WKWebView class]]) {
        return (WKWebView *)self.webView;
    }
    return nil;
}

- (void)loadBundle:(CDVInvokedUrlCommand *)command {
    NSString *entryText = @"";
    NSString *readAccessText = @"";

    if (command.arguments.count > 0 && [command.arguments[0] isKindOfClass:[NSString class]]) {
        entryText = (NSString *)command.arguments[0];
    }
    if (command.arguments.count > 1 && [command.arguments[1] isKindOfClass:[NSString class]]) {
        readAccessText = (NSString *)command.arguments[1];
    }

    NSURL *entryURL = [NSURL URLWithString:entryText ?: @""];
    NSURL *readAccessURL = [NSURL URLWithString:readAccessText ?: @""];

    if (!entryURL || !entryURL.isFileURL) {
        CDVPluginResult *result = [CDVPluginResult resultWithStatus:CDVCommandStatus_ERROR messageAsString:@"ENTRY_URL_INVALID"];
        [self.commandDelegate sendPluginResult:result callbackId:command.callbackId];
        return;
    }

    if (!readAccessURL || !readAccessURL.isFileURL) {
        readAccessURL = [entryURL URLByDeletingLastPathComponent];
    }

    WKWebView *webView = [self resolveWebView];
    if (!webView) {
        CDVPluginResult *result = [CDVPluginResult resultWithStatus:CDVCommandStatus_ERROR messageAsString:@"WKWEBVIEW_UNAVAILABLE"];
        [self.commandDelegate sendPluginResult:result callbackId:command.callbackId];
        return;
    }

    dispatch_async(dispatch_get_main_queue(), ^{
        [webView loadFileURL:entryURL allowingReadAccessToURL:readAccessURL];
        NSDictionary *payload = @{
            @"ok": @YES,
            @"entryUrl": entryURL.absoluteString ?: @"",
            @"readAccessUrl": readAccessURL.absoluteString ?: @""
        };
        CDVPluginResult *result = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsDictionary:payload];
        [self.commandDelegate sendPluginResult:result callbackId:command.callbackId];
    });
}

- (void)getCurrentUrl:(CDVInvokedUrlCommand *)command {
    WKWebView *webView = [self resolveWebView];
    if (!webView) {
        CDVPluginResult *result = [CDVPluginResult resultWithStatus:CDVCommandStatus_ERROR messageAsString:@"WKWEBVIEW_UNAVAILABLE"];
        [self.commandDelegate sendPluginResult:result callbackId:command.callbackId];
        return;
    }

    NSString *urlText = webView.URL.absoluteString ?: @"";
    CDVPluginResult *result = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsString:urlText];
    [self.commandDelegate sendPluginResult:result callbackId:command.callbackId];
}

@end
