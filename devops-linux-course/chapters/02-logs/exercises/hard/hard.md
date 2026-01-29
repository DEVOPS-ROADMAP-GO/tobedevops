#### Niveau Difficile

**Exercice 2.5**: Script qui génère un rapport des 10 IPs avec le plus de tentatives de connexion SSH échouées.

```bash
#!/bin/bash
LOG_FILE="/var/log/auth.log"
echo "Top 10 IPs avec tentatives SSH échouées:"
grep "Failed password" "$LOG_FILE" | \
    grep -oE "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" | \
    sort | uniq -c | sort -nr | head -10
```
