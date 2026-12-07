# CLAUDE.md

Lecteur de musique PRO : PWA installable, en français, sans build ni dépendance. `.claude/` contient en plus
l'outillage ECC vendorisé (agents, skills, règles), qui n'est pas le code de l'application.

## Mémoire

Lis `docs/APPRIS.md` au début de la session. À la fin de chaque tâche, ajoute-y ce qui servira la prochaine
fois (fait vérifié, pourquoi, quoi faire), ou corrige une entrée devenue fausse.

## Fichiers

- `index.html` : toute l'interface (styles, deux scripts en ligne, thèmes `data-theme`, Web Audio, `localStorage`).
- `sw.js` : service worker, cache de l'enveloppe en priorité. **Changer `CACHE_NAME` à chaque modification d'un
  fichier mis en cache**, sinon les appareils gardent l'ancienne version.
- `manifest.webmanifest`, `icons/` : installation.

## Vérifier

```bash
python3 -m http.server 8080        # puis ouvrir http://localhost:8080 (un service worker exige http(s))
node --check sw.js
```

Contrôle avant commit `.githooks/pre-commit` (clés, `.env`, syntaxe de `sw.js`, du manifeste et des scripts de
`index.html`), activé par le hook SessionStart. S'il ne l'est pas : `git config core.hooksPath .githooks`.
