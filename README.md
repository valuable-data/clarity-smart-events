# Microsoft Clarity - Smart Events

A Google Tag Manager (GTM) Community Template tag that sends a custom
[Smart Event](https://learn.microsoft.com/en-us/clarity/setup-and-installation/clarity-api#smart-events)
to Microsoft Clarity via `window.clarity('event', eventName)`.

Use it to track key user actions — signups, purchases, form submissions, etc. —
directly from GTM without adding custom HTML tags.

## What it does

The tag calls the Clarity JavaScript API (`clarity('event', eventName)`) with
the event name you configure. If the `window.clarity` function is not present
on the page (e.g. the Clarity snippet hasn't loaded yet), the tag fails and
logs a message to the console in debug/preview mode.

## Prerequisites

- The [Microsoft Clarity](https://clarity.microsoft.com/) tracking snippet
  must already be installed on the page (e.g. via a separate GTM tag) before
  this tag fires.

## Fields

| Field | Type | Description |
|---|---|---|
| Event Name | Text | The name of the Smart Event to send to Clarity. |

## Permissions requested

- **Logs to console** — only used in debug/preview mode to report when
  `window.clarity` is missing.
- **Access global variables** — required to call `window.clarity` from the
  sandboxed JavaScript.

## Installation

1. In GTM, go to **Templates > Search Gallery** and search for
   "Microsoft Clarity - Smart Events", or
2. Import `template.tpl` manually via **Templates > New > Import**.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
