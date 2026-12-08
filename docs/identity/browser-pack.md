# empathy browser identity pack

The existing approved public identity now has native browser exports. The existing web/PWA selection was already enabled; canonical source is unchanged.

The native manifest contains **26 selected outputs**, with 1 public master(s), 9 public downloads and six public web/PWA image downloads. The existing actual variants are retained; no light/dark artwork, wordmark or approval is inferred or invented. Generated assets remain projections of canonical `.identity/` source.

## Native files

- [Compiler manifest](../../assets/identity/.identity-manifest.json)
- [Public Brand Kit model](../../assets/identity/packages/renderer/brand-kit.view-model.json)
- [SVG favicon](../../assets/identity/web/favicon.svg), [32px PNG](../../assets/identity/web/favicon-32.png), [64px PNG](../../assets/identity/web/favicon-64.png)
- [192px icon](../../assets/identity/pwa/icon-192.png), [512px icon](../../assets/identity/pwa/icon-512.png), [maskable icon](../../assets/identity/pwa/icon-maskable-512.png)
- [Native PWA icon metadata](../../assets/identity/pwa/manifest-icons.json)
- [Exact local verification](browser-pack-verification.json)

The source digest is `296d915aa8b54b5e600089393205490bff0a0b343bbeaa252f774738a78c4fde`. The public model and compiler inventory bind that same source. Source-master checksums differ from derived PNG checksums; consumers verify the actual selected output bytes. Maskable exports retain the native safe-zone projection. These icon files do not install a service worker or grant PWA capabilities.

## Reproduce

Use exact Identity source [`2501d5fc25d5216519be0dfdf211f1736c032b53`](https://github.com/egohygiene/identity/tree/2501d5fc25d5216519be0dfdf211f1736c032b53) and its locked Rust1.97.1 toolchain. This is a reviewed source candidate, not a newly published Identity release. From that checkout:

```sh
cargo build --locked --release
consumer_root=/absolute/path/to/this/repository
./target/release/identity v1-generate --repository-root "$consumer_root"
./target/release/identity v1-verify --repository-root "$consumer_root"
```

Generation selects the canonical profiles and writes only owned projections beneath `assets/identity/`. Verification is read-only. Retain unrelated/legacy outputs. The compiler's plan digest also binds prior generated state, so upgrading a retained pack and creating an empty pack can have different plan digests while all selected artifact bytes and the source digest agree. Never edit the manifest to force equality.

## Publisher integration

Existing `.github/workflows/mindgarden-pages.yml` owns composed Pages publication; `.github/workflows/repository-intelligence.yml` owns ordinary generation. Their three current action calls select this native pack. The frozen historical v1.4 rollback action and its inputs are byte-preserved.

Existing Intelligence consumers use immutable Relay [`652711b0eae7f01dffad6ddc12df67bab6cd93c6`](https://github.com/egohygiene/relay/tree/652711b0eae7f01dffad6ddc12df67bab6cd93c6) with explicit `identity-manifest: assets/identity/.identity-manifest.json` and `identity-model: assets/identity/packages/renderer/brand-kit.view-model.json`. Both inputs are required together. They consume native public selection plus checked outputs and require matching repository identity; empty inputs retain the existing organization fallback. Generated routes retain portable relative paths. The existing current calls also select `organization-dashboard-url: https://egohygiene.github.io/.github/intelligence/`; this binds the shared return link to the existing organization hub. The generator carries the repository selection back to the public directory. Source selection does not establish a new provider run or live publication; original capture/publication observations retain their dates and revisions.

Native v1 currently supplies SVG/32px/64px favicon and192px/512px/maskable images. It does not supply a universal ICO or180px Apple touch adapter. Keep any already-existing browser-specific outputs under their actual owner instead of relabeling them as native v1 files.

## Evidence and remaining gates

The exact native producer compiles after a three-call-site Result-propagation repair. Eight focused Brand Kit tests pass. All selected output hashes/sizes, PNG dimensions, source/model binding, native verification and two independent fresh-copy generations pass. Original governance/master bytes remain unchanged. The paired JSON records exact producer, base, source, model and manifest hashes.

Actual hosted current-generator, producer, composition and publication qualification remain independent; this change dispatches no workflow. Local source preparation is not a live publication, complete visual/accessibility review or new stable tool release. Identity [#98](https://github.com/egohygiene/identity/issues/98) and [#116](https://github.com/egohygiene/identity/issues/116) retain source/release/adoption coordination.

ADR not required: this selects and consumes existing Identity profiles and approved public artwork; it introduces no new owner, creative decision, source schema or publisher.
