## Chapitre 1: Gestion des processus

### Notions essentielles

Un **processus** est un programme en cours d'exécution. Chaque processus a un **PID** (Process ID) unique.

### Commandes principales

#### 1. `ps` - Afficher les processus (ps: process status)

```bash
ps aux        # Tous les processus avec détails
ps -ef        # Format étendu
ps aux --sort=-%mem  # Tri par mémoire
```

#### 2. `top` / `htop` - Monitoring interactif

```bash
top          # Interface interactive
htop         # Version améliorée (à installer)
```

#### 3. `kill` - Envoyer des signaux aux processus

```bash
kill PID              # SIGTERM (terminaison gracieuse)
kill -9 PID           # SIGKILL (forcer la terminaison)
kill -15 PID          # SIGTERM (identique au premier)
pkill nom_processus   # Tuer par nom
```

### Exercices

---
