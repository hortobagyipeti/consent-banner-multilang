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
        "defaultValue": "https://cdn.jsdelivr.net/gh/hortobagyipeti/consent-banner-multilang@78c06c174e2bb07ffe656b34cfa8e51d7d1217e3/cmp-multilang.min.js",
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

var cookieName = 'datacrew-consent';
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
                "string": "https://*/*"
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
