# Los comandos de la clase

Hoja de referencia. Con esto alcanza para toda la actividad.

## Configuración (una sola vez por computadora)

```
git config --global user.name "Nombre Apellido"
git config --global user.email "correo@ejemplo.com"
git config --global core.editor "code --wait"
git config --global pull.rebase false
gh auth login
```

## El ciclo de trabajo

| Comando | Qué hace |
|---|---|
| `git clone <url>` | Descarga un repositorio remoto con todo su historial |
| `git status` | Dice en qué estado está todo. Ante la duda, ejecutarlo |
| `git add <archivo>` | Prepara cambios para el próximo commit (`git add .` prepara todo) |
| `git commit -m "mensaje"` | Confirma los cambios preparados en el historial local |
| `git log --oneline --graph --all` | Muestra el historial en forma compacta |
| `git diff` | Muestra qué cambió, línea por línea |
| `git push` | Sube los commits locales al repositorio remoto |
| `git pull` | Baja e integra los commits del remoto |

## Ramas y Pull Requests

| Comando | Qué hace |
|---|---|
| `git switch -c <rama>` | Crea una rama y se para en ella |
| `git switch <rama>` | Cambia a una rama existente |
| `git push -u origin <rama>` | Publica la rama en el remoto (la primera vez) |
| `git merge <rama>` | Fusiona la rama indicada en la rama actual |
| `gh pr create --fill` | Abre un Pull Request desde la rama actual |
| `gh pr list` / `gh pr status` | Lista los PRs abiertos / muestra su estado |

El PR también se puede crear y revisar desde la página del repositorio en GitHub;
para la revisión del compañero, la pestaña **Files changed → Review changes**.

## Resolver un conflicto

```
git pull                    # avisa: CONFLICT (content): Merge conflict in ...
git status                  # muestra: both modified: <archivo>
# editar el archivo, decidir qué queda y borrar <<<<<<<, ======= y >>>>>>>
git add <archivo>
git commit -m "Resuelve el conflicto en <archivo>"
git push
```

## Prohibidos por hoy

`git reset --hard` · `git rebase` · `git push --force`

Los tres pueden destruir trabajo propio o del equipo, y en esta actividad no hacen falta.
