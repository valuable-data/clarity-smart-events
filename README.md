# Microsoft Clarity - Smart Events

A Google Tag Manager (GTM) Community Template tag that sends a custom
[Smart Event](https://learn.microsoft.com/en-us/clarity/setup-and-installation/clarity-api#smart-events)
to Microsoft Clarity via `window.clarity('event', eventName)`.

Use it to track key user actions — signups, purchases, form submissions, etc. —
directly from GTM without adding custom HTML tags.

## What it does

The tag calls the Clarity JavaScript API (`clarity('event', eventName)`) with
the event name you configure. If the Clarity base script hasn't loaded yet,
the tag creates the same command queue as the official Clarity snippet
(`window.clarity.q`) and queues the event there — Clarity picks it up and
processes it as soon as its script loads. Events fired before Clarity is
ready are therefore not lost.

## Prerequisites

- The [Microsoft Clarity](https://clarity.microsoft.com/) tracking snippet
  must be installed on the page (e.g. via a separate GTM tag). Firing order
  doesn't matter — events fired before the snippet loads are queued — but if
  Clarity never loads on the page, queued events are never sent.

## Fields

| Field | Type | Description |
|---|---|---|
| Event Name | Text | The name of the Smart Event to send to Clarity. |

## Permissions requested

- **Access global variables** — required to call `window.clarity` and, if the
  Clarity base script hasn't loaded yet, to create the `window.clarity` stub
  and its command queue `window.clarity.q` from the sandboxed JavaScript.

## Installation

1. In GTM, go to **Templates > Search Gallery** and search for
   "Microsoft Clarity - Smart Events", or
2. Import `template.tpl` manually via **Templates > New > Import**.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
