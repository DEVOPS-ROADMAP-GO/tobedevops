#### Niveau Facile

**Exercice 1.1**: Afficher tous les processus en cours et trouver le PID de ton shell bash.

```bash
# Solution
ps aux | grep bash
```

**Exercice 1.2**: Lancer un processus `sleep 300` en arrière-plan et le tuer.

```bash
# Solution
sleep 300 &   # & : non bloquant, sans elle le terminal serait bloqué pendant 300 secondes
ps aux | grep sleep
kill [PID_du_sleep]
```
