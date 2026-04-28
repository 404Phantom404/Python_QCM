-- ========================================
-- Données Initiales - QCM Sécurisé
-- ========================================

-- Insertion des catégories
INSERT INTO categories (nom, description) VALUES
('Réseaux', 'Questions sur les protocoles, architectures et sécurité réseau'),
('Sécurité Informatique', 'Questions sur la cryptographie, les attaques et la protection des systèmes'),
('Programmation', 'Questions sur les langages, algorithmes et structures de données'),
('Système d''Exploitation', 'Questions sur Linux, Windows et la gestion des ressources'),
('Base de Données', 'Questions sur SQL, NoSQL et la modélisation de données');

-- Insertion d'un administrateur par défaut (mot de passe: Admin123!)
-- Hash bcrypt de "Admin123!" : $2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyBN0K9XaXXm
INSERT INTO utilisateurs (nom, prenom, email, mot_de_passe_hash, role) VALUES
('Admin', 'Système', 'admin@qcm.local', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyBN0K9XaXXm', 'administrateur');

-- Insertion d'un étudiant de test (mot de passe: Test123!)
-- Hash bcrypt de "Test123!" : $2b$12$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW
INSERT INTO utilisateurs (nom, prenom, email, mot_de_passe_hash, role) VALUES
('Dupont', 'Jean', 'jean.dupont@etudiant.local', '$2b$12$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', 'etudiant');

-- ========================================
-- 100 Questions sur la Culture Informatique
-- ========================================

-- RÉSEAUX (20 questions)
INSERT INTO questions (id_categorie, texte_question, option_a, option_b, option_c, option_d, reponse_correcte, difficulte) VALUES
(1, 'Quel est le protocole utilisé pour envoyer des emails ?', 'HTTP', 'SMTP', 'FTP', 'DNS', 'B', 'facile'),
(1, 'Quelle couche du modèle OSI gère le routage des paquets ?', 'Couche 2 - Liaison', 'Couche 3 - Réseau', 'Couche 4 - Transport', 'Couche 7 - Application', 'B', 'moyenne'),
(1, 'Quelle est la plage d''adresses IP privées de classe A ?', '10.0.0.0/8', '172.16.0.0/12', '192.168.0.0/16', '127.0.0.0/8', 'A', 'moyenne'),
(1, 'Quel port utilise le protocole HTTPS par défaut ?', '80', '443', '22', '3306', 'B', 'facile'),
(1, 'Que signifie DNS ?', 'Domain Name System', 'Dynamic Network Service', 'Data Network Security', 'Digital Name Server', 'A', 'facile'),
(1, 'Quel protocole est utilisé pour la résolution d''adresses MAC ?', 'ICMP', 'ARP', 'RARP', 'IGMP', 'B', 'moyenne'),
(1, 'Quelle commande permet de tester la connectivité réseau vers une adresse IP ?', 'ipconfig', 'ping', 'netstat', 'traceroute', 'B', 'facile'),
(1, 'Combien d''octets comporte une adresse IPv6 ?', '4', '8', '16', '32', 'C', 'moyenne'),
(1, 'Quel protocole permet de récupérer automatiquement une adresse IP ?', 'DHCP', 'NAT', 'ICMP', 'SNMP', 'A', 'facile'),
(1, 'Que signifie TCP dans TCP/IP ?', 'Transfer Control Protocol', 'Transmission Control Protocol', 'Technical Computer Protocol', 'Transport Connection Protocol', 'B', 'moyenne'),
(1, 'Quelle est la principale différence entre TCP et UDP ?', 'TCP est plus rapide', 'UDP garantit la livraison', 'TCP garantit la livraison', 'UDP est crypté', 'C', 'moyenne'),
(1, 'Quel masque de sous-réseau correspond à un /24 ?', '255.255.0.0', '255.255.255.0', '255.255.255.128', '255.0.0.0', 'B', 'facile'),
(1, 'Quel protocole utilise le port 22 ?', 'Telnet', 'FTP', 'SSH', 'HTTP', 'C', 'facile'),
(1, 'Que fait un switch dans un réseau ?', 'Route les paquets entre réseaux', 'Commute les trames au niveau 2', 'Assigne des adresses IP', 'Crypte les données', 'B', 'moyenne'),
(1, 'Quel est le rôle d''un pare-feu (firewall) ?', 'Accélérer le réseau', 'Filtrer le trafic réseau', 'Attribuer des adresses IP', 'Compresser les données', 'B', 'facile'),
(1, 'Quelle commande affiche la table de routage sous Linux ?', 'ifconfig', 'route -n', 'netstat -a', 'ping', 'B', 'moyenne'),
(1, 'Qu''est-ce qu''un VLAN ?', 'Un réseau privé virtuel', 'Un réseau local virtuel', 'Un protocole de routage', 'Un type de câble', 'B', 'moyenne'),
(1, 'Quel protocole permet de synchroniser l''heure sur les machines ?', 'NTP', 'SNMP', 'SMTP', 'POP3', 'A', 'moyenne'),
(1, 'Que signifie NAT ?', 'Network Address Translation', 'Network Access Token', 'New Application Technology', 'Network Allocation Table', 'A', 'moyenne'),
(1, 'Quel est le nombre maximal de hosts dans un réseau /30 ?', '2', '4', '6', '8', 'A', 'difficile');

-- SÉCURITÉ INFORMATIQUE (20 questions)
INSERT INTO questions (id_categorie, texte_question, option_a, option_b, option_c, option_d, reponse_correcte, difficulte) VALUES
(2, 'Quel algorithme est utilisé pour hacher les mots de passe de manière sécurisée ?', 'MD5', 'SHA-1', 'bcrypt', 'Base64', 'C', 'moyenne'),
(2, 'Qu''est-ce qu''une attaque par phishing ?', 'Vol de données physiques', 'Usurpation d''identité par email', 'Attaque par déni de service', 'Injection SQL', 'B', 'facile'),
(2, 'Que signifie HTTPS ?', 'HyperText Transfer Protocol Secure', 'High Transfer Protocol System', 'HyperText Transport Protection Service', 'Hyper Transfer Protected System', 'A', 'facile'),
(2, 'Quel type d''attaque vise à submerger un serveur de requêtes ?', 'Phishing', 'DDoS', 'Man-in-the-Middle', 'SQL Injection', 'B', 'facile'),
(2, 'Qu''est-ce qu''un certificat SSL ?', 'Un virus informatique', 'Un document de sécurité pour crypter les communications', 'Un mot de passe complexe', 'Un pare-feu logiciel', 'B', 'moyenne'),
(2, 'Que signifie XSS en sécurité web ?', 'Cross-Site Scripting', 'eXtended Security System', 'X-Server Security', 'eXternal Site Security', 'A', 'moyenne'),
(2, 'Quel est l''objectif d''une attaque CSRF ?', 'Voler des cookies', 'Forcer l''exécution d''actions non autorisées', 'Casser un mot de passe', 'Analyser le trafic réseau', 'B', 'difficile'),
(2, 'Qu''est-ce qu''un ransomware ?', 'Un antivirus', 'Un logiciel malveillant qui chiffre les données', 'Un outil de sauvegarde', 'Un protocole de sécurité', 'B', 'facile'),
(2, 'Quelle méthode permet de vérifier l''intégrité d''un fichier ?', 'Compression', 'Hash (empreinte)', 'Cryptage symétrique', 'Signature numérique', 'B', 'moyenne'),
(2, 'Qu''est-ce qu''une injection SQL ?', 'Une mise à jour de base de données', 'Une faille permettant d''exécuter du code SQL malveillant', 'Un type de sauvegarde', 'Une méthode de cryptage', 'B', 'moyenne'),
(2, 'Quel port est couramment scanné lors d''attaques SSH brute-force ?', '80', '443', '22', '3389', 'C', 'facile'),
(2, 'Que signifie 2FA (Two-Factor Authentication) ?', 'Authentification à deux facteurs', 'Two Files Authentication', 'Transfer File Automatically', 'Technical Firewall Access', 'A', 'facile'),
(2, 'Quel algorithme de cryptage est considéré comme obsolète ?', 'AES-256', 'RSA', 'DES', 'SHA-256', 'C', 'moyenne'),
(2, 'Qu''est-ce qu''un keylogger ?', 'Un outil de diagnostic', 'Un logiciel espion qui enregistre les frappes clavier', 'Un gestionnaire de mots de passe', 'Un système de logs', 'B', 'facile'),
(2, 'Quelle est la longueur recommandée minimum pour un mot de passe sécurisé ?', '4 caractères', '8 caractères', '12 caractères', '20 caractères', 'C', 'facile'),
(2, 'Qu''est-ce qu''un honeypot en sécurité ?', 'Un piège pour attirer les attaquants', 'Un système de sauvegarde', 'Un protocole de cryptage', 'Un type de pare-feu', 'A', 'difficile'),
(2, 'Que fait un VPN ?', 'Accélère la connexion', 'Crée un tunnel crypté pour les communications', 'Bloque les virus', 'Gère les mots de passe', 'B', 'facile'),
(2, 'Qu''est-ce que le principe du moindre privilège ?', 'Donner tous les droits aux utilisateurs', 'Donner uniquement les droits nécessaires', 'Supprimer tous les comptes', 'Crypter tous les fichiers', 'B', 'moyenne'),
(2, 'Quel protocole remplace le Telnet non sécurisé ?', 'FTP', 'HTTP', 'SSH', 'SMTP', 'C', 'facile'),
(2, 'Qu''est-ce qu''une attaque par force brute ?', 'Tester toutes les combinaisons possibles', 'Injecter du code malveillant', 'Intercepter les communications', 'Voler des données physiques', 'A', 'facile');

-- PROGRAMMATION (20 questions)
INSERT INTO questions (id_categorie, texte_question, option_a, option_b, option_c, option_d, reponse_correcte, difficulte) VALUES
(3, 'Quel langage est principalement utilisé pour le développement web côté client ?', 'Python', 'JavaScript', 'Java', 'C++', 'B', 'facile'),
(3, 'Que signifie API ?', 'Application Programming Interface', 'Automatic Program Installation', 'Advanced Programming Instruction', 'Applied Program Integration', 'A', 'facile'),
(3, 'Quelle structure de données suit le principe LIFO (Last In First Out) ?', 'File', 'Pile', 'Liste chaînée', 'Arbre', 'B', 'moyenne'),
(3, 'Quel est le résultat de 5 // 2 en Python ?', '2', '2.5', '3', '1', 'A', 'facile'),
(3, 'Qu''est-ce qu''une fonction récursive ?', 'Une fonction qui ne retourne rien', 'Une fonction qui s''appelle elle-même', 'Une fonction sans paramètres', 'Une fonction obsolète', 'B', 'moyenne'),
(3, 'Quelle méthode HTTP est utilisée pour récupérer des données ?', 'POST', 'GET', 'PUT', 'DELETE', 'B', 'facile'),
(3, 'Qu''est-ce que Git ?', 'Un langage de programmation', 'Un système de gestion de versions', 'Une base de données', 'Un framework web', 'B', 'facile'),
(3, 'Que signifie JSON ?', 'JavaScript Object Notation', 'Java Standard Object Name', 'Joint System Object Network', 'JavaScript Organized Node', 'A', 'facile'),
(3, 'Quelle est la complexité temporelle d''une recherche binaire ?', 'O(n)', 'O(log n)', 'O(n²)', 'O(1)', 'B', 'moyenne'),
(3, 'Qu''est-ce qu''une variable en programmation ?', 'Un fichier de code', 'Un espace mémoire nommé', 'Une fonction', 'Un commentaire', 'B', 'facile'),
(3, 'Quel symbole représente le OU logique en Python ?', '&&', '||', 'or', 'and', 'C', 'facile'),
(3, 'Qu''est-ce qu''un framework ?', 'Un langage de programmation', 'Une structure de base pour développer des applications', 'Un système d''exploitation', 'Un éditeur de code', 'B', 'moyenne'),
(3, 'Que fait la méthode append() en Python ?', 'Supprime un élément', 'Ajoute un élément à la fin d''une liste', 'Trie une liste', 'Inverse une liste', 'B', 'facile'),
(3, 'Qu''est-ce qu''une boucle while ?', 'Une fonction', 'Une structure de contrôle qui répète des instructions', 'Un type de variable', 'Un commentaire', 'B', 'facile'),
(3, 'Quel mot-clé permet de gérer les exceptions en Python ?', 'try', 'catch', 'throw', 'error', 'A', 'facile'),
(3, 'Qu''est-ce que le paradigme orienté objet ?', 'Programmer avec des objets et des classes', 'Programmer avec des fonctions', 'Programmer en assembleur', 'Programmer sans variables', 'A', 'moyenne'),
(3, 'Quelle méthode permet de convertir une chaîne en entier en Python ?', 'str()', 'int()', 'float()', 'bool()', 'B', 'facile'),
(3, 'Qu''est-ce qu''un algorithme de tri ?', 'Un algorithme de recherche', 'Un algorithme qui ordonne des éléments', 'Un algorithme de cryptage', 'Un algorithme de compression', 'B', 'facile'),
(3, 'Que signifie MVC en développement web ?', 'Model View Controller', 'Multiple View Component', 'Master Virtual Container', 'Modern Visual Code', 'A', 'moyenne'),
(3, 'Quel est le symbole du commentaire sur une ligne en Python ?', '//', '#', '/*', '--', 'B', 'facile');

-- SYSTÈME D'EXPLOITATION (20 questions)
INSERT INTO questions (id_categorie, texte_question, option_a, option_b, option_c, option_d, reponse_correcte, difficulte) VALUES
(4, 'Quel est le noyau du système Linux ?', 'Bash', 'Kernel', 'Shell', 'GRUB', 'B', 'facile'),
(4, 'Quelle commande Linux permet de lister les fichiers ?', 'cd', 'ls', 'pwd', 'mkdir', 'B', 'facile'),
(4, 'Que signifie chmod en Linux ?', 'Change mode (modifier les permissions)', 'Check mode', 'Create module', 'Clear memory', 'A', 'moyenne'),
(4, 'Quel système de fichiers est natif à Windows ?', 'ext4', 'NTFS', 'HFS+', 'ZFS', 'B', 'facile'),
(4, 'Quelle commande permet de changer de répertoire ?', 'ls', 'cd', 'pwd', 'cat', 'B', 'facile'),
(4, 'Qu''est-ce qu''un processus en informatique ?', 'Un fichier texte', 'Un programme en cours d''exécution', 'Un dossier', 'Un périphérique', 'B', 'facile'),
(4, 'Quelle commande affiche les processus en cours sous Linux ?', 'ls', 'ps', 'cd', 'cat', 'B', 'facile'),
(4, 'Que signifie sudo en Linux ?', 'Super User Do', 'System User Delete', 'Secure Upload Directory', 'Save User Data', 'A', 'facile'),
(4, 'Quel fichier contient les mots de passe hachés sous Linux ?', '/etc/passwd', '/etc/shadow', '/etc/hosts', '/etc/group', 'B', 'moyenne'),
(4, 'Quelle commande permet de copier un fichier en Linux ?', 'mv', 'cp', 'rm', 'ln', 'B', 'facile'),
(4, 'Qu''est-ce qu''un shell ?', 'Un fichier de configuration', 'Une interface en ligne de commande', 'Un pare-feu', 'Un éditeur de texte', 'B', 'facile'),
(4, 'Quelle touche permet d''annuler une commande en cours sous Linux ?', 'Ctrl+Z', 'Ctrl+C', 'Ctrl+X', 'Ctrl+D', 'B', 'facile'),
(4, 'Que fait la commande grep ?', 'Recherche des motifs dans des fichiers', 'Supprime des fichiers', 'Copie des fichiers', 'Compresse des fichiers', 'A', 'moyenne'),
(4, 'Quel est le répertoire racine sous Linux ?', '/root', '/', '/home', '/usr', 'B', 'facile'),
(4, 'Quelle commande permet de voir l''utilisation du disque ?', 'du', 'df', 'ls', 'pwd', 'B', 'facile'),
(4, 'Qu''est-ce qu''un daemon sous Linux ?', 'Un virus', 'Un processus en arrière-plan', 'Un fichier système', 'Un utilisateur', 'B', 'moyenne'),
(4, 'Quelle commande permet de créer un répertoire ?', 'touch', 'mkdir', 'rmdir', 'cd', 'B', 'facile'),
(4, 'Que signifie le symbole ~ sous Linux ?', 'Répertoire système', 'Répertoire personnel', 'Répertoire racine', 'Répertoire temporaire', 'B', 'facile'),
(4, 'Quelle commande permet de tuer un processus ?', 'stop', 'kill', 'end', 'quit', 'B', 'facile'),
(4, 'Qu''est-ce que le swap sous Linux ?', 'Un système de fichiers', 'Une mémoire d''échange sur disque', 'Un pare-feu', 'Un gestionnaire de paquets', 'B', 'moyenne');

-- BASE DE DONNÉES (20 questions)
INSERT INTO questions (id_categorie, texte_question, option_a, option_b, option_c, option_d, reponse_correcte, difficulte) VALUES
(5, 'Que signifie SQL ?', 'Structured Query Language', 'System Query Language', 'Simple Question List', 'Secure Query Logic', 'A', 'facile'),
(5, 'Quelle commande permet de récupérer des données en SQL ?', 'GET', 'SELECT', 'RETRIEVE', 'FETCH', 'B', 'facile'),
(5, 'Qu''est-ce qu''une clé primaire ?', 'Une clé de cryptage', 'Un identifiant unique pour chaque ligne', 'Un mot de passe', 'Une sauvegarde', 'B', 'facile'),
(5, 'Quelle clause permet de filtrer les résultats en SQL ?', 'FROM', 'WHERE', 'SELECT', 'ORDER BY', 'B', 'facile'),
(5, 'Que fait la commande INSERT en SQL ?', 'Modifie des données', 'Ajoute des données', 'Supprime des données', 'Recherche des données', 'B', 'facile'),
(5, 'Qu''est-ce qu''une jointure (JOIN) en SQL ?', 'Une sauvegarde', 'Une opération qui combine des tables', 'Une suppression de données', 'Une modification de structure', 'B', 'moyenne'),
(5, 'Quelle commande supprime des données en SQL ?', 'REMOVE', 'DROP', 'DELETE', 'CLEAR', 'C', 'facile'),
(5, 'Que signifie CRUD en base de données ?', 'Create Read Update Delete', 'Copy Read Update Download', 'Create Restore Upload Delete', 'Connect Read Update Drop', 'A', 'facile'),
(5, 'Qu''est-ce qu''une clé étrangère ?', 'Une clé de cryptage', 'Une référence vers une clé primaire d''une autre table', 'Un mot de passe', 'Une sauvegarde', 'B', 'moyenne'),
(5, 'Quelle commande crée une nouvelle table en SQL ?', 'NEW TABLE', 'CREATE TABLE', 'MAKE TABLE', 'INSERT TABLE', 'B', 'facile'),
(5, 'Qu''est-ce qu''une base de données NoSQL ?', 'Une base de données sans SQL', 'Une base de données non relationnelle', 'Une base de données sécurisée', 'Une base de données obsolète', 'B', 'moyenne'),
(5, 'Quelle clause permet de trier les résultats en SQL ?', 'SORT BY', 'ORDER BY', 'ARRANGE BY', 'FILTER BY', 'B', 'facile'),
(5, 'Que fait la commande UPDATE en SQL ?', 'Ajoute des données', 'Modifie des données existantes', 'Supprime des données', 'Crée une table', 'B', 'facile'),
(5, 'Qu''est-ce qu''un index en base de données ?', 'Un pointeur', 'Une structure pour accélérer les recherches', 'Une sauvegarde', 'Une table temporaire', 'B', 'moyenne'),
(5, 'Quelle fonction compte le nombre de lignes en SQL ?', 'SUM()', 'COUNT()', 'TOTAL()', 'NUMBER()', 'B', 'facile'),
(5, 'Que signifie ACID en base de données ?', 'Atomicity Consistency Isolation Durability', 'Automatic Create Insert Delete', 'Advanced Connection Interface Data', 'Access Control Identity Database', 'A', 'difficile'),
(5, 'Quelle commande supprime une table complète ?', 'DELETE TABLE', 'REMOVE TABLE', 'DROP TABLE', 'CLEAR TABLE', 'C', 'facile'),
(5, 'Qu''est-ce qu''une transaction en base de données ?', 'Un transfert de fichiers', 'Une séquence d''opérations traitée comme une unité', 'Une sauvegarde', 'Une connexion réseau', 'B', 'moyenne'),
(5, 'Quelle clause regroupe les résultats en SQL ?', 'COLLECT BY', 'GROUP BY', 'MERGE BY', 'GATHER BY', 'B', 'moyenne'),
(5, 'Qu''est-ce que MongoDB ?', 'Une base de données SQL', 'Une base de données NoSQL orientée documents', 'Un système d''exploitation', 'Un langage de programmation', 'B', 'moyenne');
