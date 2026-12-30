# Not-My-Repos

## Español

Esta carpeta contiene repositorios de Github que me han sido de gran utilidad y resultaron interesantes, así que los guardo aquí como una copia de seguridad.

Cada subcarpeta es una copia de un repositorio ajeno o propio, sincronizada automáticamente con su origen (`sources.txt`) cada lunes a las 03:00 (hora de Europa Central) mediante GitHub Actions. Si el origen deja de estar disponible, la copia no se modifica ni se borra.

| Carpeta | Origen |
|---|---|
| `Cybersecurity_Pentesting/shannon/` | https://github.com/KeygraphHQ/shannon |
| `Cybersecurity_Pentesting/tor-network/GitHackTools-TorghostNG/` | https://github.com/84KaliPleXon3/GitHackTools-TorghostNG |
| `Marketing/BillionMail/` | https://github.com/Billionmail/BillionMail |
| `Marketing/sistema-skill/` | https://github.com/deniscorral3am/sistema-skill |
| `Marketing/open-reply-skill/` | https://github.com/deniscorral3am/open-reply-skill |
| `Marketing/skill-editor/` | https://github.com/deniscorral3am/skill-editor |
| `Marketing/auditoria-skill/` | https://github.com/deniscorral3am/auditoria-skill |
| `Marketing/cazaclientes-skill/` | https://github.com/deniscorral3am/cazaclientes-skill |
| `Social_Media/last30days-skill/` | https://github.com/mvanhorn/last30days-skill |
| `Generative_and_Agentic_Artificial_Intelligence/How-to-setup-AI/llmfit/` | https://github.com/AlexsJones/llmfit |
| `Generative_and_Agentic_Artificial_Intelligence/How-to-setup-AI/odysseus/` | https://github.com/odysseus-dev/odysseus |
| `Generative_and_Agentic_Artificial_Intelligence/Learning_Open_Notebook_Open_source/open-notebook/` | https://github.com/lfnovo/open-notebook |
| `Generative_and_Agentic_Artificial_Intelligence/ai-job-search/` | https://github.com/ai-job-search-dev/ai-job-search |

---

## English

This folder contains GitHub repositories that have been very useful to me and turned out to be interesting, so I keep them here as a backup copy.

Each subfolder is a copy of a third-party or personal repository, automatically synced from its origin (`sources.txt`) every Monday at 03:00 (Central European Time) through GitHub Actions. If the origin stops being available, the copy is neither modified nor deleted.

| Folder | Origin |
|---|---|
| `Cybersecurity_Pentesting/shannon/` | https://github.com/KeygraphHQ/shannon |
| `Cybersecurity_Pentesting/tor-network/GitHackTools-TorghostNG/` | https://github.com/84KaliPleXon3/GitHackTools-TorghostNG |
| `Marketing/BillionMail/` | https://github.com/Billionmail/BillionMail |
| `Marketing/sistema-skill/` | https://github.com/deniscorral3am/sistema-skill |
| `Marketing/open-reply-skill/` | https://github.com/deniscorral3am/open-reply-skill |
| `Marketing/skill-editor/` | https://github.com/deniscorral3am/skill-editor |
| `Marketing/auditoria-skill/` | https://github.com/deniscorral3am/auditoria-skill |
| `Marketing/cazaclientes-skill/` | https://github.com/deniscorral3am/cazaclientes-skill |
| `Social_Media/last30days-skill/` | https://github.com/mvanhorn/last30days-skill |
| `Generative_and_Agentic_Artificial_Intelligence/How-to-setup-AI/llmfit/` | https://github.com/AlexsJones/llmfit |
| `Generative_and_Agentic_Artificial_Intelligence/How-to-setup-AI/odysseus/` | https://github.com/odysseus-dev/odysseus |
| `Generative_and_Agentic_Artificial_Intelligence/Learning_Open_Notebook_Open_source/open-notebook/` | https://github.com/lfnovo/open-notebook |
| `Generative_and_Agentic_Artificial_Intelligence/ai-job-search/` | https://github.com/ai-job-search-dev/ai-job-search |

---

## Añadir un repo nuevo / Adding a new repo

- **ES:** añade una línea `carpeta|https://github.com/owner/repo` a `sources.txt`. El próximo lunes a las 03:00 (hora de Europa Central) se copia la última versión de la rama por defecto. Si quieres una nota propia en su README, crea `overlays/<carpeta>.md`.
- **EN:** add a line `folder|https://github.com/owner/repo` to `sources.txt`. The next Monday at 03:00 (Central European Time) its default branch is copied. For a custom note in its README, create `overlays/<folder>.md`.

Cada lunes el workflow también escribe `.last-sync` para mantener activo el repo (evita que GitHub desactive el cron tras 60 días sin actividad).

Every Monday the workflow also writes `.last-sync` to keep the repo active (prevents GitHub from disabling the cron after 60 days without activity).
