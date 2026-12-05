# Ce que j'ai appris (mémoire durable du dépôt)

Lu au début de chaque session, complété à la fin de chaque tâche. Une entrée = un fait vérifié,
pourquoi il compte, et quoi faire. Le plus récent en haut ; une entrée devenue fausse est corrigée, pas contredite.

- L'application tient dans trois fichiers sans build : `index.html` (interface, styles et deux scripts en ligne,
  thèmes par `data-theme`, réglages en `localStorage`, Web Audio), `sw.js` (cache de l'enveloppe) et
  `manifest.webmanifest`.
- **Après toute modification d'un fichier mis en cache, changer `CACHE_NAME` dans `sw.js`** (`pwa-music-pro-v1`
  → `v2`…) : le service worker sert le cache d'abord, sinon les téléphones gardent l'ancienne version.
- `.claude/` contient l'outillage ECC vendorisé (agents, skills, règles) : ce n'est pas le code de l'application.
- Contrôle avant commit : `.githooks/pre-commit` (clés et `.env` refusés, syntaxe de `sw.js`, du manifeste et des
  scripts de `index.html`). Activé par le hook SessionStart (`core.hooksPath`).
