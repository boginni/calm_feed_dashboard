# Restore this session

Session id: `d3ce8390-170a-46a1-97c2-db09b96674cb`

Context: applied the new `architecture_lints` rules (feature_support_lib `8f8b434`)
to calm_feed_dashboard on 2026-12-20. Findings in `lint_implementation.md`.
Points worth discussing:

- the `name_what_it_is` setter bug (`isOfSetter` is ignored)
- what to do with `doc_comment_shape` on the entity field docs, which hold schema facts
- whether `questionWords` should accept third-person verbs and `must`

Changes are uncommitted on `main`.
