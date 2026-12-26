# Empathy EditorConfig replay plan

[Issue #167](https://github.com/egohygiene/empathy/issues/167) · 2026-12-26
· **Defer execution**. The fixtures below are intentionally incomplete as
a runnable tree. They describe a comparison and have no activation hook.

## Freeze one task

Give both arms [this brief](benchmarks/editorconfig/tasks/baseline.yaml),
derived from [#166](https://github.com/egohygiene/empathy/issues/166).
Do not expose subsequent commits or solution files to either worker.
Use one isolated Empathy checkout per arm at
`eddf48201673b660955c9dd621f464caf0680cb4`, and an offline read-only
Filament object store at `c3eb64b8087face7504e7571dc8396c19525649f`.
The latter is verifier input only. Hold back the [historical result](https://github.com/egohygiene/empathy/commit/fcd78489466c86f23a81d3c64696dbeb9b20ef4f)
and the [original pilot](../editorconfig/README.md) for the independent reviewer.

Pin [OFS v0.1](https://github.com/warpdotdev/open-factory-spec/blob/a2e08ab586c0c962b19a74cec89781c8bd6f88fa/SPEC.md).
Use [Aether's worker](https://github.com/egohygiene/aether/blob/60af9675ff62bbdc747231414fadfd2fe4b8fe92/docs/research/ofs/workers/checkpoint/worker.md) as
`workers/checkpoint/worker.md` in an isolated review tree alongside
[factory.yaml](factory.yaml) and the [suite](benchmarks/editorconfig/suite.yaml).
Check each SHA-256 before use.

| File | SHA-256 |
| --- | --- |
| worker.md | `a0604820f924832620140e00d1f1b0eceb1f5d329430fd78a01f905e4ca83c9e` |
| factory.yaml | `259abf4cd757ceba76af888203cad424b8aea77c5cf64d47d6bf893566b17e36` |
| suite.yaml | `b046fced64adafc69362804629cd48fae44225e584073308c40e42bd1df55621` |
| tasks/baseline.yaml | `71b67b82d9e2106f90f592432f6264965e75ce7ed553089cdb6e3de5f31b5784` |

## Stage review

One foreman runs the four stages inline. Transitions only describe ordering.
An external supervisor must block advancement on failure, enforce privileges
and preserve an immutable receipt for the reviewer.

| Stage | Supported local action | Missing capability or owner |
| --- | --- | --- |
| assess | Verify pins with `git rev-parse HEAD`, `git status --porcelain`, `git cat-file -t` and `sha256sum`. Run the three foundation checks below before editing | [Realm](https://github.com/egohygiene/realm) must supply an identified offline environment. Empathy must freeze reviewed inputs |
| implement | Allow only `docs/foundation/README.md`, `docs/foundation/editorconfig/README.md` and `docs/foundation/editorconfig/pilot.sh` | [Aether #146](https://github.com/egohygiene/aether/issues/146) must resolve the worker and skill closure. The linked stub cannot perform implementation |
| check | Compare staged, unstaged and untracked paths, then run the commands below in a disposable checkout. Independently repeat the assertions against trusted input | [Relay](https://github.com/egohygiene/relay) must enforce the allowlist, no egress, command outcomes, timeouts and capture. [EgoLint](https://github.com/egohygiene/egolint) owns lint semantics |
| handoff | Inspect `git diff --cached --check`, `git diff --cached --binary` and the evidence after staging only reviewed files | Empathy reviewer records accept, revise or reject against a diff digest. Runtime gate, authenticated resume and publication are unverified. An end edge cannot approve a merge |

## Rehearsal and checks

Run at the repository root with Linux, Git 2.52.0, Python 3.12.14, Node
24.21.0, EditorConfig Python Core 0.17.1 and Prettier 3.6.2. Preload the
two Git objects and dependencies. Set `FILAMENT` to the clean read-only
checkout. The contract's source revision is a separate input from task HEAD.

```sh
set -eu
python3 tools/foundation.py validate-catalog
python3 tools/foundation.py verify-workspace --manifest foundation/empathy.manifest.json
python3 tools/foundation.py check-contract \
  --manifest foundation/empathy.manifest.json \
  --source-revision 8b35788abaee32a7649dadc56ec2634e5c81ce10 \
  --output foundation/contracts/empathy.repository-contract.toml
# Only after reviewing the proposed script in an isolated checkout
bash docs/foundation/editorconfig/pilot.sh "$FILAMENT"
```

The first three checks passed on archives of both frozen revisions. They
confirmed 13 profiles, 36 artifacts, the golden workspace and the current
generated EgoLint contract. The script is absent at the start. The historical
script passed against the pinned inputs, including 23 LF index entries and
formatter controls. Six files still differed under formatting. Preserve those
diagnostics without rewriting Filament. This was a rehearsal of existing checks.
Full holistic lint, Windows and editor canaries remain outside that evidence.

Decoded fixture mappings passed the corresponding upstream Draft 2020-12
schemas (worker frontmatter, factory, benchmark suite and task) with local
common references and duplicate-key rejection. Unknown fields failed. One
foreman, repository binding, task file and stage reachability were checked
separately. A bad worker reference passed isolated schema validation but
failed tree validation. No execution, judge score or human approval followed.

## Comparison and stop conditions

Use the ordinary consumer workflow as control. Candidate adds the generated
worker and this blueprint. Keep role, selected sources, model revision, harness
build, settings, environment image, tool grants, inputs and reviewer rubric
identical. `unbound-replay-model` is a sentinel. Neither a compatible runtime
nor an exact model/harness has been selected. Block both arms until a reviewed
replacement and its digest are recorded. [Hygiene #137](https://github.com/egohygiene/hygiene/issues/137)
coordinates compatibility. No secret, hosted job or billable run is authorized.

Allow one attempt per arm in recorded random order, 20 minutes each, zero
hosted spend, no network and no retries. Stop on scope escape, missing pin,
failed preflight, new check failure, untrusted command, timeout or unexpected
cost. On interruption quarantine the diff and logs, discard the checkout and
require a newly selected run. Never resume past an unverified gate.

Retain a private redacted 30-day packet with input and runtime digests, order,
timestamps, exact diff, actual exit codes, omissions, log digests, review
disposition, corrections and elapsed time. Record unavailable cost or judge
results explicitly. Give [Observatory](https://github.com/egohygiene/observatory)
only separately permitted public task ID, aggregate durations and check counts.
Keep prompts, paths, credentials and reviewer identities private.

Advance only if both arms meet every hard check, the candidate has no extra
corrections and the reviewer finds the handoff at least as usable. One pair
cannot establish general improvement. The smallest next checkpoint is an
offline, no-model dry run that denies a fourth path, stops on a failed command
and refuses stale gate responses. Require a separate decision before any trial.
