#### Niveau Facile

**Exercice 2.1**: Afficher les 10 dernières lignes du syslog.

```bash
# Solution
tail -n 10 /var/log/syslog
```

**Exercice 2.2**: Chercher toutes les occurrences de "Failed password" dans auth.log.

```bash
# Solution
grep "Failed password" /var/log/auth.log
```