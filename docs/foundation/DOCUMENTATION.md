# Empathy documentation compatibility pilot

Empathy selects the existing `legacy-root` compatibility path of Hygiene's
proposed documentation profile `1.0.0-alpha.1`, observed at immutable Hygiene
revision `e296539a8891ba75ebe3f9816fb7aec5c7c1fc21`. The
[owner policy](https://github.com/egohygiene/hygiene/blob/e296539a8891ba75ebe3f9816fb7aec5c7c1fc21/docs/ecosystem/REPOSITORY_DOCUMENTATION.md)
and its exact profile/helper digests remain proposed, observe only, with null
approval. This is an opt-in source compatibility pilot, not fleet enforcement,
policy ratification or publication evidence.

## Canonical sources and ownership

- The 18 existing root architecture documents keep their stable IDs, metadata,
  dependencies, content and filenames. [META](../../META.md) owns architecture
  navigation; [PURPOSE](../../PURPOSE.md) owns mission, scope and change admission.
  No competing MISSION document or duplicate nested corpus is introduced.
- [The documentation index](../README.md) answers common questions. The root
  [README](../../README.md) keeps its justified repository-specific detail and
  points to this index. There is no universal word limit.
- [AGENTS](../../AGENTS.md) is the shared repository-owned entry. Its local
  instructions and managed blocks remain in place. [CONTINUITY](../../CONTINUITY.md)
  stays a compact current handoff governed by Aether; Git and the tracker retain
  historical state. A regular [CLAUDE](../../CLAUDE.md) compatibility adapter
  imports only `@AGENTS.md`. It does not eagerly import architecture, install a
  provider or activate a hook.
- [The foundation catalog](../../foundation/catalog.json) remains version
  `3.0.0` with schema `1.2.0`. Its universal files and current selected profiles
  are unchanged. The existing `agent-context` selection already includes AGENTS;
  the proposed Hygiene continuity resolver independently requires AGENTS and
  CONTINUITY for this declared active standard repository. This observation
  does not silently add either file to every foundation consumer.
- [The documentation inventory](../../foundation/contracts/empathy.documentation-inventory.json)
  is repository-authored input to Hygiene's existing advisory reference. It
  declares a finite selected navigation surface, not every repository link or
  filesystem state. Its `as_of` is an explicit assessment date, not a freshness
  claim for each historical source. Generated foundation inventory, EgoLint
  contract, context, Identity outputs and immutable specialist pins keep their
  original owners and are unchanged.

## Durable material and temporary notes

Keep accepted architecture decisions and their history under the existing
decision surfaces. Put durable guides and integration procedures under their
established `docs/foundation/` or `docs/integrations/` owner. Retain useful dated
diagnostics and implementation reports under `docs/evidence/`, existing
`audits/` or `.audits/`, including exact source revisions, actual outcomes and
limitations. Keep original reports reopenable; an index is a projection.

Temporary agent scratch belongs outside versioned source. Promote useful
requirements, decisions and proof into their owning durable source before
discarding scratch. Neither README nor CONTINUITY is a transcript archive.
Archival retains original dates, source identity and links to current guidance;
it supplies no deletion or approval authority. Do not publish private notes.

Report a missing canonical destination, conflicting identity, stale handoff,
broken selected link or missing generated provenance to the repository owner
through a bounded issue/PR. Include the source, expected destination, actual
observation and proposed recovery; do not fabricate a command result or approval.

## Qualification and recovery

This pilot preserves the existing corpus and all inbound path compatibility;
there are no document moves, redirects or rewritten historical citations.
Aether's native architecture validator at
`dc8a16851f452763ef4f7fbe4bf057d4500b1921` discovers the same 18 root sources,
and owns metadata, graph, META inventory and document-link semantics. Hygiene's
existing schemas and advisory resolver own the finite declared inventory.
Empathy's foundation checks own the unchanged catalog and generated projections.
Source qualification is separate from hosted CI, publishing and human approval.
The [dated qualification receipt](../evidence/2026-12-06-documentation-pilot.json)
records the actual source checks and their limits.

Reproduce with independently acquired clean checkouts at the exact owner pins:

```bash
python3 "$AETHER_SOURCE/library/organization/specs/architecture/validate.py" \
  --repository . --require-complete-reference --format json
python3 "$HYGIENE_SOURCE/tools/documentation_layout.py" \
  foundation/contracts/empathy.documentation-inventory.json
python3 tools/foundation.py validate-catalog
python3 tools/foundation.py validate-manifest --manifest foundation/empathy.manifest.json
python3 tools/foundation.py verify-workspace --manifest foundation/empathy.manifest.json
```

`AETHER_SOURCE` and `HYGIENE_SOURCE` are explicit caller-selected owner
checkouts at the revisions above. No sibling source is vendored. Resolver exit
zero means advisory compatibility only; it supplies no passing native content,
human review or public-source authentication claim.

For recovery, revert only this pilot's index, inventory, shim and entry-point
additions through a reviewed change after checking for later edits. Preserve
subsequent local instructions and prose; refuse a blind inverse patch on
conflict. The corpus, accepted decisions, generated outputs and pins require no
rollback because this pilot never changes them. The continuity checkpoint is
refreshed from actual state rather than restored to stale operational prose.

Broader nested-layout migration and baseline applicability promotion remain
separate reviewed changes under
[Hygiene #64](https://github.com/egohygiene/hygiene/issues/64) and the
[repository-file walkthrough](https://github.com/egohygiene/.github/issues/32).
Holon owns materialization, EgoLint native validation, Relay evidence transport,
Observatory read models and Pace reviewed adoption. Screenpipe is excluded.
