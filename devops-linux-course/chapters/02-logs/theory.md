## Chapitre 2: Analyse des logs

### Notions essentielles

Les **logs** sont des fichiers d'enregistrement des événements système/applications.

- `/var/log/syslog` : Logs système principaux
- `/var/log/auth.log` : Authentification
- `/var/log/kern.log` : Noyau

### Commandes principales

#### 1. `journalctl` - Logs systemd (systemes modernes)

```bash
journalctl -xe          # Dernières erreurs avec détails
journalctl -f           # Suivre en temps réel (tail)
journalctl --since "1 hour ago"
journalctl -u nginx     # Logs d'un service spécifique
```

#### 2. `tail` / `head` - Afficher début/fin

```bash
tail -f /var/log/syslog      # Suivre en temps réel
tail -n 50 /var/log/syslog   # 50 dernières lignes
head -n 20 fichier.log       # 20 premières lignes
```

#### 3. `grep` - Rechercher dans les logs

```bash
grep "ERROR" /var/log/syslog
grep -i "error\|warning" /var/log/syslog  # OR condition
grep -A 2 -B 2 "pattern" fichier.log      # Contexte
```
