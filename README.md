# Plan Kita

## Setup

- `bin/setup`

## Development

- `bin/dev`

## Turbo Native

- WebView requests can set `X-Turbo-Native: 1` (or any value) to hide the web nav; requests with a User-Agent containing `Turbo Native` also hide it.
- Android should send `X-Turbo-Native: 1` on all in-app web requests.

## Quality checks

- `bin/test`
- `bin/lint`
- `bin/security`
- `bin/ci`
