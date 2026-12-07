# Heap (unofficial) – GTM Tag Template

An **unofficial** Google Tag Manager tag template for [Heap](https://www.heap.io/) product analytics
(heap.js 5). It replaces Custom HTML snippets:

- **Initialization** – loads Heap from EU or US data center with optional consent check, capture and storage
  options
- **Events to dataLayer** – ready event with Heap session ID
- **Actions** – identify, user / account / event / pageview properties, virtual pageviews and events via the
  [Heap JavaScript API](https://developers.heap.io/docs/api-reference)

Companion for server-side GTM: [Heap (unofficial) – Server-side](https://github.com/mbaersch/heap-tag-server).
Sends events in the same user and session as heap.js, identifies users or adds user and account properties
from the server.

This template is not affiliated with or supported by Heap.

![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-submitted-orange) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/heap-tag) ![License](https://img.shields.io/github/license/mbaersch/heap-tag)

## Setup

1. Import `template.tpl` in GTM under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create an **init tag**: check *Initialize Heap*, enter environment ID (number in `heap.load("...")` of your
   snippet), select data center (`cdn.eu.heap-api.com` or `cdn.us.heap-api.com` in your snippet) and fire it
   on *Initialization – All Pages*. Remove any Custom HTML tag that loads Heap.
3. Create **action tags** as needed, e.g. identify after login.

Init and actions can be combined in one tag. Firing an init tag again is safe: Heap is loaded only once per
page.

## How loading works

The official snippet creates `window.heap` as an array with stub methods. Sandboxed templates cannot copy
that, and heap.js 5 does not need it:

1. The template sets `window.heap = {envId, clientConfig, init}` and injects
   `https://cdn.<region>.heap-api.com/config/<envId>/heap_config.js`.
2. `heap_config.js` calls `window.heap.init(...)` and loads `heap.js`. The template's `init` queues this call
   in `window.heapReadyCb`.
3. `heap.js` replaces `window.heap` with the real API and runs the queue, `init` first.

Actions that fire while Heap is loading are queued in `window.heapReadyCb` as well.

## Initialization

| Field | Heap option |
|---|---|
| Environment ID, data center | config script URL |
| Do not capture element texts | `disableTextCapture` |
| No automatic pageviews on history changes | `disablePageviewAutocapture` |
| Do not autocapture clicks / submits / changes | `disableInteractionEvents` |
| Disable session replay | `disableSessionReplay` – session replay is not part of Free and Growth plans |
| Metadata / event properties storage | `metadataStorage`, `eventPropertiesStorage` (cookies or localStorage) |
| Secure / compressed cookies | `enableSecureCookies`, `compressCookies` |
| Clear event properties for new user | `clearEventPropertiesOnNewUser` |
| Cross-domain tracking | `supportedDomains` (comma separated) |
| Ingest server | `ingestServer` – own proxy |
| Trace logging | `logLevel: 'trace'` |

`shouldFetchServerConfig` is always `false`, as in the official snippet: the server config is part of
`heap_config.js`. Not offered: `customEvents` (Heap warns about performance) and `salesforceAura`.

### Consent

Heap has no consent API. The template therefore loads Heap **only with consent**:

| Consent check | Behavior |
|---|---|
| None | Heap is loaded. Use triggers or GTM's built-in consent checks to control the tag. |
| Google Consent Mode | Reads selected consent type (default `analytics_storage`). If consent is granted later on same page, a consent listener loads Heap. |
| Manual | A value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` count as granted. Fire the tag again after a consent decision to apply it. |

If consent is revoked, the template calls `heap.stopTracking(true)`: Heap stops sending data and deletes its
metadata, stored properties and cookies. `stopTracking` is part of heap.js but not documented. Actions of
this template that fire while consent is revoked are dropped. If consent is revoked while Heap is still
loading, Heap is not initialized at all. heap.js has no `startTracking()`, so if consent is granted again on
the same page, tracking resumes with the next page load. Can be switched off.

## Events to dataLayer

When enabled, the template registers a `heap.onReady` callback:

```js
{event: 'heap_ready', heap_session_id: '1530910666707708'}
```

Optionally with `heap_user_id`, Heap's pseudonymous user ID. The event name can be changed. Heap events
themselves are not mirrored to the dataLayer: that would require a transformer in Heap's event pipeline.

## Actions

Actions run in this order, independent of their order in the tag:

| # | Action | Heap API |
|---|---|---|
| 1 | Identify / reset identity | `heap.identify(identity)` / `heap.resetIdentity()` |
| 2 | Add user properties | `heap.addUserProperties({...})` |
| 3 | Add account properties | `heap.addAccountProperties({...})` – see below |
| 4 | Event properties | `heap.addEventProperties({...})`, `removeEventProperty(name)`, `clearEventProperties()` |
| 5 | Pageview properties | `heap.addPageviewProperties({...})`, `removePageviewProperty(name)`, `clearPageviewProperties()` |
| 6 | Track pageview | `heap.trackPageview({url, title, previous_page, properties})` |
| 7 | Track event | `heap.track(name, {...})` |

Property values from variables keep their type; Heap accepts strings, numbers and booleans.

`addAccountProperties` is listed in Heap's snippet but not part of the standard heap.js 5 SDK and not
documented. If the loaded SDK does not provide it, the template logs an error and skips the call.

While Heap is loading, actions are queued and run after Heap has initialized, so actions in the init tag
itself or in tags firing shortly after it need no tag sequencing. Actions without consent or before the init
tag has fired are dropped, not replayed after a later consent: if an action tag can fire before the init tag,
use tag sequencing (init tag as setup tag). If Heap was loaded in another way, the template calls its methods
directly; consent handling and ready event then do not apply.

## Debugging

All steps are written to the browser console in GTM preview mode, prefixed with `[Heap tag]`. Invalid input
(e.g. identify without identity) makes the tag report *Failed* in Tag Assistant. Option *Trace logging*
enables Heap's own console output.

## Permissions

| Permission | Scope |
|---|---|
| Injects scripts | `https://cdn.eu.heap-api.com/config/*`, `https://cdn.us.heap-api.com/config/*` |
| Accesses global variables | `dataLayer`, `heapReadyCb` (read/write/execute), `heap` (read/write), `heap.<method>` for every method used (read/execute) |
| Accesses consent state | read only, standard consent types |
| Accesses template storage | loading and consent state per page |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
