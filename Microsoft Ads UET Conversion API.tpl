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
  "displayName": "Microsoft Ads UET Conversion API",
  "brand": {
    "id": "brand_dummy",
    "displayName": ""
  },
  "description": "",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "inheritEventName",
    "displayName": "Event Name Setup Method",
    "selectItems": [
      {
        "value": "inherit",
        "displayValue": "Inherit from client"
      },
      {
        "value": "override",
        "displayValue": "Override"
      }
    ],
    "simpleValueType": true,
    "subParams": [
      {
        "type": "RADIO",
        "name": "eventName",
        "displayName": "Event Type",
        "radioItems": [
          {
            "value": "pageLoad",
            "displayValue": "Page Load"
          },
          {
            "value": "custom",
            "displayValue": "Custom"
          }
        ],
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "inheritEventName",
            "paramValue": "override",
            "type": "EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "tagId",
    "displayName": "tagId",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "accessToken",
    "displayName": "accessToken",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "customerId",
    "displayName": "customerId",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ],
    "help": "Microsoft assigned customer id in the format BACID_\u003cCID\u003e"
  },
  {
    "type": "CHECKBOX",
    "name": "sendPixelRequest",
    "checkboxText": "Send pixel request",
    "simpleValueType": true
  },
  {
    "type": "GROUP",
    "name": "serverEventDataListGroup",
    "displayName": "Server Event Data Override",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SIMPLE_TABLE",
        "name": "serverEventDataList",
        "displayName": "Add property",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Property Name",
            "name": "name",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "eventId",
                "displayValue": "eventId"
              },
              {
                "value": "eventName",
                "displayValue": "eventName"
              },
              {
                "value": "pageLoadId",
                "displayValue": "eventSourceUrl"
              },
              {
                "value": "referrerUrl",
                "displayValue": "referrerUrl"
              },
              {
                "value": "pageTitle",
                "displayValue": "pageTitle"
              },
              {
                "value": "keywords",
                "displayValue": "keywords"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Property Value",
            "name": "value",
            "type": "TEXT"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "userDataListGroup",
    "displayName": "User Data",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SIMPLE_TABLE",
        "name": "userDataList",
        "displayName": "Add property",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Property Name",
            "name": "name",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "clientUserAgent",
                "displayValue": "clientUserAgent"
              },
              {
                "value": "anonymousId",
                "displayValue": "anonymousId"
              },
              {
                "value": "externalId",
                "displayValue": "externalId"
              },
              {
                "value": "em",
                "displayValue": "em"
              },
              {
                "value": "ph",
                "displayValue": "ph"
              },
              {
                "value": "clientIpAddress",
                "displayValue": "clientIpAddress"
              },
              {
                "value": "msclkid",
                "displayValue": "msclkid"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Property Value",
            "name": "value",
            "type": "TEXT"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "customDataListGroup",
    "displayName": "Custom Data",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SIMPLE_TABLE",
        "name": "customDataList",
        "displayName": "Add property",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Property Name",
            "name": "name",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "eventCategory",
                "displayValue": "Event Category"
              },
              {
                "value": "eventLabel",
                "displayValue": "Event Label"
              },
              {
                "value": "eventValue",
                "displayValue": "Event Value"
              },
              {
                "value": "searchTerm",
                "displayValue": "Search Term"
              },
              {
                "value": "transactionId",
                "displayValue": "Transaction ID"
              },
              {
                "value": "value",
                "displayValue": "Value"
              },
              {
                "value": "currency",
                "displayValue": "Currency"
              },
              {
                "value": "items",
                "displayValue": "Items"
              },
              {
                "value": "itemsIds",
                "displayValue": "Item IDs"
              },
              {
                "value": "pageType",
                "displayValue": "Page Type"
              },
              {
                "value": "ecommTotalValue",
                "displayValue": "E-commerce Total Value"
              },
              {
                "value": "ecommCategory",
                "displayValue": "E-commerce Category"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Property Value",
            "name": "value",
            "type": "TEXT"
          }
        ]
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const getAllEventData = require('getAllEventData');
const sendHttpRequest = require('sendHttpRequest');
const getRequestHeader = require('getRequestHeader');
const JSON = require('JSON');
const sha256Sync = require('sha256Sync');
const getTimestamp = require('getTimestamp');
const getCookieValues = require('getCookieValues');
const parseUrl = require('parseUrl');
const decodeUriComponent = require('decodeUriComponent');
const encodeUriComponent = require('encodeUriComponent');
const setCookie = require('setCookie');
const sendPixelFromBrowser = require('sendPixelFromBrowser');
const Math = require('Math');
const logToConsole = require('logToConsole');

const event = getAllEventData();

const endpoint = 'https://capi.uet.microsoft.com/v1/' + data.tagId + '/events';

const headers = {
  "Authorization": "Bearer " + data.accessToken,
  "Content-Type": "application/json",
  "Charset": "utf-8",
};

const eventType = getEventType();
const eventTime = Math.floor(getTimestamp() / 1000);
const msclkid = getMsclkid();

const postBody = {
  data: [{
    eventType: eventType,
    eventId: event.event_id,
    eventTime: event.event_time || eventTime,
    eventSourceUrl: event.page_location || getRequestHeader('referer'),
    referrerUrl: event.page_referrer,
    pageTitle: event.page_title,
    userData: {
      clientUserAgent: event.user_agent,
      anonymousId: event.client_id,
      externalId: event.user_id,
      clientIpAddress: event.ip_override,
      msclkid: msclkid
    },
    customData: {}
  }]
};

if (getEventType() === 'custom') {
  postBody.data[0].eventName = event.event_name;
  
  if (event.event_name === 'purchase') {
    postBody.data[0].customData.transactionId = event.transaction_id;
    postBody.data[0].customData.value = event.value;
    postBody.data[0].customData.currency = event.currency;
  }
  
  if (isEcommerceEvent(event.event_name)) {
    postBody.data[0].customData.itemIds = event.items.map(it => it.item_id);
    postBody.data[0].customData.items = event.items.map((it) => ({
      id: it.item_id,
      name: it.item_name,
      quantity: it.quantity,
      price: it.price
    }));
  }
}

// Override data with configuration
if (data.serverEventDataList) {
  data.serverEventDataList.forEach(d => {
    postBody.data[0][d.name] = d.value;
  });
}

if (data.userDataList) {
  data.userDataList.forEach(d => {
    postBody.data[0].userData[d.name] = d.value;
  });
}

if (data.customDataList) {
  data.customDataList.forEach(d => {
    postBody.data[0].customData[d.name] = d.value;
  });
}

// Hash user data
if (postBody.data[0].userData.em) {
  postBody.data[0].userData.em = hashData(postBody.data[0].userData.em);
}
if (postBody.data[0].userData.ph) {
  postBody.data[0].userData.ph = hashData(postBody.data[0].userData.ph);
}

logToConsole(postBody);

// POST request
sendHttpRequest(endpoint, {
  headers: headers,
  method: 'POST',
}, JSON.stringify(postBody)).then((result) => {
  if (result.statusCode >= 200 && result.statusCode < 300) {
    if (!getCookieValues('_uetmsclkid')[0]) {
      setCookie('_uetmsclkid', msclkid, {
        domain: 'auto',
        path: '/',
        samesite: 'Lax',
        secure: true,
        'max-age': 7776000, // change
        HttpOnly: false
      });
    }
    
    if (!!data.sendPixelRequest) {
      let urlParams = [
        ['vid', postBody.data[0].userData.anonymousId],
        ['Red3', 'BACID_' + data.customerId]
      ];
      
      if (postBody.data[0].userData.externalId) {
        urlParams.push(['uid', postBody.data[0].userData.externalId]);
      }
      
      let params = urlParams.filter((v) => v[1]).map((v) => v[0] + '=' + encodeUriComponent(v[1].toString())).join('&');
      
      sendPixelFromBrowser('https://c.bing.com/c.gif?' + params);
    }
    
    data.gtmOnSuccess();
  } else {
    data.gtmOnFailure();
  }
});

function getEventType() {
  if (data.inheritEventName === 'override') {
    return data.eventName;
  }

  return event.event_name === 'page_view' ? 'pageLoad' : 'custom';
}

function getMsclkid() {
  let msclkid = '';
  msclkid = getCookieValues('_uetmsclkid')[0] || event.msclkid;

  if (!msclkid) {
    const url = getRequestHeader('referer');

    if (url) {
      const urlParsed = parseUrl(url);
      var searchParams = urlParsed && urlParsed.searchParams;
      var raw = searchParams && searchParams.msclkid;

      if (raw) {
        msclkid = decodeUriComponent(raw);
      }
    }
  }
  
  return msclkid;
}

function isEcommerceEvent(event) {
  const ecommerceEvent = [
    "add_payment_info",
    "add_shipping_info",
    "add_to_cart",
    "add_to_wishlist",
    "begin_checkout",
    "purchase",
    "remove_from_cart",
    "select_item",
    "view_cart",
    "view_item",
    "view_item_list",
    "view_promotion"
  ];

  return ecommerceEvent.indexOf(event) !== -1;
}

function isAlreadyHashed(input){
  return input && (input.toString().match('^[A-Fa-f0-9]{64}$') != null);
}

function hashData(input){
  if(input == null || isAlreadyHashed(input)){
    return input;
  }

  return sha256Sync(input.toString().trim().toLowerCase(), {outputEncoding: 'hex'});
}


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "eventDataAccess",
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
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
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
        "publicId": "read_request",
        "versionId": "1"
      },
      "param": [
        {
          "key": "requestAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        },
        {
          "key": "headerAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        },
        {
          "key": "queryParameterAccess",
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
        "publicId": "set_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedCookies",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "name"
                  },
                  {
                    "type": 1,
                    "string": "domain"
                  },
                  {
                    "type": 1,
                    "string": "path"
                  },
                  {
                    "type": 1,
                    "string": "secure"
                  },
                  {
                    "type": 1,
                    "string": "session"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "_uetmsclkid"
                  },
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "any"
                  },
                  {
                    "type": 1,
                    "string": "any"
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
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "all"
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
        "publicId": "send_pixel_from_browser",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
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
  }
]


___TESTS___

scenarios: []


___NOTES___

Created on 18/11/2025 14:37:48


