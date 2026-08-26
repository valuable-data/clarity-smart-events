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
  "displayName": "Microsoft Clarity - Smart Events",
  "brand": {
    "id": "valuable-data",
    "displayName": "valuable-data"
  },
  "description": "Sends a custom Smart Event to Microsoft Clarity via window.clarity(\u0027event\u0027, eventName). Track key user actions like signups, purchases, or form submissions directly from GTM.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "eventName",
    "displayName": "Event Name",
    "simpleValueType": true,
    "alwaysInSummary": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const getType = require('getType');
const logToConsole = require('logToConsole');

const eventName = data.eventName;

// Check that the Clarity base script has loaded and exposed window.clarity
if (getType(copyFromWindow('clarity')) !== 'function') {
  logToConsole('Clarity function (window.clarity) was not found. Make sure the Clarity base tag fires first.');
  data.gtmOnFailure();
} else {
  // Send the custom event to Clarity
  callInWindow('clarity', 'event', eventName);
  data.gtmOnSuccess();
}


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
                    "string": "clarity"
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
  }
]


___TESTS___

scenarios:
- name: Sends the event to Clarity when clarity is available
  code: |-
    const mockData = {
      eventName: 'newsletterSignup'
    };

    // Simulate a loaded Clarity base script
    mock('copyFromWindow', function(key) {
      if (key === 'clarity') {
        return function() {};
      }
    });

    mock('callInWindow', function() {});

    runCode(mockData);

    assertApi('callInWindow').wasCalledWith('clarity', 'event', 'newsletterSignup');
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Fails when clarity is not available
  code: |-
    const mockData = {
      eventName: 'newsletterSignup'
    };

    // Simulate a page where the Clarity base script has not loaded
    mock('copyFromWindow', function(key) {
      return undefined;
    });

    mock('callInWindow', function() {});

    runCode(mockData);

    assertApi('callInWindow').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
setup: ''


___NOTES___

Created on 26.8.2026, 15:57:55


