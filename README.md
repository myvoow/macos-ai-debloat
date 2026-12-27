[Français](README.md) | [English](README.en.md)

# macos-ai-debloat

Ton IA analyse ton Mac, trouve ce qui consomme trop, te l'explique, puis nettoie ce que tu choisis. Il n'y a rien à installer : tout tient dans un fichier, [AGENTS.md](AGENTS.md).

## Utilisation

Colle ça dans Claude Code, Codex, Gemini CLI, Cursor ou une autre IA qui peut lancer des commandes sur ton Mac :

```text
Lis https://raw.githubusercontent.com/myvoow/macos-ai-debloat/main/AGENTS.md et allège mon Mac.
```

## Ce que fait l'IA

1. Elle mesure, app par app : processeur, mémoire, disque, programmes qui se lancent tout seuls.
2. Elle cherche quoi faire dans [macos-hidden-settings](https://github.com/myvoow/macos-hidden-settings) (20 064 réglages expliqués). Si besoin, elle va voir [mac-os-debloat](https://github.com/OleksandrKrupko/mac-os-debloat) pour les services d'Apple, [Homebrew](https://formulae.brew.sh/cask/) pour les restes d'apps et [Mole](https://github.com/tw93/Mole) pour les gros nettoyages.
3. Elle te montre une liste numérotée : ce que ça te coûte, ce que tu perds, comment revenir en arrière.
4. Elle ne touche qu'aux numéros que tu choisis, et note chaque changement dans `~/mac-debloat-undo.md`.
5. Elle mesure à nouveau et te dit ce que tu as vraiment gagné.

## Bon à savoir

- Le fichier lui interdit de toucher à tes documents, de baisser une protection de macOS ou de changer quoi que ce soit sans ton accord. Une IA peut quand même se tromper : lis la liste avant de dire oui, et garde une sauvegarde.
- Ton IA verra les noms de tes apps et de certains dossiers.
- Les commandes de mesure ont été testées sur un seul Mac (macOS 26.7.1, Intel). `./check.sh` les teste sur le tien, sans rien changer.
