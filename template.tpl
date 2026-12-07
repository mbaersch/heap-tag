___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Heap (unofficial)",
  "categories": [
    "ANALYTICS"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEUAAAAAAAAx25Mv15AAAABV/6ot4ZYA//8/v38x2JEAAABVqqoq1H9VqlV//38Af3+fY6BtAAAAEHRSTlMA/PxZWAMRAQSrnwMGAwICMxBNXgAAALdJREFUeNpjYKA5YEblOn7k5PmGIsJEyIThoYAFqyh3LQNDBVYZR0FBEewmuDAw7IELsv8xYGDQXYDihrNnzy6AK/jH9v79e4aCkRTUwzLBHHZg+HMAn4I/ewbekRUCDP8r8SnoIGDCh+ILDMwXf+JWMOH8BwbGf6MJZpAn2pkMDNPggpxfyxkYjqMqCEPW9YkhnUA5yVsNLyexK/hcMRoXaIARlZvGwMA2hbS6G80E9gKGnxNQRABZBSdcVLOdZQAAAABJRU5ErkJggg=="
  },
  "description": "Unofficial Heap tag: loads Heap (EU/US) with optional consent check and capture options, pushes ready event to dataLayer. Uses Heap API (identify, properties, pageview, track).",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "initEnabled",
    "checkboxText": "Initialize Heap (load script)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Fire once per page, as early as possible, e.g. on \u0027Initialization - All Pages\u0027. Firing it again is safe: script is only loaded once."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "Initialization",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "envId",
        "displayName": "Environment ID",
        "simpleValueType": true,
        "valueHint": "e.g. 1234567890",
        "help": "Number in heap.load(\"...\") of your snippet.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\s*\\d+\\s*$|^\\s*\\{\\{.+\\}\\}\\s*$"
            ],
            "errorMessage": "Digits only."
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "RADIO",
        "name": "region",
        "displayName": "Data center",
        "radioItems": [
          {
            "value": "eu",
            "displayValue": "EU (cdn.eu.heap-api.com)"
          },
          {
            "value": "us",
            "displayValue": "US (cdn.us.heap-api.com)"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "eu",
        "help": "See script URL in your snippet."
      },
      {
        "type": "GROUP",
        "name": "consentGroup",
        "displayName": "Consent",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "consentMode",
            "displayName": "Consent check",
            "radioItems": [
              {
                "value": "none",
                "displayValue": "None (consent is handled by triggers or GTM\u0027s built-in consent checks)"
              },
              {
                "value": "gcm",
                "displayValue": "Read from Google Consent Mode"
              },
              {
                "value": "manual",
                "displayValue": "Set manually (e.g. from a variable)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "none",
            "help": "Without consent no script is loaded."
          },
          {
            "type": "SELECT",
            "name": "gcmConsentType",
            "displayName": "Consent type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "functionality_storage",
                "displayValue": "functionality_storage"
              },
              {
                "value": "personalization_storage",
                "displayValue": "personalization_storage"
              },
              {
                "value": "security_storage",
                "displayValue": "security_storage"
              },
              {
                "value": "ad_user_data",
                "displayValue": "ad_user_data"
              },
              {
                "value": "ad_personalization",
                "displayValue": "ad_personalization"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "analytics_storage",
            "help": "If consent is granted later on same page, Heap is loaded via consent listener.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "gcm",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "manualConsent",
            "displayName": "Consent granted",
            "simpleValueType": true,
            "valueHint": "{{Heap Consent}}",
            "help": "Treated as granted for true, 1, \"true\", \"granted\" or \"yes\". To react to a later consent decision, fire this tag again (e.g. on a CMP\u0027s consent event).",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "manual",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "stopOnRevoke",
            "checkboxText": "Stop tracking when consent is revoked (heap.stopTracking)",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "Also deletes Heap\u0027s cookies and stored properties. If consent is granted again on same page, tracking resumes with next page load.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "none",
                "type": "NOT_EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "captureGroup",
        "displayName": "Capture",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "disableTextCapture",
            "checkboxText": "Do not capture element texts",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "disableTextCapture"
          },
          {
            "type": "CHECKBOX",
            "name": "disablePageviewAutocapture",
            "checkboxText": "No automatic pageviews on history changes",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "disablePageviewAutocapture: use action \u0027Track pageview\u0027 instead. Initial pageview is still captured."
          },
          {
            "type": "CHECKBOX",
            "name": "disableClicks",
            "checkboxText": "Do not autocapture clicks",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "disableInteractionEvents: click"
          },
          {
            "type": "CHECKBOX",
            "name": "disableSubmits",
            "checkboxText": "Do not autocapture form submits",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "disableInteractionEvents: submit"
          },
          {
            "type": "CHECKBOX",
            "name": "disableChanges",
            "checkboxText": "Do not autocapture changes",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "disableInteractionEvents: change"
          },
          {
            "type": "CHECKBOX",
            "name": "disableSessionReplay",
            "checkboxText": "Disable session replay on this page",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "disableSessionReplay. Session replay is not part of Heap\u0027s Free and Growth plans."
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "storageGroup",
        "displayName": "Storage",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "SELECT",
            "name": "metadataStorage",
            "displayName": "Metadata storage",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "cookies",
                "displayValue": "Cookies"
              },
              {
                "value": "localstorage",
                "displayValue": "localStorage"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "cookies",
            "help": "metadataStorage: user ID, session ID, identity"
          },
          {
            "type": "SELECT",
            "name": "eventPropertiesStorage",
            "displayName": "Event properties storage",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "cookies",
                "displayValue": "Cookies"
              },
              {
                "value": "localstorage",
                "displayValue": "localStorage"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "cookies",
            "help": "eventPropertiesStorage"
          },
          {
            "type": "CHECKBOX",
            "name": "enableSecureCookies",
            "checkboxText": "Secure cookies",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "enableSecureCookies"
          },
          {
            "type": "CHECKBOX",
            "name": "compressCookies",
            "checkboxText": "Compress cookies",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "compressCookies"
          },
          {
            "type": "CHECKBOX",
            "name": "clearEventPropertiesOnNewUser",
            "checkboxText": "Clear event properties for new user",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "clearEventPropertiesOnNewUser"
          },
          {
            "type": "TEXT",
            "name": "supportedDomains",
            "displayName": "Cross-domain tracking",
            "simpleValueType": true,
            "valueHint": "example.com, shop.example.org",
            "help": "supportedDomains, comma separated: links to these domains carry Heap IDs."
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "advancedGroup",
        "displayName": "Advanced",
        "groupStyle": "ZIPPY_CLOSED",
        "subParams": [
          {
            "type": "TEXT",
            "name": "ingestServer",
            "displayName": "Ingest server",
            "simpleValueType": true,
            "valueHint": "https://heap.example.com",
            "help": "ingestServer: own proxy."
          },
          {
            "type": "CHECKBOX",
            "name": "traceLog",
            "checkboxText": "Heap trace logging in browser console",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "logLevel: \u0027trace\u0027"
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "eventsGroup",
        "displayName": "Events to dataLayer",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "readyEventEnabled",
            "checkboxText": "Push event when Heap is ready",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "heap.onReady: pushes {event: \u003cname\u003e, heap_session_id}."
          },
          {
            "type": "TEXT",
            "name": "readyEventName",
            "displayName": "Event name",
            "simpleValueType": true,
            "valueHint": "heap_ready",
            "enablingConditions": [
              {
                "paramName": "readyEventEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "defaultValue": "heap_ready"
          },
          {
            "type": "CHECKBOX",
            "name": "readyEventUserId",
            "checkboxText": "Add Heap user ID (heap_user_id)",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "Pseudonymous ID generated by Heap, like a client ID.",
            "enablingConditions": [
              {
                "paramName": "readyEventEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "initEnabled",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionsGroup",
    "displayName": "Actions",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "identityEnabled",
        "checkboxText": "Identify / reset identity",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "heap.identify / heap.resetIdentity"
      },
      {
        "type": "GROUP",
        "name": "grpIdentity",
        "displayName": "",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "RADIO",
            "name": "identityAction",
            "displayName": "Action",
            "radioItems": [
              {
                "value": "identify",
                "displayValue": "Identify"
              },
              {
                "value": "reset",
                "displayValue": "Reset identity (logout)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "identify"
          },
          {
            "type": "TEXT",
            "name": "identity",
            "displayName": "Identity",
            "simpleValueType": true,
            "valueHint": "{{User ID}}",
            "help": "Unique ID, fewer than 255 characters.",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "identityAction",
                "paramValue": "identify",
                "type": "EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "identityEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "userPropertiesEnabled",
        "checkboxText": "Add user properties",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "heap.addUserProperties"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "userProperties",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "userPropertiesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "accountPropertiesEnabled",
        "checkboxText": "Add account properties",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "heap.addAccountProperties: requires Heap\u0027s account features. Logged as error if your Heap SDK does not provide it."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "accountProperties",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "accountPropertiesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "eventPropertiesEnabled",
        "checkboxText": "Event properties",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Added to all following events of this user (stored in cookie or localStorage)."
      },
      {
        "type": "GROUP",
        "name": "grpEventProperties",
        "displayName": "",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "RADIO",
            "name": "eventPropertiesAction",
            "displayName": "Action",
            "radioItems": [
              {
                "value": "add",
                "displayValue": "Add"
              },
              {
                "value": "remove",
                "displayValue": "Remove one"
              },
              {
                "value": "clear",
                "displayValue": "Clear all"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "add"
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "eventProperties",
            "displayName": "",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add property",
            "enablingConditions": [
              {
                "paramName": "eventPropertiesAction",
                "paramValue": "add",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "eventPropertyName",
            "displayName": "Property name",
            "simpleValueType": true,
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "eventPropertiesAction",
                "paramValue": "remove",
                "type": "EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "eventPropertiesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "pageviewPropertiesEnabled",
        "checkboxText": "Pageview properties",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Added to events of current pageview."
      },
      {
        "type": "GROUP",
        "name": "grpPageviewProperties",
        "displayName": "",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "RADIO",
            "name": "pageviewPropertiesAction",
            "displayName": "Action",
            "radioItems": [
              {
                "value": "add",
                "displayValue": "Add"
              },
              {
                "value": "remove",
                "displayValue": "Remove one"
              },
              {
                "value": "clear",
                "displayValue": "Clear all"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "add"
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "pageviewProperties",
            "displayName": "",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Key",
                "name": "key",
                "type": "TEXT",
                "valueValidators": [
                  {
                    "type": "NON_EMPTY"
                  }
                ]
              },
              {
                "defaultValue": "",
                "displayName": "Value",
                "name": "value",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add property",
            "enablingConditions": [
              {
                "paramName": "pageviewPropertiesAction",
                "paramValue": "add",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "pageviewPropertyName",
            "displayName": "Property name",
            "simpleValueType": true,
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "pageviewPropertiesAction",
                "paramValue": "remove",
                "type": "EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "pageviewPropertiesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "pageviewEnabled",
        "checkboxText": "Track pageview",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "heap.trackPageview: virtual pageview."
      },
      {
        "type": "TEXT",
        "name": "pageviewUrl",
        "displayName": "URL",
        "simpleValueType": true,
        "valueHint": "{{Page URL}}",
        "help": "Absolute URL. Empty: current URL.",
        "enablingConditions": [
          {
            "paramName": "pageviewEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "pageviewTitle",
        "displayName": "Title",
        "simpleValueType": true,
        "valueHint": "{{Page Title}}",
        "help": "Empty: current title.",
        "enablingConditions": [
          {
            "paramName": "pageviewEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "pageviewPreviousPage",
        "displayName": "Previous page",
        "simpleValueType": true,
        "valueHint": "/path/to/previous-page",
        "enablingConditions": [
          {
            "paramName": "pageviewEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "pageviewTrackProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "pageviewEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "trackEnabled",
        "checkboxText": "Track event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "heap.track"
      },
      {
        "type": "TEXT",
        "name": "trackName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. Signup",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "trackEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "trackProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "trackEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Actions run in this order: identify / reset, user properties, account properties, event properties, pageview properties, track pageview, track event. They are queued while Heap is loading. Without consent or before the init tag has fired they are dropped: use tag sequencing if an action tag can fire before the init tag."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const encodeUriComponent = require('encodeUriComponent');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeString = require('makeString');
const Object = require('Object');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const dataLayerPush = createQueue('dataLayer');
// heap.js processes this queue once after loading: {name, fn} entries, "init" runs last.
const heapReadyPush = createQueue('heapReadyCb');

const LOG_PREFIX = '[Heap tag]';

// templateStorage is shared by all tags of this template on a page. It keeps
// loading and consent state across tag executions.
const KEY_REQUESTED = 'scriptRequested';
const KEY_LISTENER = 'consentListener';
const KEY_STOPPED = 'stoppedByConsent';

let hasError = false;

/* ---------- helpers ---------- */

function log(msg, value) {
  if (value === undefined) {
    logToConsole(LOG_PREFIX + ' ' + msg);
  } else {
    logToConsole(LOG_PREFIX + ' ' + msg, value);
  }
}

function fail(msg, value) {
  hasError = true;
  log('ERROR: ' + msg, value);
}

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function isTruthyConsent(value) {
  if (value === true || value === 1) return true;
  const s = str(value).trim().toLowerCase();
  return s === 'true' || s === 'granted' || s === '1' || s === 'yes';
}

// Values from variables keep their type; Heap accepts strings, numbers and booleans.
function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    result[key] = row.value === undefined || row.value === null ? '' : row.value;
  });
  return result;
}

function splitList(value) {
  return str(value).split(',')
    .map(function (s) { return s.trim(); })
    .filter(function (s) { return s !== ''; });
}

/* ---------- Heap calls ---------- */

// The template's own window.heap has no track(); heap.js replaces it with the
// real API, the official snippet with a stub. Both accept direct calls.
function isReady() {
  return getType(copyFromWindow('heap.track')) === 'function';
}

function invokeHeap(method, args) {
  const path = 'heap.' + method;
  if (getType(copyFromWindow(path)) !== 'function') {
    log('ERROR: heap.' + method + '() is not available in this Heap SDK');
    return;
  }
  const a = args || [];
  if (a.length === 0) {
    callInWindow(path);
  } else if (a.length === 1) {
    callInWindow(path, a[0]);
  } else {
    callInWindow(path, a[0], a[1]);
  }
}

function callHeap(method, args) {
  const a = args || [];
  if (templateStorage.getItem(KEY_STOPPED)) {
    log('heap.' + method + '() dropped: consent revoked', a);
    return;
  }
  if (isReady()) {
    invokeHeap(method, a);
    log('heap.' + method + '() called', a);
    return;
  }
  // Calls are only queued while an init is loading; earlier ones would be
  // replayed after a later consent.
  if (!templateStorage.getItem(KEY_REQUESTED)) {
    log('heap.' + method + '() dropped: Heap not initialized (no consent or init tag not fired yet)', a);
    return;
  }
  heapReadyPush({ name: method, fn: function () {
    if (templateStorage.getItem(KEY_STOPPED)) return;
    invokeHeap(method, a);
    log('queued heap.' + method + '() called', a);
  } });
  log('heap.' + method + '() queued until Heap is loaded', a);
}

/* ---------- initialization ---------- */

function buildConfig() {
  // Server config is already part of heap_config.js.
  const cfg = { shouldFetchServerConfig: false };
  if (data.disableTextCapture) cfg.disableTextCapture = true;
  if (data.enableSecureCookies) cfg.enableSecureCookies = true;
  if (data.metadataStorage === 'localstorage') cfg.metadataStorage = 'localstorage';
  if (data.eventPropertiesStorage === 'localstorage') cfg.eventPropertiesStorage = 'localstorage';
  if (data.disableSessionReplay) cfg.disableSessionReplay = true;
  if (data.disablePageviewAutocapture) cfg.disablePageviewAutocapture = true;
  const interactions = [];
  if (data.disableClicks) interactions.push('click');
  if (data.disableSubmits) interactions.push('submit');
  if (data.disableChanges) interactions.push('change');
  if (interactions.length > 0) cfg.disableInteractionEvents = interactions;
  if (data.clearEventPropertiesOnNewUser) cfg.clearEventPropertiesOnNewUser = true;
  if (data.compressCookies) cfg.compressCookies = true;
  if (isSet(data.supportedDomains)) cfg.supportedDomains = splitList(data.supportedDomains);
  if (isSet(data.ingestServer)) cfg.ingestServer = str(data.ingestServer).trim();
  if (data.traceLog) cfg.logLevel = 'trace';
  return cfg;
}

function configUrl() {
  const region = data.region === 'us' ? 'us' : 'eu';
  return 'https://cdn.' + region + '.heap-api.com/config/' + encodeUriComponent(str(data.envId).trim()) +
    '/heap_config.js';
}

function pushReadyEvent() {
  if (templateStorage.getItem(KEY_STOPPED)) return;
  const ev = {
    event: isSet(data.readyEventName) ? str(data.readyEventName).trim() : 'heap_ready',
    heap_session_id: str(callInWindow('heap.getSessionId'))
  };
  if (data.readyEventUserId) ev.heap_user_id = str(callInWindow('heap.getUserId'));
  dataLayerPush(ev);
  log('dataLayer push', ev);
}

// heap_config.js calls window.heap.init(envId, clientConfig, serverConfig).
// The call is queued; heap.js runs it after replacing window.heap.
function heapInitStub(envId, clientConfig, serverConfig) {
  heapReadyPush({ name: 'init', fn: function () {
    if (templateStorage.getItem(KEY_STOPPED)) {
      log('consent revoked while loading: Heap not initialized');
      return;
    }
    callInWindow('heap.init', envId, clientConfig, serverConfig);
    log('heap.init() called', clientConfig);
  } });
}

function load(done) {
  if (!templateStorage.getItem(KEY_REQUESTED)) {
    if (getType(copyFromWindow('heap')) !== 'undefined') {
      log('Heap was already loaded by other code: init skipped');
      done(true);
      return;
    }
    const cfg = buildConfig();
    setInWindow('heap', { envId: str(data.envId).trim(), clientConfig: cfg, init: heapInitStub }, false);
    templateStorage.setItem(KEY_REQUESTED, true);
    if (data.readyEventEnabled) heapReadyPush({ name: 'onReady', fn: pushReadyEvent });
    log('Heap configured', cfg);
  }
  const url = configUrl();
  // Cache token: script is only injected once per page.
  injectScript(url, function () {
    log('config script loaded', url);
    done(true);
  }, function () {
    log('ERROR: config script could not be loaded', url);
    done(false);
  }, url);
}

function revokeConsent() {
  if (!data.stopOnRevoke || templateStorage.getItem(KEY_STOPPED)) return;
  if (!templateStorage.getItem(KEY_REQUESTED)) return;
  templateStorage.setItem(KEY_STOPPED, true);
  if (getType(copyFromWindow('heap.stopTracking')) === 'function') {
    // true also clears Heap's metadata, properties and cookies.
    callInWindow('heap.stopTracking', true);
    log('consent revoked: heap.stopTracking(true) called');
  } else {
    log('consent revoked while loading: Heap will not be initialized');
  }
}

function grantConsent(done) {
  if (templateStorage.getItem(KEY_STOPPED)) {
    // heap.js has no startTracking().
    log('consent granted again: tracking resumes with next page load');
    if (done) done(true);
    return;
  }
  load(done || function () {});
}

function hasConsent() {
  if (data.consentMode === 'gcm') return isConsentGranted(data.gcmConsentType);
  if (data.consentMode === 'manual') return isTruthyConsent(data.manualConsent);
  return true;
}

function startInit(done) {
  if (!isSet(data.envId)) {
    fail('environment ID is missing');
    done(false);
    return;
  }
  if (data.consentMode === 'gcm' && !templateStorage.getItem(KEY_LISTENER)) {
    templateStorage.setItem(KEY_LISTENER, true);
    addConsentListener(data.gcmConsentType, function (consentType, granted) {
      if (granted) {
        grantConsent();
      } else {
        revokeConsent();
      }
    });
  }
  if (hasConsent()) {
    grantConsent(done);
  } else {
    log('no consent: Heap not loaded');
    revokeConsent();
    done(true);
  }
}

/* ---------- actions ---------- */

function propertyAction(enabled, action, table, name, prefix) {
  if (!enabled) return;
  if (action === 'clear') {
    callHeap('clear' + prefix + 'Properties');
  } else if (action === 'remove') {
    if (isSet(name)) {
      callHeap('remove' + prefix + 'Property', [str(name).trim()]);
    } else {
      fail('remove' + prefix + 'Property skipped: property name is required');
    }
  } else {
    const props = tableToObject(table);
    if (Object.keys(props).length > 0) callHeap('add' + prefix + 'Properties', [props]);
  }
}

function runActions() {
  if (data.identityEnabled) {
    if (data.identityAction === 'reset') {
      callHeap('resetIdentity');
    } else if (isSet(data.identity)) {
      callHeap('identify', [str(data.identity).trim()]);
    } else {
      fail('identify skipped: identity is required');
    }
  }

  if (data.userPropertiesEnabled) {
    const props = tableToObject(data.userProperties);
    if (Object.keys(props).length > 0) callHeap('addUserProperties', [props]);
  }

  if (data.accountPropertiesEnabled) {
    const props = tableToObject(data.accountProperties);
    if (Object.keys(props).length > 0) callHeap('addAccountProperties', [props]);
  }

  propertyAction(data.eventPropertiesEnabled, data.eventPropertiesAction, data.eventProperties,
    data.eventPropertyName, 'Event');
  propertyAction(data.pageviewPropertiesEnabled, data.pageviewPropertiesAction, data.pageviewProperties,
    data.pageviewPropertyName, 'Pageview');

  if (data.pageviewEnabled) {
    const pageview = {};
    if (isSet(data.pageviewTitle)) pageview.title = str(data.pageviewTitle);
    if (isSet(data.pageviewUrl)) pageview.url = str(data.pageviewUrl).trim();
    if (isSet(data.pageviewPreviousPage)) pageview.previous_page = str(data.pageviewPreviousPage).trim();
    const props = tableToObject(data.pageviewTrackProperties);
    if (Object.keys(props).length > 0) pageview.properties = props;
    callHeap('trackPageview', [pageview]);
  }

  if (data.trackEnabled) {
    if (isSet(data.trackName)) {
      const props = tableToObject(data.trackProperties);
      const args = [str(data.trackName).trim()];
      if (Object.keys(props).length > 0) args.push(props);
      callHeap('track', args);
    } else {
      fail('track skipped: event name is required');
    }
  }
}

/* ---------- main ---------- */

// Init first, so actions of the same tag are queued while Heap loads.
let initResult;
let actionsDone = false;

function finish() {
  if (initResult === undefined || !actionsDone) return;
  if (initResult && !hasError) {
    data.gtmOnSuccess();
  } else {
    data.gtmOnFailure();
  }
}

if (data.initEnabled) {
  startInit(function (success) {
    initResult = success;
    finish();
  });
} else {
  initResult = true;
}

runActions();
actionsDone = true;
finish();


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
                    "string": "heapReadyCb"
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
                    "string": "heap"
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
                    "string": "heap.init"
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
                    "string": "heap.track"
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
                    "string": "heap.identify"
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
                    "string": "heap.resetIdentity"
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
                    "string": "heap.addUserProperties"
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
                    "string": "heap.addAccountProperties"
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
                    "string": "heap.addEventProperties"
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
                    "string": "heap.removeEventProperty"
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
                    "string": "heap.clearEventProperties"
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
                    "string": "heap.addPageviewProperties"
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
                    "string": "heap.removePageviewProperty"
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
                    "string": "heap.clearPageviewProperties"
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
                    "string": "heap.trackPageview"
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
                    "string": "heap.stopTracking"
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
                    "string": "heap.getSessionId"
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
                    "string": "heap.getUserId"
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
                "string": "https://cdn.eu.heap-api.com/config/*"
              },
              {
                "type": 1,
                "string": "https://cdn.us.heap-api.com/config/*"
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
                    "string": "analytics_storage"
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
                    "boolean": false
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
                    "string": "functionality_storage"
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
                    "string": "personalization_storage"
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
                    "string": "security_storage"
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
                    "boolean": false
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
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Init configures heap and loads config script
  code: |-
    let finishLoad;
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = onSuccess;
    });

    runCode(initData);

    assertThat(injected).isEqualTo(['https://cdn.eu.heap-api.com/config/699919116/heap_config.js']);
    assertThat(win.heap.envId).isEqualTo('699919116');
    assertThat(win.heap.clientConfig).isEqualTo({shouldFetchServerConfig: false});
    assertThat(getType(win.heap.init)).isEqualTo('function');
    finishLoad();
    assertApi('gtmOnSuccess').wasCalled();
- name: Config script calls queued init after heap-js has loaded
  code: |-
    runCode(initData);

    assertThat(heapCalls).isEqualTo([['init', '699919116', {shouldFetchServerConfig: false}, {sdk: 'x'}]]);
- name: US region and init options
  code: |-
    initData.region = 'us';
    initData.disableTextCapture = true;
    initData.metadataStorage = 'localstorage';
    initData.disablePageviewAutocapture = true;
    initData.disableClicks = true;
    initData.disableChanges = true;
    initData.supportedDomains = 'example.com, example.org';
    initData.ingestServer = 'https://heap.example.com';

    runCode(initData);

    assertThat(injected).isEqualTo(['https://cdn.us.heap-api.com/config/699919116/heap_config.js']);
    assertThat(heapCalls[0][2]).isEqualTo({shouldFetchServerConfig: false, disableTextCapture: true,
      metadataStorage: 'localstorage', disablePageviewAutocapture: true,
      disableInteractionEvents: ['click', 'change'], supportedDomains: ['example.com', 'example.org'],
      ingestServer: 'https://heap.example.com'});
- name: Script load error fails tag
  code: |-
    mock('injectScript', function (url, onSuccess, onFailure) {
      onFailure();
    });

    runCode(initData);

    assertApi('gtmOnFailure').wasCalled();
- name: Missing environment ID fails tag
  code: |-
    initData.envId = '';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Actions of init tag are queued and run after init in documented order
  code: |-
    initData.trackEnabled = true;
    initData.trackName = 'Signup';
    initData.trackProperties = [{key: 'plan', value: 'pro'}];
    initData.pageviewEnabled = true;
    initData.pageviewUrl = 'https://example.com/step-2';
    initData.pageviewTrackProperties = [];
    initData.eventPropertiesEnabled = true;
    initData.eventPropertiesAction = 'add';
    initData.eventProperties = [{key: 'Logged In', value: true}];
    initData.userPropertiesEnabled = true;
    initData.userProperties = [{key: 'Plan', value: 'Free'}];
    initData.identityEnabled = true;
    initData.identityAction = 'identify';
    initData.identity = 'u-1';

    runCode(initData);

    assertThat(heapCalls).isEqualTo([
      ['init', '699919116', {shouldFetchServerConfig: false}, {sdk: 'x'}],
      ['identify', 'u-1'],
      ['addUserProperties', {Plan: 'Free'}],
      ['addEventProperties', {'Logged In': true}],
      ['trackPageview', {url: 'https://example.com/step-2'}],
      ['track', 'Signup', {plan: 'pro'}]
    ]);
- name: Actions after load call heap directly
  code: |-
    runCode(initData);
    runCode({eventPropertiesEnabled: true, eventPropertiesAction: 'remove', eventPropertyName: 'Logged In',
      pageviewPropertiesEnabled: true, pageviewPropertiesAction: 'clear', identityEnabled: true,
      identityAction: 'reset'});

    assertThat(heapCalls.slice(1)).isEqualTo([
      ['resetIdentity'],
      ['removeEventProperty', 'Logged In'],
      ['clearPageviewProperties']
    ]);
- name: Actions before init are dropped
  code: |-
    runCode({trackEnabled: true, trackName: 'Early', trackProperties: []});
    runCode(initData);

    assertThat(heapCalls).isEqualTo([['init', '699919116', {shouldFetchServerConfig: false}, {sdk: 'x'}]]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Missing SDK method is logged, not called
  code: |-
    runCode(initData);
    win.heap.addAccountProperties = undefined;
    runCode({accountPropertiesEnabled: true, accountProperties: [{key: 'Tier', value: 'Gold'}]});

    assertThat(heapCalls.length).isEqualTo(1);
- name: Ready event pushes session ID, user ID optional
  code: |-
    initData.readyEventEnabled = true;
    initData.readyEventName = 'heap_ready';
    initData.readyEventUserId = true;

    runCode(initData);

    assertThat(dataLayer).isEqualTo([{event: 'heap_ready', heap_session_id: 'sess-1', heap_user_id: 'user-1'}]);
- name: Invalid input is skipped and fails tag
  code: |-
    runCode(initData);
    runCode({identityEnabled: true, identityAction: 'identify', identity: '', trackEnabled: true,
      trackName: 'Ok', trackProperties: []});

    assertThat(heapCalls.slice(1)).isEqualTo([['track', 'Ok']]);
    assertApi('gtmOnFailure').wasCalled();
- name: GCM without consent does not load, consent granted later loads
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.trackEnabled = true;
    initData.trackName = 'Before consent';
    initData.trackProperties = [];
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    assertThat(injected).isEqualTo([]);

    listener('analytics_storage', true);
    assertThat(heapCalls).isEqualTo([['init', '699919116', {shouldFetchServerConfig: false}, {sdk: 'x'}]]);
- name: Manual consent false does not load
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'false';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
- name: Revoked consent stops tracking and drops actions
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    listener('analytics_storage', false);
    runCode({trackEnabled: true, trackName: 'Later', trackProperties: []});
    listener('analytics_storage', true);

    assertThat(heapCalls.slice(1)).isEqualTo([['stopTracking', true]]);
- name: Consent revoked while loading skips init and queued actions
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.trackEnabled = true;
    initData.trackName = 'Queued';
    initData.trackProperties = [];
    let listener;
    let finishLoad;
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = function () {
        simulateHeap();
        onSuccess();
      };
    });

    runCode(initData);
    listener('analytics_storage', false);
    finishLoad();

    assertThat(heapCalls).isEqualTo([]);
- name: Heap loaded by other code is used directly
  code: |-
    simulateRealHeap();

    runCode({initEnabled: true, envId: '699919116', region: 'eu', consentMode: 'none', trackEnabled: true,
      trackName: 'Direct', trackProperties: []});

    assertThat(injected).isEqualTo([]);
    assertThat(heapCalls).isEqualTo([['track', 'Direct']]);
setup: |-
  // templateStorage is shared per page; every scenario starts without state
  const templateStorage = require('templateStorage');
  templateStorage.clear();
  const getType = require('getType');

  let win = {};
  let dataLayer = [];
  let injected = [];
  let heapCalls = [];

  const initData = {
    initEnabled: true,
    envId: '699919116',
    region: 'eu',
    consentMode: 'none',
    stopOnRevoke: true,
    metadataStorage: 'cookies',
    eventPropertiesStorage: 'cookies',
    readyEventEnabled: false
  };

  const METHODS = ['init', 'track', 'identify', 'resetIdentity', 'addUserProperties', 'addAccountProperties',
    'addEventProperties', 'removeEventProperty', 'clearEventProperties', 'addPageviewProperties',
    'removePageviewProperty', 'clearPageviewProperties', 'trackPageview', 'stopTracking', 'getSessionId',
    'getUserId'];

  // Replaces window.heap with an API object, as heap.js does.
  const simulateRealHeap = function () {
    const api = {};
    METHODS.forEach(function (m) {
      api[m] = function () {};
    });
    win.heap = api;
  };

  // Mimics heap_config.js and heap.js: init via stub, then init entry first, other entries after it.
  const simulateHeap = function () {
    win.heap.init(win.heap.envId, win.heap.clientConfig, {sdk: 'x'});
    simulateRealHeap();
    const queue = win.heapReadyCb || [];
    win.heapReadyCb = [];
    queue.forEach(function (entry) {
      if (entry.name === 'init') entry.fn();
    });
    queue.forEach(function (entry) {
      if (entry.name !== 'init') entry.fn();
    });
  };

  mock('setInWindow', function (path, value, override) {
    if (!override && win[path] !== undefined) return false;
    win[path] = value;
    return true;
  });

  mock('copyFromWindow', function (path) {
    const parts = path.split('.');
    let obj = win;
    for (let i = 0; i < parts.length; i++) {
      if (obj === undefined || obj === null) return undefined;
      obj = obj[parts[i]];
    }
    return obj;
  });

  mock('callInWindow', function (path, a, b, c) {
    const method = path.split('.')[1];
    if (method === 'getSessionId') return 'sess-1';
    if (method === 'getUserId') return 'user-1';
    const call = [method];
    if (a !== undefined) call.push(a);
    if (b !== undefined) call.push(b);
    if (c !== undefined) call.push(c);
    heapCalls.push(call);
  });

  mock('createQueue', function (name) {
    if (name === 'dataLayer') {
      return function (obj) {
        dataLayer.push(obj);
      };
    }
    return function (obj) {
      if (!win[name]) win[name] = [];
      win[name].push(obj);
    };
  });

  mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
    injected.push(url);
    simulateHeap();
    onSuccess();
  });


___NOTES___

Created on 07.12.2026, 23:04:30


