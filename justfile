[private]
@default:
    just --list --unsorted

# Genera páginas de redirección.
build: install
    nu build.nu

# Publica en Github Pages.
deploy: build
    pnpm exec gh-pages --dist ./output

[private]
install:
    pnpm install
