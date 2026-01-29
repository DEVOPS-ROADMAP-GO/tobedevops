#### Niveau Moyen

**Exercice 1.3**: Créer un script qui montre les 5 processus consommant le plus de mémoire.

```bash
#!/bin/bash
ps aux --sort=-%mem | head -6
```

**Exercice 1.4**: Surveiller les processus en temps réel et identifier ceux qui consomment le plus de CPU.

```bash
# Solution
top -o %CPU
```
