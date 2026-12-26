# EditorConfig baseline 1.0.0 and Filament pilot

[Foundation 3.0.0](../../../foundation/catalog.json) requires the root file as `editorconfig`. This companion specifies its effective behavior. The catalog, adoption state and generated contracts stay unchanged. Empathy maintains the baseline. Filament chooses profiles, exceptions, local merge and timing. EgoLint owns language formatter policy.

## Effective settings

| Layer | Scope | Result |
| --- | --- | --- |
| Shared | All text | Stop at `root = true`. Use UTF-8, LF, four spaces, a final newline and trimmed trailing whitespace. Leave binary and generated content to its owner. |
| Shared exceptions | `*.bat`, `*.cmd`, `Makefile` | Check Windows scripts out as CRLF. Use literal tabs for Make recipes. |
| Markdown | `*.md` | Two spaces. Preserve deliberate trailing spaces for hard breaks. No editor line cap. Review prose wrapping separately. |
| Data and markup | CSS, GraphQL, HTML, JSON/JSONC, SCSS, YAML/YML | Two spaces, matching the selected Prettier overrides. |
| Language profiles | Bash, sh, Zsh, JS/JSX, TS/TSX | Baseline uses two spaces. Check shfmt flags before enabling shell formatting. The selected Prettier defaults JS/TS to four. Add a later four-space language block when adopting that formatter. Filament has none of these sources at this pin. |

The [EditorConfig resolution rules](https://spec.editorconfig.org/) apply property by property. Search from the file's directory up to the first root marker. Apply outer files first and later matching sections last. Keep a consumer's profile blocks after shared rules and repository exceptions last. A closer nested file can override individual keys or use `unset` to remove one. A nested root opts its subtree out of inheritance and needs an owner and rationale. Document each exception with its glob, owner, reason and formatter check. Never change global settings to solve one directory's problem.

Git's [attributes](../../../.gitattributes) control index normalization and checkout endings independently of editors. Check `git check-attr text eol -- FILE` and `git ls-files --eol` in the consumer. Review staged renormalization separately in a disposable copy. Check the actual language formatter and generated files before enabling save hooks. Resolve disagreements in the owning profile first.

## Pin and update

1. Record the Empathy commit, path, digest, profile blocks and local suffix separately. The [pilot baseline](https://github.com/egohygiene/empathy/blob/eddf48201673b660955c9dd621f464caf0680cb4/.editorconfig) has SHA-256 `7ee0ca9a762aa6522f9b9110f5e438cb7dd2923393f7a11ec8618f2c80fc16e6`. The same revision supplies Git attributes and the [vendored EgoLint Prettier config](../../../egolint/.config/lint/javascript/prettier.config.mjs).
2. On refresh, compare the consumer's current file with the pinned old baseline plus its saved blocks. Stop on any unexplained difference. Review a three-way merge before adopting unmanaged content. Preserve nested files byte for byte.
3. Replace just the shared prefix with the reviewed revision. Reattach the original blocks in order. Verify effective properties, rerun the update and require identical bytes. Keep a separate review for any formatting diff. Roll back by restoring the prior source selection and prefix.

## Reproduce the bounded pilot

Run from Empathy with both Git objects locally available. The [offline script](pilot.sh) extracts only [Filament c3eb64b](https://github.com/egohygiene/filament/tree/c3eb64b8087face7504e7571dc8396c19525649f) and the pinned Empathy files into temporary storage. It never edits either checkout.

```sh
bash docs/foundation/editorconfig/pilot.sh /path/to/filament
```

On Linux with Git 2.52.0, EditorConfig Python Core 0.17.1, Python 3.12.14, Node 24.21.0 and Prettier 3.6.2, the December 26, 2026 run found the following.

- Filament had neither root file. The initial Git EOL rule was unspecified. All 23 tracked files had LF in the index. Adding the pinned attributes to the isolated copy with `core.autocrlf=false` and renormalizing preserved the index tree.
- Ten effective-path checks passed, including real nested Markdown and JSON, synthetic Windows scripts and Makefile. The synthetic local three-space rule and nested six-space rule survived both updates. The two-space JSON and Markdown hard-break probes passed.
- Formatting all tracked Markdown and JSON to temporary output flagged `DECISIONS.md`, `META.md`, `METHODOLOGY.md`, `PERSONAL_MODEL.md`, `ROADMAP.md` and `foundation/contracts/filament.gitignore-plan.json`. Leave the generated plan with its producer. Review the five prose diffs separately with the consumer before adopting any reflow.

Filament still owns a consumer PR, native editor and Windows checkout checks, and any formatter adoption. No automatic rollout or fleet qualification follows from this pilot.
