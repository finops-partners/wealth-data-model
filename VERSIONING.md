# Versioning and stability

Releases use `MAJOR.MINOR.PATCH`.

- **PATCH:** definitions clarified, documentation, fixes that do not change meaning.
- **MINOR:** additions: new classes, attributes, code values, motions, deliverables or lineage links. Existing terms keep their meaning.
- **MAJOR:** a term is removed or its meaning changes.

## Stable term addresses

Every term has a permanent address: `https://finopspartners.io/ontology/wdm#<Term>` for classes and attributes, and `https://finopspartners.io/ontology/wdm/codes/<code-set>/<code>` for code values. Addresses are never reused for a different meaning. The readable definition of each term is in [docs/dictionary.md](docs/dictionary.md).

Addresses carry no release number, so they do not change from one release to the next. Each ontology module has a version-free address (`https://finopspartners.io/ontology/wdm/<module>`, for example `.../wdm/foundation`) and records its release separately, in `owl:versionInfo` (for example `1.0.0`) and `owl:versionIRI` (`https://finopspartners.io/ontology/wdm/<release>/<module>`). The release is also the Git tag (`v<release>`).

## Deprecate before removing

A term to be retired is first marked deprecated, with its replacement named, for at least one minor release. It is removed only in the next major release. Renames are handled as a new term plus a deprecated old one. M-09 (superseded by M-18 and M-20) is an example.

## Pre-release

Versions ending in `-review` are candidates under review and may change without a deprecation period.
