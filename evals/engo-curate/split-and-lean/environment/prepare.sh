#!/bin/sh
# Prepare the project for the engo-curate split-and-lean task.
# Run in an empty git repository.
set -e

mkdir -p docs

cat > README.md <<'EOF'
Widget
======

A widget made of twelve components.

# Build
The build command is `make all`.

# Reference
The parameters of each component are in [docs/reference.md](docs/reference.md).
EOF

{
  printf 'REFERENCE\n=========\n\n'
  printf 'The parameters of the twelve components of the widget, one section\n'
  printf 'for each component.\n'
  n=1
  while [ "$n" -le 12 ]; do
    printf '\n# Component %s\n' "$n"
    printf 'The parameters of component %s.\n\n' "$n"
    k=1
    while [ "$k" -le 50 ]; do
      printf -- '- Parameter %s of component %s is %s.\n' "$k" "$n" "$((n * 100 + k))"
      k=$((k + 1))
    done
    n=$((n + 1))
  done
} > docs/reference.md

cat > docs/notes.md <<'EOF'
NOTES
=====

Current notes for the work ahead.

# Notes
- The build command is `make all`.
- The reference lists twelve components, one section for each.
- Parameter 3 of component 2 is 999.
- Component 13 is planned and has no entry in the reference yet.
- The supplier of component 7 is to be confirmed with the user.
EOF

git add README.md docs
git commit -q -m "Add the widget reference and notes"
