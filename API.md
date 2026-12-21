# `json_json5` API

Namespace: `json_json5`

## Public Functions

- `json5_diagnostic(rc: i64) -> const u8[:]` — Returns a human-readable error message for status code `rc`.
- `read_relaxed(src: const u8[:], limit: i64, out: u8[>..]&, path: u8[>..]&, offset: i64&) -> i64` — Parses JSON5 `src` (comments, single-quoted strings, unquoted keys, trailing commas) with nesting limit `limit`, appending normalized strict JSON to `out` on success (`rc == 0`).
- `to_json(src: const u8[:], limit: i64) -> u8[>..], i64` — Convenience wrapper returning `(strict_json, rc)`.
- `is_valid_json5(src: const u8[:], limit: i64) -> bool` — Returns `true` if `src` is valid JSON5 within `limit`.
- `has_json5_extensions(src: const u8[:]) -> bool` — Returns `true` if `src` uses JSON5-only syntax (comments, single quotes, trailing commas, or unquoted keys) outside double-quoted strings.
