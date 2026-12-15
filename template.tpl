___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Consent Banner (DE / EN / HU)",
  "brand": {
    "id": "consent-banner",
    "displayName": "Consent Banner"
  },
  "description": "Cookie consent banner with Google Consent Mode v2. Picks German, English or Hungarian from the page language.",
  "containerContexts": [
    "WEB"
  ],
  "categories": [
    "TAG_MANAGEMENT",
    "UTILITY"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "scriptSourceGroup",
    "displayName": "Script Source",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "scriptUrl",
        "displayName": "Banner script URL",
        "simpleValueType": true,
        "defaultValue": "https://cdn.jsdelivr.net/gh/hortobagyipeti/consent-banner-multilang@7c97a143db5d4a63db63ca90f2b17b58b6d38702/cmp-multilang.min.js",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^https://.+"
            ],
            "errorMessage": "Must be an absolute https:// URL to your hosted consent-bar-free.min.js"
          }
        ],
        "help": "Full https:// URL of the hosted cmp-multilang.min.js file."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "languageGroup",
    "displayName": "Language",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "fallbackLanguage",
        "displayName": "If the page is not German, English or Hungarian, show",
        "macrosInSelect": false,
        "simpleValueType": true,
        "defaultValue": "en",
        "selectItems": [
          {
            "value": "en",
            "displayValue": "English"
          },
          {
            "value": "de",
            "displayValue": "German"
          },
          {
            "value": "hu",
            "displayValue": "Hungarian"
          }
        ],
        "help": "The language is detected from the <html lang> attribute, then from a /de/, /en/ or /hu/ URL prefix."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "revisitLinkGroup",
    "displayName": "\"Cookie settings\" link (HTML to copy)",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "revisitLinkEn",
        "displayName": "English - copy this into your footer",
        "simpleValueType": true,
        "defaultValue": "<a href=\"#\" onclick=\"ConsentBanner.revisitConsent(); return false;\">Cookie settings</a>",
        "help": "Lets visitors reopen the banner and change their choice. Editing this field changes nothing on the site. If you change \"API Object Name\", replace ConsentBanner in the code too."
      },
      {
        "type": "TEXT",
        "name": "revisitLinkDe",
        "displayName": "German - copy this into your footer",
        "simpleValueType": true,
        "defaultValue": "<a href=\"#\" onclick=\"ConsentBanner.revisitConsent(); return false;\">Cookie-Einstellungen</a>"
      },
      {
        "type": "TEXT",
        "name": "revisitLinkHu",
        "displayName": "Hungarian - copy this into your footer",
        "simpleValueType": true,
        "defaultValue": "<a href=\"#\" onclick=\"ConsentBanner.revisitConsent(); return false;\">Cookie-beállítások</a>"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "appearanceGroup",
    "displayName": "Appearance",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "colorMode",
        "displayName": "Color Mode",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "solid",
            "displayValue": "Solid Color"
          },
          {
            "value": "gradient",
            "displayValue": "Gradient"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "solid"
      },
      {
        "type": "TEXT",
        "name": "primaryColor",
        "displayName": "Primary Color (HEX)",
        "simpleValueType": true,
        "defaultValue": "#1F2937",
        "valueHint": "#1F2937"
      },
      {
        "type": "TEXT",
        "name": "secondaryColor",
        "displayName": "Secondary Color (HEX)",
        "simpleValueType": true,
        "defaultValue": "#374151",
        "valueHint": "#374151",
        "enablingConditions": [
          {
            "paramName": "colorMode",
            "paramValue": "gradient",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "bannerPosition",
        "displayName": "Banner Position",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "center",
            "displayValue": "Center (Modal)"
          },
          {
            "value": "bottom",
            "displayValue": "Bottom Bar"
          },
          {
            "value": "bottomleft",
            "displayValue": "Bottom Left Corner"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "center",
        "help": "This setting only applies to desktop. On mobile devices, the banner always appears centered."
      },
      {
        "type": "CHECKBOX",
        "name": "showOverlay",
        "checkboxText": "Show background overlay",
        "simpleValueType": true,
        "defaultValue": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "buttonsGroup",
    "displayName": "Button Styling",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "primaryButtonClass",
        "displayName": "Primary Button CSS Class",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "CSS class name for primary buttons (e.g. btn-primary). Leave empty for default styling."
      },
      {
        "type": "TEXT",
        "name": "secondaryButtonClass",
        "displayName": "Secondary Button CSS Class",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "CSS class name for secondary buttons (e.g. btn-secondary). Leave empty for default styling."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "cookieGroup",
    "displayName": "Cookie Settings",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "cookieDomain",
        "displayName": "Cookie Domain",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "Leave empty for current domain. Use .example.com for all subdomains."
      },
      {
        "type": "TEXT",
        "name": "cookieExpiryDays",
        "displayName": "Cookie Expiry (days)",
        "simpleValueType": true,
        "defaultValue": "365"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "linksGroup",
    "displayName": "Links",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "showOwnPrivacyPolicy",
        "checkboxText": "Show own Privacy Policy link",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "When disabled, only Google's Privacy Policy link will be shown in the banner."
      },
      {
        "type": "TEXT",
        "name": "privacyPolicyUrlDefault",
        "displayName": "Default Privacy Policy URL",
        "simpleValueType": true,
        "defaultValue": "/privacy-policy/",
        "help": "Used when the URL for the displayed language is empty.",
        "enablingConditions": [
          {
            "paramName": "showOwnPrivacyPolicy",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "privacyPolicyUrlDe",
        "displayName": "Privacy Policy URL (German)",
        "simpleValueType": true,
        "defaultValue": "",
        "enablingConditions": [
          {
            "paramName": "showOwnPrivacyPolicy",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "privacyPolicyUrlEn",
        "displayName": "Privacy Policy URL (English)",
        "simpleValueType": true,
        "defaultValue": "",
        "enablingConditions": [
          {
            "paramName": "showOwnPrivacyPolicy",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "privacyPolicyUrlHu",
        "displayName": "Privacy Policy URL (Hungarian)",
        "simpleValueType": true,
        "defaultValue": "",
        "enablingConditions": [
          {
            "paramName": "showOwnPrivacyPolicy",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "consentDefaultsGroup",
    "displayName": "Default Consent State",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SELECT",
        "name": "defaultAdStorage",
        "displayName": "ad_storage",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "denied"
          },
          {
            "value": "granted",
            "displayValue": "granted"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "denied",
        "help": "Controls storage for advertising purposes (e.g., cookies for ads)"
      },
      {
        "type": "SELECT",
        "name": "defaultAdUserData",
        "displayName": "ad_user_data",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "denied"
          },
          {
            "value": "granted",
            "displayValue": "granted"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "denied",
        "help": "Controls sending user data to Google for advertising purposes"
      },
      {
        "type": "SELECT",
        "name": "defaultAdPersonalization",
        "displayName": "ad_personalization",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "denied"
          },
          {
            "value": "granted",
            "displayValue": "granted"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "denied",
        "help": "Controls personalized advertising (remarketing)"
      },
      {
        "type": "SELECT",
        "name": "defaultAnalyticsStorage",
        "displayName": "analytics_storage",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "denied",
            "displayValue": "denied"
          },
          {
            "value": "granted",
            "displayValue": "granted"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "denied",
        "help": "Controls storage for analytics purposes (e.g., visit duration)"
      },
      {
        "type": "CHECKBOX",
        "name": "waitForUpdate",
        "checkboxText": "Wait for consent update before firing tags",
        "simpleValueType": true,
        "defaultValue": true
      },
      {
        "type": "TEXT",
        "name": "waitForUpdateMs",
        "displayName": "Wait timeout (ms)",
        "simpleValueType": true,
        "defaultValue": "500",
        "enablingConditions": [
          {
            "paramName": "waitForUpdate",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "eventsGroup",
    "displayName": "DataLayer Events",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableConsentUpdateEvent",
        "checkboxText": "Fire 'cookie_consent_update' event",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Fires on every page load when consent exists and immediately after user gives consent."
      },
      {
        "type": "CHECKBOX",
        "name": "enableFirstConsentEvent",
        "checkboxText": "Fire 'first_cookie_consent_update' event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Fires only once, immediately after user gives consent for the first time (before page reload)."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "crossDomainGroup",
    "displayName": "Cross-Domain Consent",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "enableCrossDomain",
        "checkboxText": "Enable cross-domain consent sharing",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "When enabled, consent preferences will be passed to specified domains via URL parameters (dc_statistics, dc_marketing) on links. Incoming consent from URL parameters will also be processed."
      },
      {
        "type": "TEXT",
        "name": "crossDomainHosts",
        "displayName": "Target Hostnames",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "Comma-separated list of hostnames to share consent with (e.g., shop.example.com, blog.example.com). The current domain is automatically excluded.",
        "enablingConditions": [
          {
            "paramName": "enableCrossDomain",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "moreSettingsGroup",
    "displayName": "More Settings",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "globalObjectName",
        "displayName": "API Object Name",
        "simpleValueType": true,
        "defaultValue": "ConsentBanner"
      },
      {
        "type": "SELECT",
        "name": "adsDataRedaction",
        "displayName": "Default ads_data_redaction",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "notset",
            "displayValue": "Not Set"
          },
          {
            "value": "true",
            "displayValue": "true"
          },
          {
            "value": "false",
            "displayValue": "false"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "notset",
        "help": "When 'true', ad click identifiers are redacted when ad_storage is denied. When marketing consent is granted, this is set to 'false'. 'Not Set' means no command is sent."
      },
      {
        "type": "SELECT",
        "name": "urlPassthrough",
        "displayName": "Default url_passthrough",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "notset",
            "displayValue": "Not Set"
          },
          {
            "value": "true",
            "displayValue": "true"
          },
          {
            "value": "false",
            "displayValue": "false"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "notset",
        "help": "When 'true', ad click info is passed through URL parameters. When consent is given, this is set to 'false'. 'Not Set' means no command is sent."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "vendorGroup",
    "displayName": "Other tracking tools",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "metaPixel",
        "checkboxText": "Meta (Facebook) Pixel - follows \"Marketing\"",
        "simpleValueType": true,
        "help": "The Pixel stays paused until the visitor accepts marketing. A Pixel hard-coded in the page before GTM is not held back."
      },
      {
        "type": "CHECKBOX",
        "name": "microsoftUet",
        "checkboxText": "Microsoft Ads (UET) - follows \"Marketing\"",
        "simpleValueType": true
      },
      {
        "type": "CHECKBOX",
        "name": "clarity",
        "checkboxText": "Microsoft Clarity - follows \"Statistics\" and \"Marketing\"",
        "simpleValueType": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "textGroup",
    "displayName": "Banner texts",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "GROUP",
        "name": "text_en",
        "displayName": "English",
        "groupStyle": "ZIPPY_CLOSED",
        "subParams": [
          {
            "type": "TEXT",
            "name": "tx_en_t",
            "displayName": "Title",
            "simpleValueType": true,
            "defaultValue": "This website uses cookies."
          },
          {
            "type": "TEXT",
            "name": "tx_en_d",
            "displayName": "Description (with your privacy policy link)",
            "simpleValueType": true,
            "defaultValue": "We use cookies to enhance your browsing experience, show personalised ads or content, and analyse our traffic. By clicking \"Accept all\", you also consent to the use of cookies that give you the best possible browsing experience. You can find more information in our <a href=\"{PP_URL}\" target=\"_blank\">privacy policy</a> and in the <a href=\"https://business.safety.google/privacy/\" target=\"_blank\">Google Privacy Policy</a>.",
            "lineCount": 6,
            "help": "Keep {PP_URL} inside the link: it becomes your privacy policy URL.",
            "enablingConditions": [
              {
                "paramName": "showOwnPrivacyPolicy",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "tx_en_d2",
            "displayName": "Description (without your own link)",
            "simpleValueType": true,
            "defaultValue": "We use cookies to enhance your browsing experience, show personalised ads or content, and analyse our traffic. By clicking \"Accept all\", you also consent to the use of cookies that give you the best possible browsing experience. You can find more information in the <a href=\"https://business.safety.google/privacy/\" target=\"_blank\">Google Privacy Policy</a>.",
            "lineCount": 6,
            "enablingConditions": [
              {
                "paramName": "showOwnPrivacyPolicy",
                "paramValue": false,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "tx_en_aa",
            "displayName": "Button: accept all",
            "simpleValueType": true,
            "defaultValue": "Accept all"
          },
          {
            "type": "TEXT",
            "name": "tx_en_c",
            "displayName": "Button: customise",
            "simpleValueType": true,
            "defaultValue": "Customise"
          },
          {
            "type": "TEXT",
            "name": "tx_en_os",
            "displayName": "Button: save selection",
            "simpleValueType": true,
            "defaultValue": "Save selection"
          },
          {
            "type": "TEXT",
            "name": "tx_en_ra",
            "displayName": "Button: reject all",
            "simpleValueType": true,
            "defaultValue": "Reject all"
          },
          {
            "type": "TEXT",
            "name": "tx_en_n",
            "displayName": "Category: necessary",
            "simpleValueType": true,
            "defaultValue": "Necessary"
          },
          {
            "type": "TEXT",
            "name": "tx_en_nd",
            "displayName": "Necessary - description",
            "simpleValueType": true,
            "defaultValue": "Necessary cookies help make a website usable by enabling basic functions such as page navigation and access to secure areas of the website. The website cannot function properly without these cookies.",
            "lineCount": 4
          },
          {
            "type": "TEXT",
            "name": "tx_en_a",
            "displayName": "Category: statistics",
            "simpleValueType": true,
            "defaultValue": "Statistics"
          },
          {
            "type": "TEXT",
            "name": "tx_en_ad",
            "displayName": "Statistics - description",
            "simpleValueType": true,
            "defaultValue": "Statistics cookies help website owners understand how visitors interact with websites by collecting and reporting information anonymously.",
            "lineCount": 4
          },
          {
            "type": "TEXT",
            "name": "tx_en_m",
            "displayName": "Category: marketing",
            "simpleValueType": true,
            "defaultValue": "Marketing"
          },
          {
            "type": "TEXT",
            "name": "tx_en_md",
            "displayName": "Marketing - description",
            "simpleValueType": true,
            "defaultValue": "Marketing cookies are used to track visitors across websites. The aim is to display ads that are relevant and engaging for the individual user, and to analyse the effectiveness of advertising campaigns.",
            "lineCount": 4
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "text_de",
        "displayName": "German",
        "groupStyle": "ZIPPY_CLOSED",
        "subParams": [
          {
            "type": "TEXT",
            "name": "tx_de_t",
            "displayName": "Title",
            "simpleValueType": true,
            "defaultValue": "Diese Website verwendet Cookies."
          },
          {
            "type": "TEXT",
            "name": "tx_de_d",
            "displayName": "Description (with your privacy policy link)",
            "simpleValueType": true,
            "defaultValue": "Wir verwenden Cookies, um Ihr Surf-Erlebnis zu verbessern, personalisierte Anzeigen oder Inhalte anzuzeigen und den Datenverkehr zu analysieren. Mit einem Klick auf „Alle akzeptieren“ stimmen Sie auch der Verwendung von Cookies zu, die Ihnen das bestmögliche Surf-Erlebnis bieten. Weitere Informationen finden Sie in unserer <a href=\"{PP_URL}\" target=\"_blank\">Datenschutzerklärung</a> und in den <a href=\"https://business.safety.google/privacy/\" target=\"_blank\">Datenschutzbestimmungen von Google</a>.",
            "lineCount": 6,
            "help": "Keep {PP_URL} inside the link: it becomes your privacy policy URL.",
            "enablingConditions": [
              {
                "paramName": "showOwnPrivacyPolicy",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "tx_de_d2",
            "displayName": "Description (without your own link)",
            "simpleValueType": true,
            "defaultValue": "Wir verwenden Cookies, um Ihr Surf-Erlebnis zu verbessern, personalisierte Anzeigen oder Inhalte anzuzeigen und den Datenverkehr zu analysieren. Mit einem Klick auf „Alle akzeptieren“ stimmen Sie auch der Verwendung von Cookies zu, die Ihnen das bestmögliche Surf-Erlebnis bieten. Weitere Informationen finden Sie in den <a href=\"https://business.safety.google/privacy/\" target=\"_blank\">Datenschutzbestimmungen von Google</a>.",
            "lineCount": 6,
            "enablingConditions": [
              {
                "paramName": "showOwnPrivacyPolicy",
                "paramValue": false,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "tx_de_aa",
            "displayName": "Button: accept all",
            "simpleValueType": true,
            "defaultValue": "Alle akzeptieren"
          },
          {
            "type": "TEXT",
            "name": "tx_de_c",
            "displayName": "Button: customise",
            "simpleValueType": true,
            "defaultValue": "Anpassen"
          },
          {
            "type": "TEXT",
            "name": "tx_de_os",
            "displayName": "Button: save selection",
            "simpleValueType": true,
            "defaultValue": "Auswahl speichern"
          },
          {
            "type": "TEXT",
            "name": "tx_de_ra",
            "displayName": "Button: reject all",
            "simpleValueType": true,
            "defaultValue": "Alle ablehnen"
          },
          {
            "type": "TEXT",
            "name": "tx_de_n",
            "displayName": "Category: necessary",
            "simpleValueType": true,
            "defaultValue": "Notwendig"
          },
          {
            "type": "TEXT",
            "name": "tx_de_nd",
            "displayName": "Necessary - description",
            "simpleValueType": true,
            "defaultValue": "Notwendige Cookies helfen dabei, eine Website nutzbar zu machen, indem sie Grundfunktionen wie Seitennavigation und den Zugriff auf sichere Bereiche der Website ermöglichen. Die Website kann ohne diese Cookies nicht richtig funktionieren.",
            "lineCount": 4
          },
          {
            "type": "TEXT",
            "name": "tx_de_a",
            "displayName": "Category: statistics",
            "simpleValueType": true,
            "defaultValue": "Statistik"
          },
          {
            "type": "TEXT",
            "name": "tx_de_ad",
            "displayName": "Statistics - description",
            "simpleValueType": true,
            "defaultValue": "Statistik-Cookies helfen Website-Betreibern zu verstehen, wie Besucher mit Websites interagieren, indem Informationen anonym gesammelt und gemeldet werden.",
            "lineCount": 4
          },
          {
            "type": "TEXT",
            "name": "tx_de_m",
            "displayName": "Category: marketing",
            "simpleValueType": true,
            "defaultValue": "Marketing"
          },
          {
            "type": "TEXT",
            "name": "tx_de_md",
            "displayName": "Marketing - description",
            "simpleValueType": true,
            "defaultValue": "Marketing-Cookies werden verwendet, um Besucher über Websites hinweg zu verfolgen. Ziel ist es, Anzeigen zu schalten, die für den einzelnen Nutzer relevant und ansprechend sind, und die Wirksamkeit von Werbekampagnen zu analysieren.",
            "lineCount": 4
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "text_hu",
        "displayName": "Hungarian",
        "groupStyle": "ZIPPY_CLOSED",
        "subParams": [
          {
            "type": "TEXT",
            "name": "tx_hu_t",
            "displayName": "Title",
            "simpleValueType": true,
            "defaultValue": "Ez a weboldal sütiket használ."
          },
          {
            "type": "TEXT",
            "name": "tx_hu_d",
            "displayName": "Description (with your privacy policy link)",
            "simpleValueType": true,
            "defaultValue": "A böngészési élmény fokozása, a személyre szabott hirdetések vagy tartalmak megjelenítése, valamint a forgalom elemzése érdekében sütiket (cookie) használunk. A \"Minden elfogadása\" gombra kattintva hozzájárulhat a legjobb böngészési élményt biztosító sütik használatához is. További információt az <a href=\"{PP_URL}\" target=\"_blank\">adatvédelmi nyilatkozatunkban</a> és a <a href=\"https://business.safety.google/privacy/\" target=\"_blank\">Google adatvédelmi szabályzatában</a> talál.",
            "lineCount": 6,
            "help": "Keep {PP_URL} inside the link: it becomes your privacy policy URL.",
            "enablingConditions": [
              {
                "paramName": "showOwnPrivacyPolicy",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "tx_hu_d2",
            "displayName": "Description (without your own link)",
            "simpleValueType": true,
            "defaultValue": "A böngészési élmény fokozása, a személyre szabott hirdetések vagy tartalmak megjelenítése, valamint a forgalom elemzése érdekében sütiket (cookie) használunk. A \"Minden elfogadása\" gombra kattintva hozzájárulhat a legjobb böngészési élményt biztosító sütik használatához is. További információt a <a href=\"https://business.safety.google/privacy/\" target=\"_blank\">Google adatvédelmi szabályzatában</a> talál.",
            "lineCount": 6,
            "enablingConditions": [
              {
                "paramName": "showOwnPrivacyPolicy",
                "paramValue": false,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "tx_hu_aa",
            "displayName": "Button: accept all",
            "simpleValueType": true,
            "defaultValue": "Minden elfogadása"
          },
          {
            "type": "TEXT",
            "name": "tx_hu_c",
            "displayName": "Button: customise",
            "simpleValueType": true,
            "defaultValue": "Testreszabás"
          },
          {
            "type": "TEXT",
            "name": "tx_hu_os",
            "displayName": "Button: save selection",
            "simpleValueType": true,
            "defaultValue": "Csak kiválasztottak"
          },
          {
            "type": "TEXT",
            "name": "tx_hu_ra",
            "displayName": "Button: reject all",
            "simpleValueType": true,
            "defaultValue": "Minden elutasítása"
          },
          {
            "type": "TEXT",
            "name": "tx_hu_n",
            "displayName": "Category: necessary",
            "simpleValueType": true,
            "defaultValue": "Kötelező"
          },
          {
            "type": "TEXT",
            "name": "tx_hu_nd",
            "displayName": "Necessary - description",
            "simpleValueType": true,
            "defaultValue": "A kötelező sütik segítenek használhatóvá tenni a weboldalunkat azáltal, hogy engedélyeznek olyan alapvető funkciókat, mint az oldalon való navigáció és a weboldal biztonságos területeihez való hozzáférés. A weboldal ezen sütik nélkül nem tud megfelelően működni.",
            "lineCount": 4
          },
          {
            "type": "TEXT",
            "name": "tx_hu_a",
            "displayName": "Category: statistics",
            "simpleValueType": true,
            "defaultValue": "Statisztikai"
          },
          {
            "type": "TEXT",
            "name": "tx_hu_ad",
            "displayName": "Statistics - description",
            "simpleValueType": true,
            "defaultValue": "Az adatok névtelen formában való gyűjtésén és jelentésén keresztül a statisztikai sütik segítenek a weboldal tulajdonosának abban, hogy megértse, hogyan lépnek interakcióba a látogatók a weboldallal.",
            "lineCount": 4
          },
          {
            "type": "TEXT",
            "name": "tx_hu_m",
            "displayName": "Category: marketing",
            "simpleValueType": true,
            "defaultValue": "Marketing"
          },
          {
            "type": "TEXT",
            "name": "tx_hu_md",
            "displayName": "Marketing - description",
            "simpleValueType": true,
            "defaultValue": "A hirdetési sütik segítségével a látogatóknak a korábban meglátogatott oldalak alapján személyre szabott hirdetések jeleníthetők meg, és elemezhető a hirdetési kampányok hatékonysága.",
            "lineCount": 4
          }
        ]
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const setDefaultConsentState = require('setDefaultConsentState');
const updateConsentState = require('updateConsentState');
const getCookieValues = require('getCookieValues');
const JSON = require('JSON');
const makeNumber = require('makeNumber');
const gtagSet = require('gtagSet');
const setInWindow = require('setInWindow');
const injectScript = require('injectScript');
const decodeUriComponent = require('decodeUriComponent');
const copyFromWindow = require('copyFromWindow');
const callInWindow = require('callInWindow');
const aliasInWindow = require('aliasInWindow');
const createQueue = require('createQueue');
const createArgumentsQueue = require('createArgumentsQueue');

var colorMode = data.colorMode || 'solid';
var primaryColor = data.primaryColor || '#1F2937';
var secondaryColor = data.secondaryColor || '#374151';
var bannerPosition = data.bannerPosition || 'center';
var showOverlay = data.showOverlay !== false;
var primaryButtonClass = data.primaryButtonClass || '';
var secondaryButtonClass = data.secondaryButtonClass || '';
var cookieDomain = data.cookieDomain || '';
var cookieExpiryDays = makeNumber(data.cookieExpiryDays) || 365;
var privacyPolicyUrlDefault = data.privacyPolicyUrlDefault || '/privacy-policy/';
var privacyPolicyUrlDe = data.privacyPolicyUrlDe || '';
var privacyPolicyUrlEn = data.privacyPolicyUrlEn || '';
var privacyPolicyUrlHu = data.privacyPolicyUrlHu || '';
var showOwnPrivacyPolicy = data.showOwnPrivacyPolicy !== false;
var waitForUpdate = data.waitForUpdate !== false;
var waitForUpdateMs = makeNumber(data.waitForUpdateMs) || 500;
var globalObjectName = data.globalObjectName || 'ConsentBanner';
var adsDataRedaction = data.adsDataRedaction || 'notset';
var urlPassthrough = data.urlPassthrough || 'notset';
var enableConsentUpdateEvent = data.enableConsentUpdateEvent !== false;
var enableFirstConsentEvent = data.enableFirstConsentEvent === true;
var enableCrossDomain = data.enableCrossDomain === true;
var crossDomainHosts = data.crossDomainHosts || '';

var colorStyle = colorMode === 'gradient'
  ? 'linear-gradient(135deg, ' + primaryColor + ' 0%, ' + secondaryColor + ' 100%)'
  : primaryColor;

var defaultConsent = {
  'ad_storage': data.defaultAdStorage || 'denied',
  'ad_user_data': data.defaultAdUserData || 'denied',
  'ad_personalization': data.defaultAdPersonalization || 'denied',
  'analytics_storage': data.defaultAnalyticsStorage || 'denied'
};

if (waitForUpdate) {
  defaultConsent.wait_for_update = waitForUpdateMs;
}

setDefaultConsentState(defaultConsent);

if (adsDataRedaction !== 'notset') {
  gtagSet('ads_data_redaction', adsDataRedaction === 'true');
}
if (urlPassthrough !== 'notset') {
  gtagSet('url_passthrough', urlPassthrough === 'true');
}

var cookieName = 'cmp-consent';
var existingConsent = getCookieValues(cookieName);
if (existingConsent && existingConsent.length > 0) {
  var cookieValue = decodeUriComponent(existingConsent[0]);
  var hasMarketing = cookieValue.indexOf('marketing') > -1;
  var hasStatistics = cookieValue.indexOf('statistics') > -1;
  updateConsentState({
    'ad_storage': hasMarketing ? 'granted' : 'denied',
    'ad_user_data': hasMarketing ? 'granted' : 'denied',
    'ad_personalization': hasMarketing ? 'granted' : 'denied',
    'analytics_storage': hasStatistics ? 'granted' : 'denied'
  });
}

var config = {
  cd: cookieDomain,
  ce: cookieExpiryDays,
  ppDf: privacyPolicyUrlDefault,
  ppDe: privacyPolicyUrlDe,
  ppEn: privacyPolicyUrlEn,
  ppHu: privacyPolicyUrlHu,
  opp: showOwnPrivacyPolicy ? 1 : 0,
  cs: colorStyle,
  pc: primaryColor,
  bp: bannerPosition,
  so: showOverlay ? 1 : 0,
  pb: primaryButtonClass,
  sb: secondaryButtonClass,
  dl: data.fallbackLanguage || 'en',
  go: globalObjectName,
  adr: adsDataRedaction,
  up: urlPassthrough,
  fcu: enableFirstConsentEvent,
  ccu: enableConsentUpdateEvent,
  xd: enableCrossDomain ? 1 : 0,
  xdh: crossDomainHosts,
  int: 'none'
};

// Other tools: set their consent state now, before their own tags fire
var stored = existingConsent && existingConsent.length > 0 ? decodeUriComponent(existingConsent[0]) : '';
var adState = stored.indexOf('marketing') > -1 ? 'granted' : 'denied';
var statState = stored.indexOf('statistics') > -1 ? 'granted' : 'denied';

if (data.metaPixel) {
  if (!copyFromWindow('fbq')) {
    setInWindow('fbq', function() {
      if (copyFromWindow('fbq.callMethod.apply')) {
        callInWindow('fbq.callMethod.apply', null, arguments);
      } else {
        callInWindow('fbq.queue.push', arguments);
      }
    });
    aliasInWindow('_fbq', 'fbq');
    createQueue('fbq.queue');
  }
  callInWindow('fbq', 'consent', adState === 'granted' ? 'grant' : 'revoke');
}

if (data.microsoftUet) {
  createQueue('uetq');
  callInWindow('uetq.push', 'consent', 'default', {'ad_storage': 'denied'});
  if (adState === 'granted') {
    callInWindow('uetq.push', 'consent', 'update', {'ad_storage': 'granted'});
  }
}

if (data.clarity) {
  createArgumentsQueue('clarity', 'clarity.q');
  callInWindow('clarity', 'consentv2', {'ad_Storage': adState, 'analytics_Storage': statState});
}

// Edited banner texts
var texts = {};
['en', 'de', 'hu'].forEach(function(lang) {
  texts[lang] = {};
  ['t', 'd', 'd2', 'aa', 'c', 'os', 'ra', 'n', 'nd', 'a', 'ad', 'm', 'md'].forEach(function(key) {
    texts[lang][key] = data['tx_' + lang + '_' + key] || '';
  });
});
config.tx = texts;
config.vm = data.metaPixel === true;
config.vu = data.microsoftUet === true;
config.vc = data.clarity === true;

setInWindow('__dcCmpConfig', config, true);

injectScript(data.scriptUrl, data.gtmOnSuccess, data.gtmOnFailure, 'cmpDeBanner');


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dataLayer"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "gtag"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "__dcCmpConfig"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "fbq"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "_fbq"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "fbq.queue"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "fbq.queue.push"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "fbq.callMethod.apply"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "uetq"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "uetq.push"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "clarity"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "clarity.q"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cdn.jsdelivr.net/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "write_data_layer",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keyPatterns",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "event"
              },
              {
                "type": 1,
                "string": "ads_data_redaction"
              },
              {
                "type": 1,
                "string": "url_passthrough"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

Consent Banner (DE / EN / HU) - based on DataCrew CMP (MIT License)
https://github.com/DataCrew-Agency/datacrew-cmp

Trigger: Consent Initialization - All Pages.
Do not run it next to another cookie banner.
API (default object name ConsentBanner): revisitConsent(), show(), hide(), clearConsent(), getConsent(), setLanguage('de'|'en'|'hu')
