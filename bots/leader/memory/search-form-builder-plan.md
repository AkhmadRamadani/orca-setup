# Plan: search form builder (Go in-memory scoring, per-tenant TTL cache)

Decided by owner (item 80): form level only (name/code/category/description); relevance ordering when q is set; ListDefinitions only; no pg_trgm (not allowed in all envs); Go in-memory scoring on per-tenant TTL cache.

Repo: monorepo_stellar, apps/hcms_api/internal/modules/formbuilder (Repository.ListDefinitions currently ILIKE on name + description).

## Steps
1. Golden test set first: q -> expected top results (typo "tgl lahir"/"Tanggal Lahir", abbreviations "no hp", prefix, single word, wildcard chars, archived vs active, empty/short q). Measure top-1/top-3 before tuning.
2. search package in formbuilder: normalize q (trim, lowercase, collapse spaces, max 100 chars; <2 chars -> prefix only), tokenize, stopwords, small abbreviation/synonym map (tgl->tanggal, no->nomor, hp->telepon...), score = weighted per field (name > code > category > description), prefix match, edit-distance typo tolerance on tokens >= 4 chars, threshold tuned by golden set. Deterministic tiebreak: score desc, categoryOrder, name, id.
3. Per-tenant cache (key tenant_id + archived/status scope): load definition rows (id, code, name, category, description, status) with one query, TTL 30-60s, singleflight to avoid stampede, bounded size, invalidated on create/update/archive/publish of a definition in the same process (TTL covers other instances).
4. ListDefinitions: with q -> filter/score from cache, then apply category/status/archived, LIMIT/offset; without q -> existing SQL path and order unchanged. Keep response contract non-breaking; category counts computed separately (not per keystroke).
5. Tests: tenant isolation (A never sees B, incl. archived), cache expiry/invalidations, no-q ordering unchanged, perf benchmark p95 < 50 ms on synthetic 10k forms per tenant.
6. Frontend (separate small change): debounce 250-300 ms, min chars, cancel stale requests.

## Open
- Real forms per tenant unknown (assume hundreds to low thousands).
- Multi-instance cache staleness up to TTL: acceptable?
