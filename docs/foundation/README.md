# Empathy repository foundation

Empathy owns the smallest coherent golden repository baseline and the
composition of selectable capability profiles. It does not own Holon's
materialization engine or the reusable implementations selected by those
profiles.

## Contract surfaces

- `foundation/catalog.json` inventories canonical repository artifacts,
  optional surfaces, profile-specific overlays, ownership, safe overrides, and
  generated outputs.
- `foundation/empathy.manifest.json` is the golden-consumer selection and
  repository-owned configuration.
- `schemas/repository-foundation-catalog.v1.schema.json` and
  `schemas/repository-foundation-manifest.v1.schema.json` define the authoring
  contracts.
- `docs/foundation/INVENTORY.md` is the deterministic human-readable
  inventory.
- `foundation/contracts/empathy.repository-contract.toml` is the canonical,
  offline EgoLint presence/ownership projection.
- `foundation/contracts/empathy.gitignore-plan.json` is a deterministic proposal
  with source and output hashes, not active-root adoption evidence.

## Editor settings

The [EditorConfig baseline and Filament pilot](editorconfig/README.md) record
effective settings, local override preservation, formatter boundaries and
the whitespace review required before adoption.

## Gitignore composition and golden adoption

The [layered gitignore contract](gitignore/README.md) registers the universal
baseline and a Rust overlay in foundation `1.1.0`. The manifest explicitly
selects project roots, overlays, and repository-owned local additions. Planning
checks source hashes and emits JSON; Holon retains filesystem materialization
ownership. The [root migration](gitignore/MIGRATION-03.md) adds golden-consumer
proof in part 3 of
[issue #82](https://github.com/egohygiene/empathy/issues/82).
Empathy's active root now equals its generated plan; Filament adoption remains
subsequent work. Existing nested policies are measured separately, so this does
not claim whole-repository ignore-content conformance.

The prior authoring schema `1.1.0` used the existing v1 schema filenames.
Foundation catalog `2.0.0` changed the required-file baseline without changing
the JSON shape. Catalog `2.1.0` adds the optional local-CI composition below.
Catalog version and schema version therefore have separate constants;
the current manifest and EgoLint projection now identify foundation `3.0.0` and schema `1.2.0`.
The resolver requires an exact foundation match. Existing consumers keep their
pinned input and resolver until explicitly upgraded. The selected Holon contract
stays at `1.0.0`.

## Optional local CI

The `local-ci` execution profile selects `.actrc`, `config/local-ci.json`,
the immutable Realm source pin, a thin Empathy adapter, and the local-only
workflow fixture. Empathy's golden manifest selects it explicitly. It requires
only `universal`; it does not imply the holistic quality profile is qualified.

Consumers that do not select it have no foundation requirement for these files,
act, Docker or a Realm checkout. They can keep their existing native validation
commands. The selected profile makes act a development prerequisite, not a
runtime dependency. The [consumer guide](../integrations/LOCAL_CI.md) defines
the reviewed configuration boundary, reproduction commands and honest coverage
limits. This additive catalog release retains schema `1.1.0`; existing consumers
keep their exact pinned foundation until a reviewed upgrade.

## Required mailmap and explicit identity selection

Foundation `3.0.0` adds a required repository-owned `.mailmap`. This is a
breaking presence-baseline addition; schema `1.2.0` adds explicit consumer-owned
identity inputs and reviewable mailmap plans. The portable template contains no
personal mappings. Existing consumers retain their old immutable input until
reviewed adoption. The [mailmap contract](mailmap/README.md) separates presence,
Git behavior, approved identity evidence and later pilot/fleet adoption.

## Required Dependabot configuration

Foundation `2.0.0` requires `.github/dependabot.yml` in the universal baseline,
including repositories that do not select `risk-hardened`. The file remains
repository-owned: configure the ecosystems, directories, schedule, grouping,
and other supported options that the repository actually needs. Empathy's
existing GitHub Actions and Python configuration remains its own consumer
configuration.

This is a breaking baseline change for universal consumers that previously
omitted the file. To adopt it, add or review the repository's configuration and
then update its immutable foundation input and manifest reference together.
Other `risk-hardened` artifacts retain their profile applicability.

The foundation workspace check establishes file presence; it does not prove
Dependabot YAML correctness, complete ecosystem coverage, enabled GitHub
settings, or successful update execution. Reusable validation and reviewed
fleet adoption retain their existing owners. Auto-merge is a separate policy.

## Composition boundary

Foundation `2.0.0` also requires `.github/copilot-instructions.md` for every
consumer, independently of the `agent-context` profile. Its content remains
repository-owned. The existing profile still selects `AGENTS.md` and generated
ecosystem context; this presence requirement does not change their applicability
or automatically install skills. Shared agent guidance and compatibility
reconciliation remain tracked in
[Hygiene #64](https://github.com/egohygiene/hygiene/issues/64).

Profiles vary independently across core, governance, quality, risk, release,
publication, agent, language, and repository-class dimensions. Profile
dependencies resolve transitively in stable order. Conflicts, unknown profiles,
duplicate paths, generated artifacts without markers, unsafe paths, and
attempts to preserve generated content fail closed.

The dependency-free resolver checks the authoring shape and cross-field rules
before rendering. Repository paths use forward slashes with no empty, dot, or
parent components. Quotes, spaces, and Unicode are preserved in the EgoLint
TOML projection. This hardening leaves the catalog and schema versions
unchanged and preserves the checked-in golden projections.

An override may only mark a selected non-generated artifact as `preserve`.
That retains repository ownership without changing the universal path or
weakening the existence requirement. Generated paths remain owned by their
source contract and cannot be silently overridden.

## Idempotence

Empathy proves composition idempotence rather than implementing Holon's
filesystem mutation engine. Identical catalog and manifest inputs resolve to
byte-identical JSON and EgoLint TOML. Re-resolving the checked-in Empathy
manifest produces no diff. Holon may later consume this released catalog when
planning and materializing repositories; Pace may propose reviewed upgrades.
The EgoLint projection still describes paths, ownership, executable flags, and
markers; its version bump does not introduce ignore-content conformance.

## Validation

Hygiene-owned generated context is validated by its pinned generator and
marker contract; consumer formatting tools do not rewrite that canonical
projection.

```bash
python3 tools/foundation.py validate-catalog
python3 tools/foundation.py validate-manifest \
  --manifest "foundation/empathy.manifest.json"
python3 tools/foundation.py check-inventory \
  --output "docs/foundation/INVENTORY.md"
python3 tools/foundation.py check-gitignore-plan \
  --manifest "foundation/empathy.manifest.json" \
  --source-root "." \
  --output "foundation/contracts/empathy.gitignore-plan.json"
python3 tools/foundation.py check-contract \
  --manifest "foundation/empathy.manifest.json" \
  --source-revision "<40-character-empathy-commit>" \
  --output "foundation/contracts/empathy.repository-contract.toml"
```

See the [proposed offline EditorConfig replay](ofs/README.md) for a bounded consumer experiment and its execution blockers.
