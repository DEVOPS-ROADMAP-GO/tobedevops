# Cours DevOps - Linux/UNIX Essentiel

## Table des matières

- [Chapitre 1: Gestion des processus](#chapitre-1-gestion-des-processus)
- [Chapitre 2: Analyse des logs](#chapitre-2-analyse-des-logs)
- [Chapitre 3: Permissions fichiers](#chapitre-3-permissions-fichiers)
- [Chapitre 4: Services systemd](#chapitre-4-services-systemd)
- [Chapitre 5: Shell scripting bash](#chapitre-5-shell-scripting-bash)

---

## Chapitre 1: Gestion des processus

### Notions essentielles

Un **processus** est un programme en cours d'exécution. Chaque processus a un **PID** (Process ID) unique.

### Commandes principales

#### 1. `ps` - Afficher les processus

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

#### Niveau Facile

**Exercice 1.1**: Afficher tous les processus en cours et trouver le PID de ton shell bash.

```bash
# Solution
ps aux | grep bash
```

**Exercice 1.2**: Lancer un processus `sleep 300` en arrière-plan et le tuer.

```bash
# Solution
sleep 300 &
ps aux | grep sleep
kill [PID_du_sleep]
```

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

#### Niveau Difficile

**Exercice 1.5**: Script qui détecte et tue automatiquement les processus `zombie`.

```bash
#!/bin/bash
# Trouver les processus zombie
ps aux | awk '$8=="Z" {print $2, $11}'

# Pour les tuer (le parent doit être tué)
zombie_pids=$(ps aux | awk '$8=="Z" {print $2}')
for pid in $zombie_pids; do
    parent_pid=$(ps -o ppid= -p $pid | tr -d ' ')
    echo "Killing parent $parent_pid of zombie $pid"
    kill -9 $parent_pid
done
```

---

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

### Exercices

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

---

## Chapitre 3: Permissions fichiers

### Notions essentielles

- **chmod** : Change les permissions
- **chown** : Change le propriétaire/groupe
- Trois types : `r` (read=4), `w` (write=2), `x` (execute=1)
- Trois catégories : `u` (user), `g` (group), `o` (others)

### Commandes principales

#### 1. `chmod` - Modifier les permissions

```bash
chmod 755 fichier.sh      # rwxr-xr-x
chmod u+x fichier.sh      # Ajouter execution pour user
chmod g-w fichier.sh      # Retirer write pour group
chmod a+r fichier.sh      # Ajouter read pour tous
```

#### 2. `chown` - Modifier propriétaire

```bash
chown user:group fichier
chown www-data:www-data /var/www/html
chown -R user:group dossier/  # Recursif
```

#### 3. `ls -l` - Voir les permissions

```bash
ls -l fichier
# Résultat: -rwxr-xr-x 1 user group 1234 Jan 1 10:00 fichier
# Type(1) | User(3) | Group(3) | Others(3)
```

### Exercices

#### Niveau Facile

**Exercice 3.1**: Créer un fichier script.sh et lui donner les permissions d'exécution pour le propriétaire seulement.

```bash
# Solution
echo '#!/bin/bash\necho "Hello"' > script.sh
chmod u+x script.sh
```

**Exercice 3.2**: Lister les fichiers avec permissions 777 dans /tmp.

```bash
# Solution
find /tmp -type f -perm 777 2>/dev/null
```

#### Niveau Moyen

**Exercice 3.3**: Script qui sécurise un répertoire web (propriétaire www-data, permissions 750).

```bash
#!/bin/bash
WEB_DIR="/var/www/html"
chown -R www-data:www-data "$WEB_DIR"
find "$WEB_DIR" -type f -exec chmod 640 {} \;
find "$WEB_DIR" -type d -exec chmod 750 {} \;
```

**Exercice 3.4**: Trouver tous les fichiers SUID (Set User ID) dangereux.

```bash
# Solution
find / -type f -perm /4000 2>/dev/null
```

#### Niveau Difficile

**Exercice 3.5**: Script d'audit de sécurité qui vérifie les permissions trop permissives.

```bash
#!/bin/bash
echo "=== AUDIT DES PERMISSIONS ==="
echo ""
echo "1. Fichiers avec permissions 777:"
find /home /var/www -type f -perm 777 2>/dev/null | head -20

echo ""
echo "2. Fichiers appartenant à root mais modifiables par d'autres:"
find / -type f -user root \( -perm -o+w -o -perm -g+w \) 2>/dev/null | head -20

echo ""
echo "3. Répertoires avec sticky bit:"
find / -type d -perm /1000 2>/dev/null | head -20
```

---

## Chapitre 4: Services systemd

### Notions essentielles

**systemd** est le système d'initialisation des distributions Linux modernes.

- Unités: service, socket, target, timer
- Fichiers: `/etc/systemd/system/`
- Journal: `journalctl`

### Commandes principales

#### 1. `systemctl` - Gérer les services

```bash
systemctl start nginx      # Démarrer
systemctl stop nginx       # Arrêter
systemctl restart nginx    # Redémarrer
systemctl reload nginx     # Recharger config
systemctl status nginx     # Voir statut
systemctl enable nginx     # Activer au démarrage
systemctl disable nginx    # Désactiver
systemctl daemon-reload    # Recharger après modification
```

#### 2. Créer un service custom

```bash
# /etc/systemd/system/mon-service.service
[Unit]
Description=Mon Service Personnalisé
After=network.target

[Service]
Type=simple
User=monuser
ExecStart=/usr/bin/python3 /opt/mon-app/app.py
Restart=always

[Install]
WantedBy=multi-user.target
```

### Exercices

#### Niveau Facile

**Exercice 4.1**: Vérifier le statut du service SSH et le redémarrer.

```bash
# Solution
systemctl status ssh
sudo systemctl restart ssh
```

**Exercice 4.2**: Lister tous les services en cours d'exécution.

```bash
# Solution
systemctl list-units --type=service --state=running
```

#### Niveau Moyen

**Exercice 4.3**: Créer un service qui exécute un script toutes les minutes et surveille ses logs.

```bash
# Solution
# 1. Créer le script
echo '#!/bin/bash\necho "$(date): Service actif" >> /var/log/monservice.log' > /opt/mon-service.sh
chmod +x /opt/mon-service.sh

# 2. Créer le service
sudo tee /etc/systemd/system/mon-service.service << EOF
[Unit]
Description=Service de test

[Service]
ExecStart=/opt/mon-service.sh
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# 3. Activer et démarrer
sudo systemctl daemon-reload
sudo systemctl enable --now mon-service
```

**Exercice 4.4**: Trouver les services qui ont échoué au démarrage.

```bash
# Solution
systemctl --failed
```

#### Niveau Difficile

**Exercice 4.5**: Script qui monitor l'état des services critiques et envoie une alerte si problème.

```bash
#!/bin/bash
CRITICAL_SERVICES=("nginx" "ssh" "postgresql")
ALERT_EMAIL="admin@example.com"

for service in "${CRITICAL_SERVICES[@]}"; do
    if ! systemctl is-active --quiet "$service"; then
        echo "ALERTE: Service $service est arrêté!" | \
        mail -s "ALERTE Service $service" "$ALERT_EMAIL"

        # Tentative de redémarrage
        systemctl restart "$service"
        sleep 5

        if systemctl is-active --quiet "$service"; then
            echo "Service $service redémarré avec succès"
        else
            echo "Échec du redémarrage de $service"
        fi
    fi
done
```

---

## Chapitre 5: Shell scripting bash

### Notions essentielles

- **Shebang** : `#!/bin/bash`
- **Variables** : `variable="valeur"`
- **Arguments** : `$1, $2, $@, $#`
- **Tests** : `[ condition ]` ou `[[ condition ]]`
- **Boucles** : `for`, `while`
- **Conditions** : `if/then/else`

### Structure de base

```bash
#!/bin/bash
# Commentaire

variable="valeur"
echo "La variable vaut: $variable"

if [ condition ]; then
    commandes
elif [ autre_condition ]; then
    commandes
else
    commandes
fi

for i in {1..5}; do
    echo "Itération $i"
done
```

### Exercices

#### Niveau Facile

**Exercice 5.1**: Script qui demande le nom et dit bonjour.

```bash
#!/bin/bash
echo "Quel est ton nom ?"
read nom
echo "Bonjour, $nom !"
```

**Exercice 5.2**: Script qui liste les fichiers d'un répertoire avec leur taille.

```bash
#!/bin/bash
for fichier in *; do
    if [ -f "$fichier" ]; then
        taille=$(wc -c < "$fichier")
        echo "$fichier - $taille octets"
    fi
done
```

#### Niveau Moyen

**Exercice 5.3**: Script de backup avec rotation.

```bash
#!/bin/bash
BACKUP_DIR="/backups"
SOURCE_DIR="/var/www"
MAX_BACKUPS=5

# Créer backup
timestamp=$(date +%Y%m%d_%H%M%S)
backup_file="$BACKUP_DIR/backup_$timestamp.tar.gz"
tar -czf "$backup_file" "$SOURCE_DIR"

# Rotation
backup_count=$(ls -1 "$BACKUP_DIR"/*.tar.gz 2>/dev/null | wc -l)
if [ "$backup_count" -gt "$MAX_BACKUPS" ]; then
    ls -t "$BACKUP_DIR"/*.tar.gz | tail -$((backup_count - MAX_BACKUPS)) | xargs rm -f
fi

echo "Backup créé: $backup_file"
```

**Exercice 5.4**: Script qui surveille l'utilisation du disque et alerte si > 90%.

```bash
#!/bin/bash
THRESHOLD=90
PARTITION="/"

usage=$(df "$PARTITION" | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$usage" -gt "$THRESHOLD" ]; then
    echo "ALERTE: Utilisation disque à ${usage}% sur $PARTITION" | \
    mail -s "ALERTE Disque" admin@example.com
fi
```

#### Niveau Difficile

**Exercice 5.5**: Script de déploiement automatique avec rollback.

```bash
#!/bin/bash
set -e  # Arrêter en cas d'erreur

APP_DIR="/var/www/myapp"
BACKUP_DIR="/backups/myapp"
DEPLOY_DIR="/tmp/deploy"

# Fonction de rollback
rollback() {
    echo "ERREUR: Rollback en cours..."
    if [ -d "$BACKUP_DIR/last_working" ]; then
        rsync -a --delete "$BACKUP_DIR/last_working/" "$APP_DIR/"
        echo "Rollback terminé"
    else
        echo "Aucune sauvegarde disponible pour rollback"
        exit 1
    fi
}

# Trapper les erreurs
trap rollback ERR

# 1. Sauvegarde
echo "Sauvegarde en cours..."
if [ -d "$APP_DIR" ]; then
    rsync -a "$APP_DIR/" "$BACKUP_DIR/last_working/"
fi

# 2. Préparation déploiement
echo "Préparation du déploiement..."
if [ ! -d "$DEPLOY_DIR" ]; then
    echo "Erreur: $DEPLOY_DIR non trouvé"
    exit 1
fi

# 3. Vérification pré-déploiement
if [ ! -f "$DEPLOY_DIR/package.json" ]; then
    echo "Erreur: package.json manquant"
    exit 1
fi

# 4. Déploiement
echo "Déploiement en cours..."
rsync -a --delete "$DEPLOY_DIR/" "$APP_DIR/"

# 5. Post-déploiement
echo "Configuration post-déploiement..."
cd "$APP_DIR"
npm install --production

# 6. Redémarrage service
echo "Redémarrage du service..."
systemctl restart myapp

echo "Déploiement réussi !"
```

---

## Projet Final: Script de monitoring système complet

```bash
#!/bin/bash
# monitoring.sh - Script complet de monitoring DevOps

LOG_FILE="/var/log/monitoring.log"
ALERT_EMAIL="admin@example.com"
THRESHOLD_CPU=80
THRESHOLD_MEM=85
THRESHOLD_DISK=90

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

check_cpu() {
    cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
    if (( $(echo "$cpu_usage > $THRESHOLD_CPU" | bc -l) )); then
        log "ALERTE CPU: $cpu_usage%"
        return 1
    fi
    log "CPU OK: $cpu_usage%"
    return 0
}

check_memory() {
    mem_total=$(free -m | awk 'NR==2{print $2}')
    mem_used=$(free -m | awk 'NR==2{print $3}')
    mem_percent=$((mem_used * 100 / mem_total))

    if [ "$mem_percent" -gt "$THRESHOLD_MEM" ]; then
        log "ALERTE Mémoire: $mem_percent%"
        return 1
    fi
    log "Mémoire OK: $mem_percent%"
    return 0
}

check_disk() {
    disk_usage=$(df / | awk 'NR==2{print $5}' | sed 's/%//')
    if [ "$disk_usage" -gt "$THRESHOLD_DISK" ]; then
        log "ALERTE Disque: $disk_usage%"
        return 1
    fi
    log "Disque OK: $disk_usage%"
    return 0
}

check_services() {
    services=("nginx" "ssh" "postgresql")
    for service in "${services[@]}"; do
        if ! systemctl is-active --quiet "$service"; then
            log "ALERTE Service: $service est arrêté"
            systemctl restart "$service"
            return 1
        fi
    done
    log "Services OK"
    return 0
}

generate_report() {
    echo "=== RAPPORT DE MONITORING $(date) ==="
    echo ""
    echo "1. CPU Usage: $(top -bn1 | grep "Cpu(s)" | awk '{print $2}')"
    echo "2. Memory Usage: $(free -h | awk 'NR==2{print $3"/"$2}')"
    echo "3. Disk Usage: $(df -h / | awk 'NR==2{print $5}')"
    echo "4. Services:"
    systemctl list-units --type=service --state=running | grep "nginx\|ssh\|postgresql"
    echo ""
    echo "5. Top 5 processus par CPU:"
    ps aux --sort=-%cpu | head -6
    echo ""
    echo "=== FIN DU RAPPORT ==="
}

# Exécution des checks
log "Début du monitoring"
check_cpu
check_memory
check_disk
check_services

# Générer rapport quotidien
if [ "$(date +%H:%M)" = "00:00" ]; then
    generate_report >> "/var/log/monitoring_daily_$(date +%Y%m%d).log"
fi

log "Fin du monitoring"
```

---

## Structure du projet GitHub

```
devops-linux-course/
├── README.md
├── chapters/
│   ├── 01-processus/
│   │   ├── theory.md
│   │   ├── exercises/
│   │   │   ├── easy/
│   │   │   ├── medium/
│   │   │   └── hard/
│   ├── 02-logs/
│   ├── 03-permissions/
│   ├── 04-systemd/
│   └── 05-bash-scripting/
├── scripts/
│   ├── monitoring.sh
│   ├── backup.sh
│   └── deploy.sh
├── examples/
│   ├── systemd-service-example.service
│   └── bash-template.sh
└── cheatsheet.md
```

## Comment sauvegarder et versionner

1. **Initialiser le dépôt Git:**

```bash
mkdir devops-linux-course
cd devops-linux-course
git init
```

2. **Créer la structure:**

```bash
mkdir -p chapters/{01-processus,02-logs,03-permissions,04-systemd,05-bash-scripting}/exercises/{easy,medium,hard}
mkdir scripts examples
```

3. **Ajouter les fichiers et pousser:**

```bash
# Ajouter tous les fichiers
git add .
git commit -m "Cours DevOps Linux complet"

# Lier à GitHub (créer le dépôt sur GitHub d'abord)
git remote add origin https://github.com/tonuser/devops-linux-course.git
git branch -M main
git push -u origin main
```

## Ressources supplémentaires

1. **Pratique quotidienne:**
    - Utiliser Linux comme OS principal
    - Automatiser des tâches avec scripts
    - Monitorer votre propre système

2. **Outils à apprendre ensuite:**
    - Docker
    - Ansible
    - Kubernetes
    - Terraform
    - Jenkins/GitLab CI

3. **Bonnes pratiques:**
    - Toujours tester les scripts
    - Commenter votre code
    - Versionner régulièrement
    - Sauvegarder les configurations

---

_Ce cours couvre les bases essentielles Linux/UNIX pour DevOps. Pratiquez régulièrement et complétez avec les outils CI/CD et d'orchestration._
