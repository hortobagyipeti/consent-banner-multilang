/*! Consent Management Platform - DE/EN/HU build | MIT License - based on DataCrew CMP (https://github.com/DataCrew-Agency/datacrew-cmp), (c) DataCrew Agency */
/**
 * Consent Management Platform - DE/EN/HU build
 *
 * Lightweight Consent Management Platform with Google Consent Mode v2 support.
 * German (formal "Sie"), English and Hungarian, picked from the page language.
 * Visible vendor branding removed from the banner UI.
 *
 * MIT License. Based on the original free build by DataCrew Agency
 * (https://datacrew.agency / https://github.com/DataCrew-Agency/datacrew-cmp).
 * The MIT copyright / permission notice above is retained per the license.
 */

(function() {
    "use strict";

    // Prevent double initialization
    if (window.__dcCmpLoaded) return;
    window.__dcCmpLoaded = true;

    // Check for config
    if (!window.__dcCmpConfig) {
        console.warn("DataCrew CMP: Config not found");
        return;
    }

    // ===========================================
    // CONFIGURATION
    // ===========================================

    var config = window.__dcCmpConfig;
    var cookieName = "cmp-consent";

    // ===========================================
    // TRANSLATIONS (German, English, Hungarian)
    // ===========================================

    var translations = {
        de: {
            t: "Diese Website verwendet Cookies.",
            d: 'Wir verwenden Cookies, um Ihr Surf-Erlebnis zu verbessern, personalisierte Anzeigen oder Inhalte anzuzeigen und den Datenverkehr zu analysieren. Mit einem Klick auf „Alle akzeptieren“ stimmen Sie auch der Verwendung von Cookies zu, die Ihnen das bestmögliche Surf-Erlebnis bieten. Weitere Informationen finden Sie in unserer <a href="{PP_URL}" target="_blank">Datenschutzerklärung</a> und in den <a href="https://business.safety.google/privacy/" target="_blank">Datenschutzbestimmungen von Google</a>.',
            d2: 'Wir verwenden Cookies, um Ihr Surf-Erlebnis zu verbessern, personalisierte Anzeigen oder Inhalte anzuzeigen und den Datenverkehr zu analysieren. Mit einem Klick auf „Alle akzeptieren“ stimmen Sie auch der Verwendung von Cookies zu, die Ihnen das bestmögliche Surf-Erlebnis bieten. Weitere Informationen finden Sie in den <a href="https://business.safety.google/privacy/" target="_blank">Datenschutzbestimmungen von Google</a>.',
            aa: "Alle akzeptieren",
            c: "Anpassen",
            os: "Auswahl speichern",
            ra: "Alle ablehnen",
            n: "Notwendig",
            nd: "Notwendige Cookies helfen dabei, eine Website nutzbar zu machen, indem sie Grundfunktionen wie Seitennavigation und den Zugriff auf sichere Bereiche der Website ermöglichen. Die Website kann ohne diese Cookies nicht richtig funktionieren.",
            a: "Statistik",
            ad: "Statistik-Cookies helfen Website-Betreibern zu verstehen, wie Besucher mit Websites interagieren, indem Informationen anonym gesammelt und gemeldet werden.",
            m: "Marketing",
            md: "Marketing-Cookies werden verwendet, um Besucher über Websites hinweg zu verfolgen. Ziel ist es, Anzeigen zu schalten, die für den einzelnen Nutzer relevant und ansprechend sind, und die Wirksamkeit von Werbekampagnen zu analysieren."
        },
        en: {
            t: "This website uses cookies.",
            d: 'We use cookies to enhance your browsing experience, show personalised ads or content, and analyse our traffic. By clicking "Accept all", you also consent to the use of cookies that give you the best possible browsing experience. You can find more information in our <a href="{PP_URL}" target="_blank">privacy policy</a> and in the <a href="https://business.safety.google/privacy/" target="_blank">Google Privacy Policy</a>.',
            d2: 'We use cookies to enhance your browsing experience, show personalised ads or content, and analyse our traffic. By clicking "Accept all", you also consent to the use of cookies that give you the best possible browsing experience. You can find more information in the <a href="https://business.safety.google/privacy/" target="_blank">Google Privacy Policy</a>.',
            aa: "Accept all",
            c: "Customise",
            os: "Save selection",
            ra: "Reject all",
            n: "Necessary",
            nd: "Necessary cookies help make a website usable by enabling basic functions such as page navigation and access to secure areas of the website. The website cannot function properly without these cookies.",
            a: "Statistics",
            ad: "Statistics cookies help website owners understand how visitors interact with websites by collecting and reporting information anonymously.",
            m: "Marketing",
            md: "Marketing cookies are used to track visitors across websites. The aim is to display ads that are relevant and engaging for the individual user, and to analyse the effectiveness of advertising campaigns."
        },
        hu: {
            t: "Ez a weboldal sütiket használ.",
            d: 'A böngészési élmény fokozása, a személyre szabott hirdetések vagy tartalmak megjelenítése, valamint a forgalom elemzése érdekében sütiket (cookie) használunk. A "Minden elfogadása" gombra kattintva hozzájárulhat a legjobb böngészési élményt biztosító sütik használatához is. További információt az <a href="{PP_URL}" target="_blank">adatvédelmi nyilatkozatunkban</a> és a <a href="https://business.safety.google/privacy/" target="_blank">Google adatvédelmi szabályzatában</a> talál.',
            d2: 'A böngészési élmény fokozása, a személyre szabott hirdetések vagy tartalmak megjelenítése, valamint a forgalom elemzése érdekében sütiket (cookie) használunk. A "Minden elfogadása" gombra kattintva hozzájárulhat a legjobb böngészési élményt biztosító sütik használatához is. További információt a <a href="https://business.safety.google/privacy/" target="_blank">Google adatvédelmi szabályzatában</a> talál.',
            aa: "Minden elfogadása",
            c: "Testreszabás",
            os: "Csak kiválasztottak",
            ra: "Minden elutasítása",
            n: "Kötelező",
            nd: "A kötelező sütik segítenek használhatóvá tenni a weboldalunkat azáltal, hogy engedélyeznek olyan alapvető funkciókat, mint az oldalon való navigáció és a weboldal biztonságos területeihez való hozzáférés. A weboldal ezen sütik nélkül nem tud megfelelően működni.",
            a: "Statisztikai",
            ad: "Az adatok névtelen formában való gyűjtésén és jelentésén keresztül a statisztikai sütik segítenek a weboldal tulajdonosának abban, hogy megértse, hogyan lépnek interakcióba a látogatók a weboldallal.",
            m: "Marketing",
            md: "A hirdetési sütik segítségével a látogatóknak a korábban meglátogatott oldalak alapján személyre szabott hirdetések jeleníthetők meg, és elemezhető a hirdetési kampányok hatékonysága."
        }
    };

    // ===========================================
    // STATE
    // ===========================================

    var state = {
        v: "i",              // View: "i" = initial, "c" = customize
        l: "de",             // Current language, detected on each render
        fl: null,            // Language forced through setLanguage()
        ac: 0,               // Analytics consent (0 = off, 1 = on)
        mc: 0,               // Marketing consent (0 = off, 1 = on)
        rv: 0,               // Revisit mode (0 = first visit, 1 = revisit)
        be: null,            // Banner element reference
        oe: null,            // Overlay element reference
        wr: null             // Wrapper element reference
    };

    // ===========================================
    // UTILITY FUNCTIONS
    // ===========================================

    function supported(value) {
        var code = String(value || "").slice(0, 2).toLowerCase();
        return translations.hasOwnProperty(code) ? code : null;
    }

    // Order: setLanguage() > config.lang > <html lang> > URL prefix >
    // browser language (only if the page declares none) > config.dl > "de"
    function getLanguage() {
        var htmlLang = document.documentElement.getAttribute("lang");
        var path = window.location.pathname.match(/^\/(de|en|hu)(\/|$)/i);
        return supported(state.fl) || supported(config.lang) || supported(htmlLang) ||
            supported(path && path[1]) || (!htmlLang && supported(navigator.language)) ||
            supported(config.dl) || "de";
    }

    function t(key) {
        var custom = config.tx && config.tx[state.l] && config.tx[state.l][key];
        return custom || translations[state.l][key] || key;
    }

    function getPrivacyPolicyUrl() {
        var url = { de: config.ppDe, en: config.ppEn, hu: config.ppHu }[state.l];
        if (!url || url.trim() === "") {
            url = config.ppDf || "/privacy-policy/";
        }
        return url;
    }

    function getCookie(name) {
        var value = "; " + document.cookie;
        var parts = value.split("; " + name + "=");
        if (parts.length === 2) {
            return parts.pop().split(";").shift();
        }
        return null;
    }

    function setCookie(name, value, days) {
        var expires = new Date();
        expires.setTime(expires.getTime() + days * 24 * 60 * 60 * 1000);
        var domain = config.cd ? "; domain=" + config.cd : "";
        document.cookie = name + "=" + value +
            "; expires=" + expires.toUTCString() +
            "; path=/" + domain +
            "; secure; samesite=lax";
    }

    function deleteCookie(name) {
        var domain = config.cd ? "; domain=" + config.cd : "";
        document.cookie = name + "=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/" + domain;
    }

    function hasConsent() {
        return getCookie(cookieName) !== null;
    }

    function getConsentPreferences() {
        var cookie = getCookie(cookieName);
        if (!cookie) return null;

        try {
            var arr = JSON.parse(decodeURIComponent(cookie));
            if (Array.isArray(arr)) {
                return {
                    ad_storage: arr.indexOf("marketing") > -1 ? "granted" : "denied",
                    ad_user_data: arr.indexOf("marketing") > -1 ? "granted" : "denied",
                    ad_personalization: arr.indexOf("marketing") > -1 ? "granted" : "denied",
                    analytics_storage: arr.indexOf("statistics") > -1 ? "granted" : "denied"
                };
            }
            return arr;
        } catch (e) {
            return null;
        }
    }

    function isMobile() {
        // matchMedia uses the device-width based media query viewport, which stays
        // reliable even when overflowing content expands the layout viewport
        if (window.matchMedia && window.matchMedia("(max-width: 600px)").matches) return true;
        return window.innerWidth <= 600;
    }

    // ===========================================
    // VISUAL VIEWPORT FIT
    // ===========================================
    // If site content overflows the viewport horizontally, mobile browsers expand
    // the layout viewport to the content width. Fixed-position percentages then
    // resolve against that wider box, pushing the banner (partly) off-screen.
    // When this (or pinch-zoom) is detected, position the banner explicitly
    // inside the visual viewport instead.

    var vvListener = null;
    var vvTimer = null;
    var vvRaf = false;
    var vvFitted = false;

    function needsVvFit() {
        var vv = window.visualViewport;
        if (!vv) return false;
        var de = document.documentElement;
        // Expanded ICB or pinch zoom
        if (de.clientWidth - vv.width > 2) return true;
        // Panned visual viewport
        if (vv.offsetLeft > 1 || vv.offsetTop > 1) return true;
        // Content overflows the visual viewport on a touch/mobile device: Android
        // expands the fixed-position viewport to the content width without
        // reflecting it in clientWidth, so detect it from the content size itself
        var cw = Math.max(de.scrollWidth, document.body ? document.body.scrollWidth : 0);
        if (cw - vv.width > 24 && (isMobile() || navigator.maxTouchPoints > 0)) return true;
        return false;
    }

    function fitBanner() {
        var b = state.be;
        if (!b) return;
        var vv = window.visualViewport;
        if (!vv || !needsVvFit()) {
            if (vvFitted) {
                ["width", "max-width", "left", "right", "top", "bottom", "transform", "max-height", "border-radius"].forEach(function(p) {
                    b.style.removeProperty(p);
                });
                vvFitted = false;
            }
            return;
        }
        vvFitted = true;
        var maxW = state.v === "c" ? 640 : 560;
        if (isMobile()) maxW = 360;
        var bw = Math.min(maxW, vv.width - 32);
        var s = b.style;
        s.setProperty("width", bw + "px", "important");
        s.setProperty("max-width", bw + "px", "important");
        s.setProperty("left", (vv.offsetLeft + (vv.width - bw) / 2) + "px", "important");
        s.setProperty("right", "auto", "important");
        s.setProperty("top", (vv.offsetTop + vv.height / 2) + "px", "important");
        s.setProperty("bottom", "auto", "important");
        s.setProperty("transform", "translateY(-50%)", "important");
        s.setProperty("max-height", Math.round(vv.height * 0.9) + "px", "important");
        s.setProperty("border-radius", "16px", "important");
    }

    function watchViewport() {
        if (vvListener) return;
        vvListener = function() {
            if (vvRaf) return;
            vvRaf = true;
            requestAnimationFrame(function() {
                vvRaf = false;
                fitBanner();
            });
        };
        if (window.visualViewport) {
            window.visualViewport.addEventListener("resize", vvListener);
            window.visualViewport.addEventListener("scroll", vvListener);
        }
        window.addEventListener("resize", vvListener);
        // The fixed-viewport expansion happens without firing any event (e.g. when
        // overflowing content renders after the banner), so poll while visible
        vvTimer = setInterval(vvListener, 500);
    }

    function unwatchViewport() {
        if (!vvListener) return;
        if (window.visualViewport) {
            window.visualViewport.removeEventListener("resize", vvListener);
            window.visualViewport.removeEventListener("scroll", vvListener);
        }
        window.removeEventListener("resize", vvListener);
        if (vvTimer) {
            clearInterval(vvTimer);
            vvTimer = null;
        }
        vvListener = null;
        vvFitted = false;
    }

    // ===========================================
    // CROSS-DOMAIN CONSENT FUNCTIONS
    // ===========================================

    function getUrlParam(name) {
        var params = new URLSearchParams(window.location.search);
        return params.get(name);
    }

    function checkCrossDomainConsent() {
        if (!config.xd || !config.xdh) return null;

        var dcStatistics = getUrlParam('dc_statistics');
        var dcMarketing = getUrlParam('dc_marketing');

        if (dcStatistics === null && dcMarketing === null) return null;

        return {
            statistics: dcStatistics === 'true',
            marketing: dcMarketing === 'true'
        };
    }

    function applyCrossDomainConsent(cdConsent) {
        // Save to cookie
        var categories = [];
        if (cdConsent.statistics) categories.push("statistics");
        if (cdConsent.marketing) categories.push("marketing");
        setCookie(cookieName, encodeURIComponent(JSON.stringify(categories)), config.ce);

        // Update consent state via dataLayer
        var consentState = {
            ad_storage: cdConsent.marketing ? "granted" : "denied",
            ad_user_data: cdConsent.marketing ? "granted" : "denied",
            ad_personalization: cdConsent.marketing ? "granted" : "denied",
            analytics_storage: cdConsent.statistics ? "granted" : "denied"
        };

        // Default behavior - use gtag consent commands (no integrations in free version)
        window.dataLayer = window.dataLayer || [];
        function gtag() { window.dataLayer.push(arguments); }
        gtag("consent", "update", consentState);

        // ads_data_redaction: only if not "notset"
        if (config.adr !== 'notset') {
            gtag("set", "ads_data_redaction", cdConsent.marketing ? false : config.adr === 'true');
        }
        // url_passthrough: only if not "notset"
        if (config.up !== 'notset') {
            gtag("set", "url_passthrough", cdConsent.marketing ? false : config.up === 'true');
        }

        // Fire consent event (isFirst=true to trigger first_cookie_consent_update)
        pushConsentEvent(consentState, true);
    }

    function decorateLinksWithConsent() {
        if (!config.xd || !config.xdh) return;

        var targetHosts = config.xdh.split(',').map(function(h) {
            return h.trim().toLowerCase();
        }).filter(function(h) { return h.length > 0; });

        if (targetHosts.length === 0) return;

        var currentHost = window.location.hostname.toLowerCase();
        var cookie = getCookie(cookieName);

        var hasStatistics = false;
        var hasMarketing = false;

        if (cookie) {
            try {
                var arr = JSON.parse(decodeURIComponent(cookie));
                if (Array.isArray(arr)) {
                    hasStatistics = arr.indexOf("statistics") > -1;
                    hasMarketing = arr.indexOf("marketing") > -1;
                }
            } catch (e) {}
        }

        var links = document.querySelectorAll('a[href]');
        links.forEach(function(link) {
            try {
                var url = new URL(link.href, window.location.origin);
                var linkHost = url.hostname.toLowerCase();

                // Skip current domain links
                if (linkHost === currentHost) return;

                // Check if link points to a target host
                var isTargetHost = targetHosts.some(function(targetHost) {
                    return linkHost === targetHost || linkHost.endsWith('.' + targetHost);
                });

                if (!isTargetHost) return;

                // Add/update consent parameters
                url.searchParams.set('dc_statistics', hasStatistics ? 'true' : 'false');
                url.searchParams.set('dc_marketing', hasMarketing ? 'true' : 'false');
                link.href = url.toString();
            } catch (e) {}
        });
    }

    // ===========================================
    // CONSENT EVENT HANDLING
    // ===========================================

    // Meta Pixel, Microsoft UET and Clarity (each enabled in the GTM tag)
    function applyVendors(consent) {
        var ad = consent.ad_storage;

        if (config.vm) {
            if (!window.fbq) {
                var n = window.fbq = function() {
                    if (n.callMethod) n.callMethod.apply(n, arguments);
                    else n.queue.push(arguments);
                };
                window._fbq = window._fbq || n;
                n.push = n;
                n.loaded = true;
                n.version = "2.0";
                n.queue = [];
            }
            window.fbq("consent", ad === "granted" ? "grant" : "revoke");
            // The standard Pixel base code skips loading when fbq already exists
            if (ad === "granted" && !window.fbq.callMethod && !document.querySelector('script[src*="fbevents.js"]')) {
                var script = document.createElement("script");
                script.async = true;
                script.src = "https://connect.facebook.net/en_US/fbevents.js";
                document.head.appendChild(script);
            }
        }

        if (config.vu) {
            window.uetq = window.uetq || [];
            window.uetq.push("consent", "update", { ad_storage: ad });
        }

        if (config.vc) {
            window.clarity = window.clarity || function() {
                (window.clarity.q = window.clarity.q || []).push(arguments);
            };
            window.clarity("consentv2", { ad_Storage: ad, analytics_Storage: consent.analytics_storage });
        }
    }

    function pushConsentEvent(consentState, isFirst) {
        applyVendors(consentState);
        window.dataLayer = window.dataLayer || [];

        if (config.fcu && isFirst) {
            window.dataLayer.push({
                event: "first_cookie_consent_update",
                consent_analytics: consentState.analytics_storage,
                consent_marketing: consentState.ad_storage
            });
        }

        if (config.ccu) {
            window.dataLayer.push({
                event: "cookie_consent_update",
                consent_analytics: consentState.analytics_storage,
                consent_marketing: consentState.ad_storage
            });
        }
    }

    function saveConsent(preferences) {
        var categories = [];
        if (preferences.a) categories.push("statistics");
        if (preferences.m) categories.push("marketing");

        setCookie(cookieName, encodeURIComponent(JSON.stringify(categories)), config.ce);

        var consentState = {
            ad_storage: preferences.m ? "granted" : "denied",
            ad_user_data: preferences.m ? "granted" : "denied",
            ad_personalization: preferences.m ? "granted" : "denied",
            analytics_storage: preferences.a ? "granted" : "denied"
        };

        // Default behavior - use gtag consent commands (no integrations in free version)
        window.dataLayer = window.dataLayer || [];
        function gtag() { window.dataLayer.push(arguments); }

        gtag("consent", "update", consentState);

        // ads_data_redaction: only if not "notset"
        if (config.adr !== 'notset') {
            gtag("set", "ads_data_redaction", preferences.m ? false : config.adr === 'true');
        }
        // url_passthrough: only if not "notset"
        if (config.up !== 'notset') {
            gtag("set", "url_passthrough", preferences.m ? false : config.up === 'true');
        }

        pushConsentEvent(consentState, true);

        // Update cross-domain links with new consent values
        decorateLinksWithConsent();
    }

    // ===========================================
    // UI FUNCTIONS
    // ===========================================

    function injectStyles() {
        var existing = document.getElementById("dcs");
        if (existing) existing.remove();

        var style = document.createElement("style");
        style.id = "dcs";

        style.textContent =
            // Fixed wrapper - covers entire viewport
            ".dcw{position:fixed;top:0;left:0;width:100%;height:100%;z-index:99998;pointer-events:none}" +
            ".dcw>*{pointer-events:auto}" +

            // Overlay - positioned within wrapper
            ".dco{position:absolute;top:0;left:0;right:0;bottom:0;background:rgba(0,0,0,0.5)}" +
            ".dco.dch{display:none}" +

            // Banner - fixed position
            ".dcb{position:fixed;font-family:system-ui,sans-serif;background:#fff;box-shadow:0 4px 20px rgba(0,0,0,0.15);display:flex;flex-direction:column;box-sizing:border-box;z-index:99999}" +

            // Center position (desktop)
            ".dcb.dcp-center{top:50%;left:50%;transform:translate(-50%,-50%);max-width:560px;width:90%;max-height:85vh;border-radius:16px}" +

            // Bottom position (desktop)
            ".dcb.dcp-bottom{bottom:0;left:0;right:0;width:100%;max-height:85vh;border-radius:16px 16px 0 0}" +

            // Bottom left position (desktop)
            ".dcb.dcp-bottomleft{bottom:20px;left:20px;max-width:400px;width:calc(100% - 40px);max-height:85vh;border-radius:12px}" +

            // Customize view wider
            ".dcb.dccv{max-width:640px}" +

            // Title - fixed at top
            ".dct{background:" + config.cs + ";color:#fff;text-align:center;font-size:18px;padding:12px;margin:0;font-weight:700;flex-shrink:0;border-radius:16px 16px 0 0}" +
            ".dcp-bottom .dct,.dcp-bottomleft .dct{border-radius:16px 16px 0 0}" +

            // Scrollable content wrapper
            ".dcsc{flex:1;overflow-y:auto;-webkit-overflow-scrolling:touch;overscroll-behavior:contain}" +

            // Description
            ".dctx{font-size:13px;padding:16px;color:#333;margin:0;line-height:1.5}" +
            ".dctx a{color:" + config.pc + ";text-decoration:underline}" +

            // Buttons - fixed at bottom
            ".dcbt{display:flex;justify-content:center;gap:8px;padding:12px 16px;flex-wrap:wrap;flex-shrink:0;background:#fff}" +
            ".dcbt button{-webkit-appearance:none!important;appearance:none!important;border:none!important;margin:0!important;padding:10px 18px!important;font-size:13px!important;font-family:system-ui,sans-serif!important;line-height:1.4!important;letter-spacing:normal!important;text-transform:none!important;text-decoration:none!important;text-align:center!important;white-space:normal!important;box-shadow:none!important;min-width:0!important;min-height:0!important;width:auto!important;height:auto!important;box-sizing:border-box!important;cursor:pointer!important;border-radius:6px!important;font-weight:600!important}" +
            ".dcbt button.dcpb{background:" + config.cs + "!important;color:#fff!important}" +
            ".dcbt button.dcsb{background:#f3f4f6!important;color:#374151!important;border:1px solid #d1d5db!important}" +

            // Categories
            ".dccts{padding:0 16px 12px}" +
            ".dcct{display:flex;justify-content:space-between;align-items:flex-start;padding:12px;margin-bottom:8px;border-radius:8px;background:#f8f8f8}" +
            ".dcci{flex:1;padding-right:12px}" +
            ".dcctt{font-size:14px;font-weight:600;color:#333;margin:0 0 4px}" +
            ".dccd{font-size:12px;color:#666;margin:0;line-height:1.4}" +

            // Toggle switch
            ".dci{width:44px!important;height:24px!important;min-width:44px!important;appearance:none!important;background:#ccc!important;border-radius:24px!important;position:relative!important;cursor:pointer!important;transition:.2s;margin-top:2px}" +
            ".dci:checked{background:" + config.cs + "!important}" +
            ".dci::after{content:''!important;position:absolute!important;width:20px!important;height:20px!important;left:2px!important;top:2px!important;background:#fff!important;border-radius:50%!important;transition:.2s}" +
            ".dci:checked::after{left:22px!important}" +
            ".dci:disabled{opacity:.6!important;cursor:not-allowed!important}" +

            // Mobile - vertical layout
            "@media(max-width:600px){" +
            ".dcb{top:50%!important;left:50%!important;right:auto!important;bottom:auto!important;transform:translate(-50%,-50%)!important;width:calc(100% - 32px)!important;max-width:360px!important;max-height:90vh!important;border-radius:16px!important;box-sizing:border-box!important}" +
            ".dct{font-size:15px;padding:12px 16px}" +
            ".dctx{font-size:13px;padding:16px;line-height:1.5}" +
            ".dcbt{flex-direction:column!important;padding:12px 16px;gap:8px}" +
            ".dcb:not(.dccv) .dcbt{flex-direction:column-reverse!important}" +
            ".dcbt button{padding:12px 16px!important;font-size:14px!important;width:100%!important}" +
            ".dccts{padding:0 16px 12px}" +
            ".dcct{padding:12px;flex-direction:column;align-items:stretch}" +
            ".dcci{padding-right:0;padding-bottom:8px}" +
            ".dcctt{font-size:14px}" +
            ".dccd{font-size:12px}" +
            ".dci{align-self:flex-start}" +
            "}";

        document.head.appendChild(style);
    }

    function createCategoryToggle(id, title, description, checked, disabled) {
        var container = document.createElement("div");
        container.className = "dcct";

        var info = document.createElement("div");
        info.className = "dcci";

        var titleEl = document.createElement("div");
        titleEl.className = "dcctt";
        titleEl.textContent = title;
        info.appendChild(titleEl);

        var descEl = document.createElement("div");
        descEl.className = "dccd";
        descEl.textContent = description;
        info.appendChild(descEl);

        container.appendChild(info);

        var toggle = document.createElement("input");
        toggle.type = "checkbox";
        toggle.className = "dci";
        toggle.id = "dci-" + id;
        toggle.checked = checked;
        toggle.disabled = disabled;
        toggle.onchange = function() {
            if (id === "a") state.ac = toggle.checked ? 1 : 0;
            else if (id === "m") state.mc = toggle.checked ? 1 : 0;
        };

        container.appendChild(toggle);
        return container;
    }

    function createBanner() {
        // Remove existing wrapper if any
        if (state.wr) state.wr.remove();

        injectStyles();
        state.l = getLanguage();

        // Create fixed wrapper - this covers the entire viewport
        var wrapper = document.createElement("div");
        wrapper.className = "dcw";
        wrapper.setAttribute("lang", state.l);
        // keep TranslatePress from machine-translating the banner
        wrapper.setAttribute("data-no-translation", "");

        // Overlay inside wrapper
        var overlay = document.createElement("div");
        overlay.className = "dco" + (config.so ? "" : " dch");
        overlay.onclick = function() {
            if (state.rv) hideBanner();
        };
        wrapper.appendChild(overlay);

        // Banner - mobile always uses center position
        var mobile = isMobile();
        var posClass = mobile ? "dcp-center" : "dcp-" + config.bp;
        var banner = document.createElement("div");
        banner.className = "dcb " + posClass + (state.v === "c" ? " dccv" : "");

        // Title
        var title = document.createElement("div");
        title.className = "dct";
        title.textContent = t("t");
        banner.appendChild(title);

        // Scrollable content wrapper
        var scrollContent = document.createElement("div");
        scrollContent.className = "dcsc";

        // Description
        var desc = document.createElement("p");
        desc.className = "dctx";
        var descKey = config.opp ? "d" : "d2";
        desc.innerHTML = t(descKey).replace("{PP_URL}", getPrivacyPolicyUrl());
        scrollContent.appendChild(desc);

        var primaryClass = config.pb || "dcpb";
        var secondaryClass = config.sb || "dcsb";

        if (state.v === "i") {
            // Initial view
            banner.appendChild(scrollContent);

            var buttons = document.createElement("div");
            buttons.className = "dcbt";

            var acceptBtn = document.createElement("button");
            acceptBtn.className = primaryClass;
            acceptBtn.textContent = t("aa");
            acceptBtn.onclick = handleAcceptAll;
            buttons.appendChild(acceptBtn);

            var customizeBtn = document.createElement("button");
            customizeBtn.className = secondaryClass;
            customizeBtn.textContent = t("c");
            customizeBtn.onclick = handleCustomize;
            buttons.appendChild(customizeBtn);

            banner.appendChild(buttons);
        } else {
            // Customize view - categories in scrollable area
            var categories = document.createElement("div");
            categories.className = "dccts";

            categories.appendChild(createCategoryToggle("n", t("n"), t("nd"), 1, 1));
            categories.appendChild(createCategoryToggle("a", t("a"), t("ad"), state.ac, 0));
            categories.appendChild(createCategoryToggle("m", t("m"), t("md"), state.mc, 0));

            scrollContent.appendChild(categories);
            banner.appendChild(scrollContent);

            var buttons = document.createElement("div");
            buttons.className = "dcbt";

            var acceptBtn = document.createElement("button");
            acceptBtn.className = primaryClass;
            acceptBtn.textContent = t("aa");
            acceptBtn.onclick = handleAcceptAllCustomize;
            buttons.appendChild(acceptBtn);

            var saveBtn = document.createElement("button");
            saveBtn.className = secondaryClass;
            saveBtn.textContent = t("os");
            saveBtn.onclick = handleSaveSelected;
            buttons.appendChild(saveBtn);

            var rejectBtn = document.createElement("button");
            rejectBtn.className = secondaryClass;
            rejectBtn.textContent = t("ra");
            rejectBtn.onclick = handleRejectAll;
            buttons.appendChild(rejectBtn);

            banner.appendChild(buttons);
        }

        wrapper.appendChild(banner);
        document.body.appendChild(wrapper);

        state.wr = wrapper;
        state.oe = overlay;
        state.be = banner;

        fitBanner();
        watchViewport();
    }

    // ===========================================
    // EVENT HANDLERS
    // ===========================================

    function handleAcceptAll() {
        state.ac = 1;
        state.mc = 1;
        saveConsent({ n: 1, a: 1, m: 1 });
        hideBanner();
    }

    function handleAcceptAllCustomize() {
        state.ac = 1;
        state.mc = 1;

        var analyticsToggle = document.getElementById("dci-a");
        var marketingToggle = document.getElementById("dci-m");
        if (analyticsToggle) analyticsToggle.checked = true;
        if (marketingToggle) marketingToggle.checked = true;

        setTimeout(function() {
            saveConsent({ n: 1, a: 1, m: 1 });
            hideBanner();
        }, 300);
    }

    function handleCustomize() {
        state.v = "c";
        createBanner();
    }

    function handleSaveSelected() {
        saveConsent({ n: 1, a: state.ac, m: state.mc });
        hideBanner();
    }

    function handleRejectAll() {
        state.ac = 0;
        state.mc = 0;
        saveConsent({ n: 1, a: 0, m: 0 });
        hideBanner();
    }

    function hideBanner() {
        state.v = "i";
        unwatchViewport();
        if (state.be) {
            state.be.remove();
        }
        if (state.wr) {
            state.wr.remove();
            state.wr = null;
            state.be = null;
            state.oe = null;
        }
    }

    // ===========================================
    // PUBLIC API
    // ===========================================

    window[config.go] = {
        show: function(forceCustomize) {
            state.rv = 1;
            state.v = forceCustomize ? "c" : "i";

            var existing = getConsentPreferences();
            if (existing) {
                state.ac = existing.analytics_storage === "granted" ? 1 : 0;
                state.mc = existing.ad_storage === "granted" ? 1 : 0;
            } else {
                state.ac = 0;
                state.mc = 0;
            }

            createBanner();
        },

        hide: hideBanner,

        clearConsent: function() {
            deleteCookie(cookieName);
            applyVendors({ ad_storage: "denied", analytics_storage: "denied" });
            state.ac = 0;
            state.mc = 0;
            state.rv = 0;
            state.v = "i";
            createBanner();
        },

        getConsent: getConsentPreferences,

        hasConsent: hasConsent,

        getLanguage: getLanguage,

        setLanguage: function(lang) {
            state.fl = supported(lang);
            if (state.be) createBanner();
        },

        revisitConsent: function() {
            state.rv = 1;
            state.v = "c";

            var existing = getConsentPreferences();
            if (existing) {
                state.ac = existing.analytics_storage === "granted" ? 1 : 0;
                state.mc = existing.ad_storage === "granted" ? 1 : 0;
            } else {
                state.ac = 0;
                state.mc = 0;
            }

            createBanner();
        }
    };

    // ===========================================
    // INITIALIZATION
    // ===========================================

    (function init() {
        // Check for cross-domain consent from URL parameters
        var cdConsent = checkCrossDomainConsent();

        if (cdConsent !== null) {
            // Apply cross-domain consent - no banner shown
            applyCrossDomainConsent(cdConsent);
        } else if (!hasConsent()) {
            state.rv = 0;
            if (document.body) createBanner();
            else document.addEventListener("DOMContentLoaded", createBanner);
        } else {
            var existing = getConsentPreferences();
            if (existing) {
                pushConsentEvent(existing, false);
            }
        }

        // Decorate outbound links (only after DOM ready)
        if (config.xd && config.xdh) {
            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', decorateLinksWithConsent);
            } else {
                decorateLinksWithConsent();
            }
        }
    })();

})();
