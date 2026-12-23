corepack enable; pnpm install --frozen-lockfile 2>&1 | tail -1
export NODE_OPTIONS=--max-old-space-size=12288
pnpm typecheck 2>&1 | tail -5
echo "=== sem o conserto"; git show HEAD~1:components/theme/theme-toggle.tsx > components/theme/theme-toggle.tsx
if pnpm exec vitest run tests/unit/admin-tem-troca-de-tema.test.tsx 2>&1 | tail -12; then echo UNEXPECTED; exit 1; else echo "fails as expected"; fi
