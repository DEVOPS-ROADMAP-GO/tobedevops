#### Niveau Moyen

**Exercice 2.3**: Créer un script qui surveille en temps réel les tentatives de connexion SSH échouées.

```bash
#!/bin/bash
tail -f /var/log/auth.log | grep --line-buffered "Failed password"
```

**Exercice 2.4**: Compter le nombre d'erreurs dans les logs système de la dernière heure.

```bash
# Solution
journalctl --since "1 hour ago" | grep -c "error\|fail" -i
```