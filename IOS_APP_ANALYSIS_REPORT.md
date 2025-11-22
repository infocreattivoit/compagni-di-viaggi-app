# Report Analisi Funzionalità - App iOS "Compagni di Viaggi"

## Panoramica Progetto

**Nome**: Compagni di Viaggi
**Descrizione**: Piattaforma per trovare compagni di viaggio e organizzare avventure insieme
**Obiettivo**: Sviluppare un'app iOS nativa che replichi tutte le funzionalità del sito web

---

## 1. ARCHITETTURA E TECNOLOGIE

### Backend Esistente
- **Linguaggio**: PHP 7.4+ (Pattern MVC)
- **Database**: MySQL 5.7+
- **API**: Necessità di sviluppare API REST/JSON per l'app mobile
- **Autenticazione**: Session-based (da convertire in JWT per mobile)
- **Upload**: Sistema di upload per immagini (profili, viaggi, verifiche)

### Tecnologie Consigliate per iOS
- **Linguaggio**: Swift 5.x / SwiftUI
- **Architettura**: MVVM (Model-View-ViewModel)
- **Networking**: URLSession / Alamofire
- **Database Locale**: Core Data / Realm
- **Autenticazione**: JWT Tokens
- **Immagini**: SDWebImage / Kingfisher per caching
- **Real-time**: WebSockets o Long Polling per chat
- **Notifiche**: Push Notifications (APNs)

---

## 2. SCHEMA DATABASE

### Tabelle Principali (13 totali)

1. **users** - Profili utenti
   - Campi: id, email, password_hash, username, first_name, last_name, bio, profile_photo, is_verified, date_of_birth, gender, city, country, reputation_score, total_trips

2. **user_preferences** - Preferenze di viaggio
   - Campi: travel_style, accommodation_type, food_preference, budget_level, smoking, pets

3. **user_languages** - Lingue parlate
   - Campi: language_code, language_name, proficiency

4. **user_badges** - Badge ottenuti
   - Campi: badge_type, badge_name, badge_icon, earned_at

5. **travel_posts** - Post dei viaggi
   - Campi: creator_id, title, description, destination, country, start_date, end_date, travel_type, budget_level, estimated_cost, max_participants, current_participants, status, cover_image

6. **travel_participants** - Partecipanti ai viaggi
   - Campi: travel_post_id, user_id, status (pending/accepted/rejected/left), join_message

7. **reviews** - Recensioni reciproche
   - Campi: travel_post_id, reviewer_id, reviewed_id, punctuality_score, group_spirit_score, respect_score, adaptability_score, comment

8. **chat_groups** - Gruppi chat
   - Campi: travel_post_id, group_name, created_by, is_active

9. **chat_group_members** - Membri dei gruppi
   - Campi: chat_group_id, user_id, is_admin

10. **chat_messages** - Messaggi
    - Campi: chat_group_id, sender_id, message, created_at, is_read

11. **featured_stories** - Storie in evidenza
    - Campi: travel_post_id, user_id, title, story, cover_image, is_featured, views_count, likes_count

---

## 3. FUNZIONALITÀ DETTAGLIATE DA IMPLEMENTARE

### 3.1 AUTENTICAZIONE E REGISTRAZIONE

#### Registrazione Utente
- **Schermata**: Form registrazione con validazione
- **Campi obbligatori**:
  - Email (con validazione formato)
  - Password (minimo caratteri definito in config)
  - Conferma password
  - Username (minimo 3 caratteri, univoco)
  - Nome e Cognome
  - Data di nascita (validazione età minima 18 anni)
  - Genere (male/female/other/prefer_not_to_say)
  - Città e Paese (opzionali)
- **Validazioni**:
  - Email univoca nel sistema
  - Username univoco
  - Verifica età >= 18 anni
  - Password match confirmation
- **Post-registrazione**:
  - Assegnazione automatica badge "Early Adopter"
  - Auto-login
  - Redirect a "Completa Profilo"

#### Login
- **Campi**: Email e Password
- **Funzionalità**:
  - Autenticazione con credenziali
  - Session regeneration per sicurezza
  - Update last_login timestamp
  - Storage JWT token per sessioni future
  - Opzione "Ricordami" (biometrics)

#### Logout
- **Azioni**:
  - Cancellazione token locale
  - Invalidazione sessione server
  - Pulizia dati sensibili

#### Completa Profilo (primo accesso)
- **Sezioni**:
  - Bio personale (textarea)
  - Stili di viaggio preferiti (multi-select):
    - Avventura, Mare, Città, Smart-working, Relax, Party, Cultura, Natura
  - Tipo di alloggio preferito: hostel, hotel, camper, airbnb
  - Preferenze alimentari: vegan, vegetarian, omnivore, halal, kosher
  - Budget level: low, medium, high
  - Fumatore: Si/No
  - Animali domestici: Si/No
  - Lingue parlate (multi-select con livello):
    - Lingua + Livello (basic, intermediate, fluent, native)

---

### 3.2 HOMEPAGE E NAVIGAZIONE

#### Schermata Homepage (Non autenticato)
- **Sezione Hero**:
  - Titolo principale
  - Sottotitolo descrittivo
  - Search bar veloce:
    - Campo destinazione
    - Date picker (data inizio)
    - Dropdown tipo di viaggio
    - Bottone "Cerca"

- **Come Funziona** (4 card):
  - 👤 Crea il tuo profilo
  - 🔍 Cerca e scopri
  - 💬 Connettiti
  - ✈️ Parti insieme

- **Viaggi Disponibili**:
  - Grid/List di ultimi 6 viaggi
  - Per ogni viaggio mostrare:
    - Cover image (o gradient default)
    - Badge tipo viaggio con emoji
    - Titolo
    - Destinazione e paese (con 📍)
    - Data inizio (con 📅)
    - Descrizione (max 120 caratteri)
    - Avatar + nome creatore
    - Posti liberi disponibili
    - Bottone "Vedi dettagli"
  - Link "Vedi tutti" → vai a lista completa

- **Viaggiatori in Evidenza**:
  - Grid di 6 utenti featured
  - Per ogni utente:
    - Avatar (o iniziale se mancante)
    - Badge verificato se is_verified
    - Nome (nome + iniziale cognome)
    - Location (città)
    - Rating stelle + numero viaggi
    - Bottone "Vedi profilo"
  - Link "Scopri altri"

- **CTA Section**:
  - "Pronto a partire per la tua prossima avventura?"
  - Bottone "Registrati Ora"

#### Schermata Homepage (Autenticato)
- Redirect automatico a Dashboard
- Oppure mostrare viaggi consigliati in base alle preferenze

#### Navigazione Bottom Tab Bar
- **Home/Dashboard** (icona casa)
- **Viaggi** (icona mappa/aereo)
- **Chat** (icona messaggio + badge notifiche)
- **Profilo** (icona utente)

---

### 3.3 DASHBOARD UTENTE

#### Schermata Dashboard (post-login)
- **Header**:
  - Benvenuto [Nome]
  - Avatar utente
  - Quick stats: reputazione, badge count, viaggi completati

- **I Miei Viaggi** (Tab o sezioni):
  - Viaggi creati da me (status: planning, confirmed, in_progress, completed)
  - Viaggi a cui partecipo (status partecipazione)
  - Opzione per creare nuovo viaggio (FAB button)

- **Recensioni da Fare**:
  - Lista viaggi completati che richiedono recensione
  - Per ogni viaggio: nome viaggio + lista partecipanti da recensire
  - Badge contatore rosso se pending reviews > 0

- **Viaggi Consigliati**:
  - Basati su preferenze utente (travel_style)
  - Solo viaggi con posti disponibili
  - Max 6 risultati

- **Notifiche Recenti**:
  - Richieste di partecipazione ai miei viaggi
  - Accettazioni/rifiuti alle mie richieste
  - Nuovi messaggi nelle chat

---

### 3.4 GESTIONE PROFILO

#### Visualizza Profilo (proprio o altri utenti)
- **Header**:
  - Cover image (opzionale)
  - Avatar/foto profilo
  - Nome completo
  - Username
  - Badge verificato se is_verified
  - Location (città, paese)

- **Statistiche**:
  - ⭐ Reputation score (media recensioni)
  - 🎒 Numero viaggi totali
  - Badge ottenuti (con icone)

- **Sezione Bio**:
  - Testo biografico

- **Preferenze di Viaggio**:
  - Stili preferiti (con badge/chip)
  - Tipo alloggio
  - Preferenze cibo
  - Budget level
  - Fumatore/Non fumatore
  - Animali Si/No

- **Lingue Parlate**:
  - Lista lingue con livello (basic/intermediate/fluent/native)

- **Recensioni Ricevute**:
  - Statistiche aggregate:
    - Media puntualità
    - Media spirito di gruppo
    - Media rispetto
    - Media adattabilità
  - Lista ultime 5 recensioni con commenti
  - Link "Vedi tutte le recensioni"

- **Viaggi Creati**:
  - Grid/lista viaggi organizzati da questo utente

- **Viaggi Partecipati**:
  - Grid/lista viaggi a cui ha partecipato

- **Azioni** (se profilo altrui):
  - Bottone "Invia messaggio" (se già in viaggio insieme)
  - Visualizza recensioni complete

- **Azioni** (se proprio profilo):
  - Bottone "Modifica Profilo"
  - Bottone "Impostazioni"

#### Modifica Profilo
- **Campi modificabili**:
  - Foto profilo (camera/galleria)
  - Nome e cognome
  - Bio
  - Data di nascita
  - Genere
  - Città e paese
  - Preferenze di viaggio (tutti i campi)
  - Lingue (add/remove)
  - Password (sezione separata)

- **Documento Verifica**:
  - Upload documento identità per verifica profilo
  - Stato verifica (pending/approved)

#### Esplora Viaggiatori
- **Schermata ricerca utenti**:
  - Search bar (nome/username)
  - Filtri:
    - Stile di viaggio
    - Lingua parlata
  - Grid risultati con:
    - Avatar
    - Nome
    - Location
    - Rating
    - Badge verificato
    - Bottone "Vedi profilo"

---

### 3.5 GESTIONE VIAGGI

#### Lista Viaggi (Bacheca)
- **Filtri Ricerca**:
  - Destinazione (text search)
  - Data inizio (date picker)
  - Data fine (date picker)
  - Tipo di viaggio (dropdown):
    - Avventura, Mare, Smart-working, Città, Relax, Party, Cultura, Natura
  - Budget level (low/medium/high)
  - Solo posti disponibili (toggle)

- **Risultati**:
  - Grid/List view con card viaggi
  - Paginazione (12 items per pagina)
  - Per ogni viaggio mostrare tutti i dettagli come homepage

- **Sorting**:
  - Più recenti
  - Data partenza più vicina
  - Posti disponibili

#### Dettaglio Viaggio
- **Header**:
  - Cover image fullscreen (swipeable se gallery)
  - Titolo viaggio
  - Badge tipo viaggio
  - Status badge (planning/confirmed/in_progress/completed/cancelled)

- **Informazioni Principali**:
  - 📍 Destinazione completa (città, paese)
  - 📅 Date (inizio - fine) + badge "Date flessibili" se is_flexible
  - 👥 Partecipanti (current/max) con progressbar
  - 💰 Budget level + costo stimato (se presente)
  - 🏨 Tipo alloggio (se specificato)

- **Descrizione Completa**:
  - Testo description del viaggio

- **Organizzatore**:
  - Avatar + nome
  - Reputation score
  - Numero viaggi organizzati
  - Bottone "Vedi profilo"

- **Partecipanti Accettati**:
  - Lista orizzontale avatar
  - Tap su avatar → vai a profilo
  - Numero totale partecipanti

- **Sezione Richieste Pending** (solo se sei creator):
  - Lista utenti in pending
  - Per ogni richiesta:
    - Avatar + nome
    - Messaggio di presentazione
    - Bottoni "Accetta" / "Rifiuta"

- **Azioni Utente**:
  - **Se non partecipante**:
    - Bottone "Richiedi di partecipare" → modale con textarea per messaggio
    - Check posti disponibili prima di richiedere

  - **Se partecipante pending**:
    - Badge "Richiesta in attesa"
    - Bottone "Annulla richiesta"

  - **Se partecipante accettato**:
    - Badge "Partecipante"
    - Bottone "Apri chat gruppo"
    - Bottone "Lascia viaggio" (se non creator)

  - **Se creator**:
    - Bottone "Modifica viaggio"
    - Bottone "Elimina viaggio" (con conferma)
    - Bottone "Apri chat gruppo"
    - Dropdown cambio status:
      - Planning → Confirmed
      - Confirmed → In Progress
      - In Progress → Completed
      - Any → Cancelled

#### Crea Viaggio
- **Form Multi-step** (3 step):

**Step 1: Informazioni Base**
- Titolo (min 5 caratteri)
- Descrizione (min 20 caratteri, max 2000)
- Cover image (opzionale, camera/gallery)

**Step 2: Destinazione e Date**
- Destinazione (città)
- Paese (dropdown)
- Data inizio (date picker, solo future)
- Data fine (date picker, dopo inizio)
- Date flessibili (toggle)
- Tipo viaggio (dropdown)

**Step 3: Dettagli e Partecipanti**
- Budget level (low/medium/high)
- Costo stimato (opzionale, numero)
- Numero max partecipanti (default 5)
- Tipo alloggio (opzionale)

- **Validazioni**:
  - Tutti i campi obbligatori
  - Date nel futuro
  - Data fine dopo data inizio
  - Titolo e descrizione lunghezza corretta

- **Creazione**:
  - POST a API
  - Al successo → redirect a dettaglio viaggio
  - Creator automaticamente partecipante

#### Modifica Viaggio
- **Form pre-compilato** con tutti i dati attuali
- Stessi campi di creazione
- Campo aggiuntivo: Status del viaggio
- Solo creator può modificare
- Cambio cover image (mantieni vecchia se non cambiata)

#### Elimina Viaggio
- Solo creator
- Modale conferma con messaggio di warning
- Eliminazione in cascade (partecipanti, chat, messaggi)

---

### 3.6 SISTEMA PARTECIPANTI

#### Richiedi Partecipazione
- **Modale/Schermata**:
  - Messaggio di presentazione (textarea, opzionale ma consigliato)
  - Bottone "Invia richiesta"

- **Backend**:
  - Check posti disponibili
  - Check se già partecipante
  - Crea record in travel_participants con status 'pending'
  - Notifica push al creator

#### Gestione Richieste (Creator)
- **Notifica** quando nuova richiesta
- **Vista lista pending**:
  - Avatar utente
  - Nome + reputation score
  - Messaggio presentazione
  - Link a profilo utente
  - Bottoni "Accetta" / "Rifiuta"

- **Accetta**:
  - Check posti ancora disponibili
  - Update status → 'accepted'
  - Increment current_participants
  - Aggiungi utente a chat_group
  - Notifica push all'utente

- **Rifiuta**:
  - Update status → 'rejected'
  - Notifica push all'utente

#### Lascia Viaggio
- Solo partecipanti (non creator)
- Modale conferma
- Update status → 'left'
- Decrement current_participants
- Rimuovi da chat_group

---

### 3.7 SISTEMA CHAT

#### Lista Chat
- **Schermata Chat Groups**:
  - Lista tutti i gruppi chat dell'utente
  - Per ogni gruppo mostrare:
    - Nome gruppo (es. "Viaggio a Bali 2024")
    - Ultimo messaggio preview
    - Timestamp ultimo messaggio
    - Badge contatore messaggi non letti
    - Avatar gruppo (o cover viaggio)
  - Ordinati per ultimo messaggio (più recente prima)
  - Pull to refresh

#### Chat Gruppo
- **Header**:
  - Nome gruppo
  - Numero membri
  - Bottone info → mostra dettagli viaggio + lista membri

- **Messaggi**:
  - Scrollview messaggi (reverse chronological)
  - Auto-scroll al fondo quando apri chat
  - Per ogni messaggio:
    - Avatar mittente (se non proprio messaggio)
    - Nome mittente
    - Testo messaggio
    - Timestamp (HH:MM)
    - Bubble design (differente per propri messaggi vs altri)
  - Carica ultimi 50 messaggi
  - Load more scrolling up (infinite scroll)

- **Input Area**:
  - TextField messaggio (multi-line, max 2000 caratteri)
  - Bottone Send
  - Character counter

- **Real-time Updates**:
  - Long polling ogni 3 secondi per nuovi messaggi
  - Alternative: WebSocket per true real-time
  - Mostra "Sta scrivendo..." se implementato

- **Anti-Spam**:
  - Backend check SPAM_THRESHOLD (max 10 messaggi in timeframe)
  - Mostra errore se limite superato

- **Notifiche**:
  - Push notification per nuovi messaggi
  - Badge icon su tab Chat
  - Mark as read quando apri chat

#### Accesso Chat
- Solo partecipanti accepted + creator possono accedere
- Chat creata automaticamente con primo viaggio
- Nuovi partecipanti accepted aggiunti automaticamente

---

### 3.8 SISTEMA RECENSIONI

#### Recensioni da Fare
- **Trigger**: Quando viaggio passa a status 'completed'
- **Dashboard sezione**:
  - Lista viaggi completati con recensioni pendenti
  - Per ogni viaggio:
    - Nome viaggio
    - Data
    - Lista partecipanti da recensire (escluso se stesso)
    - Bottone "Recensisci"

#### Lascia Recensione
- **Schermata Form**:
  - Header: Nome viaggio + Nome utente da recensire
  - Avatar e profilo utente recensito

- **4 Criteri di Valutazione** (1-5 stelle ciascuno):
  - ⏰ Puntualità
  - 🤝 Spirito di gruppo
  - 🫡 Rispetto degli altri
  - 🔄 Capacità di adattamento

- **Componente Star Rating**:
  - 5 stelle interattive
  - Tap per selezionare
  - Highlight stelle selezionate

- **Commento Opzionale**:
  - Textarea (max 1000 caratteri)
  - Placeholder incoraggiante

- **Validazioni**:
  - Tutte e 4 le valutazioni obbligatorie (1-5)
  - Check che utente può recensire (stesso viaggio completato)
  - Check recensione non già esistente (unique constraint)

- **Submit**:
  - POST a API
  - Calcolo automatico reputation_score backend
  - Notifica push all'utente recensito
  - Redirect a profilo utente recensito

#### Visualizza Recensioni
- **Nel profilo utente**:
  - **Stats aggregate**:
    - Media globale (tutte le 4 metriche insieme)
    - Media per ogni singolo criterio con progressbar
    - Numero totale recensioni ricevute

  - **Lista recensioni**:
    - Per ogni recensione:
      - Avatar + nome recensore
      - Viaggio di riferimento
      - 4 rating stars visuali
      - Commento (se presente)
      - Data recensione
    - Pagination o infinite scroll
    - Ordinamento: più recenti prima

- **Calcolo Reputation Score**:
  - Media di tutte le medie delle recensioni ricevute
  - Update automatico in tabella users
  - Range 0.00 - 5.00

---

### 3.9 SISTEMA BADGE

#### Badge Disponibili
- **early_adopter** 🌟 - Assegnato alla registrazione
- **travel_master** 🎒 - 10+ viaggi completati
- **verified** ✓ - Profilo verificato con documento
- **social_butterfly** 🦋 - 50+ messaggi chat
- **explorer** 🗺️ - 5+ paesi visitati
- **organizer** 📋 - 5+ viaggi organizzati
- (Altri badge custom da definire)

#### Assegnazione Badge
- **Automatica**:
  - Check condizioni dopo ogni azione rilevante
  - Award badge se condizioni soddisfatte
  - Notifica push "Nuovo badge ottenuto!"

- **Visualizzazione**:
  - Nel profilo utente (sezione badge)
  - Grid o lista con icona + nome + data ottenimento
  - Badge speciali con animazione (lottie/shimmer)

---

### 3.10 RICERCA E FILTRI

#### Ricerca Globale
- **Search Bar** (nella tab Viaggi):
  - Placeholder: "Cerca destinazione..."
  - Real-time search (debounce 300ms)
  - Cerca in: destination, country, title, description

#### Filtri Avanzati
- **Modale/Schermata filtri**:
  - Destinazione (text input)
  - Date range (from/to date pickers)
  - Tipo viaggio (multi-select chips)
  - Budget level (slider o segmented control)
  - Solo posti disponibili (toggle)
  - Ordinamento:
    - Data creazione (più recente)
    - Data partenza (più vicina)
    - Posti disponibili (più posti)

- **Applicazione filtri**:
  - Bottone "Applica" → chiudi modale + refresh lista
  - Bottone "Reset" → pulisci tutti i filtri
  - Badge contatore su icona filtri se filtri attivi

#### Ricerca Viaggiatori
- **Search bar** in "Esplora Viaggiatori":
  - Cerca in: username, first_name, last_name

- **Filtri**:
  - Stile viaggio preferito
  - Lingua parlata
  - Città/Paese

---

### 3.11 NOTIFICHE PUSH

#### Tipi di Notifiche
1. **Nuova richiesta di partecipazione** (a creator)
   - Titolo: "Nuova richiesta!"
   - Body: "[Nome] vuole unirsi a [Viaggio]"
   - Deep link: Dettaglio viaggio

2. **Richiesta accettata** (a richiedente)
   - Titolo: "Richiesta accettata!"
   - Body: "Sei stato accettato per [Viaggio]"
   - Deep link: Dettaglio viaggio

3. **Richiesta rifiutata** (a richiedente)
   - Titolo: "Richiesta rifiutata"
   - Body: "La tua richiesta per [Viaggio] è stata rifiutata"
   - Deep link: Lista viaggi

4. **Nuovo messaggio in chat**
   - Titolo: "[Nome mittente] - [Nome gruppo]"
   - Body: Anteprima messaggio
   - Deep link: Chat gruppo

5. **Nuova recensione ricevuta**
   - Titolo: "Nuova recensione!"
   - Body: "[Nome] ti ha recensito per [Viaggio]"
   - Deep link: Profilo proprio

6. **Reminder recensioni da fare**
   - Titolo: "Hai recensioni da completare"
   - Body: "Valuta i tuoi compagni di viaggio"
   - Deep link: Dashboard recensioni

7. **Cambio status viaggio**
   - Titolo: "Aggiornamento viaggio"
   - Body: "[Viaggio] è ora [Status]"
   - Deep link: Dettaglio viaggio

8. **Nuovo badge ottenuto**
   - Titolo: "Nuovo badge! 🎉"
   - Body: "Hai ottenuto il badge [Nome Badge]"
   - Deep link: Profilo proprio

#### Implementazione
- APNs (Apple Push Notification service)
- Device token registration su login
- Backend: invio notifiche via APNs HTTP/2 API
- Gestione permission request iOS
- Badge count su app icon per messaggi non letti
- In-app notifications quando app è in foreground

---

### 3.12 UPLOAD E MEDIA

#### Tipi di Upload
1. **Foto Profilo**:
   - Sorgente: Camera o Photo Library
   - Formato: JPG, PNG
   - Max size: 5MB
   - Resize automatico: 500x500px
   - Crop quadrato

2. **Cover Viaggio**:
   - Sorgente: Camera o Photo Library
   - Formato: JPG, PNG
   - Max size: 10MB
   - Aspect ratio: 16:9 suggerito
   - Resize automatico per performance

3. **Documento Verifica**:
   - Sorgente: Camera o Photo Library o Document Scanner
   - Formato: JPG, PNG, PDF
   - Max size: 10MB
   - Info: "Carica un documento d'identità valido"

#### Gestione Media
- **Image Picker**:
  - UIImagePickerController o PHPicker
  - Opzione Camera / Library
  - Crop interface per profilo

- **Compression**:
  - Comprimi prima dell'upload
  - Qualità: 0.7-0.8 per JPG

- **Upload**:
  - Multipart/form-data POST
  - Progress indicator durante upload
  - Retry automatico se fallisce

- **Caching**:
  - SDWebImage per download e cache automatica
  - Placeholder durante loading
  - Lazy loading nelle liste

---

### 3.13 IMPOSTAZIONI E PREFERENZE

#### Schermata Impostazioni
- **Sezione Account**:
  - Email (readonly)
  - Username (readonly)
  - Cambia password
  - Elimina account (con doppia conferma)

- **Sezione Notifiche**:
  - Push notifications (on/off globale)
  - Notifiche richieste (on/off)
  - Notifiche chat (on/off)
  - Notifiche recensioni (on/off)
  - Suoni e vibrazione

- **Sezione Privacy**:
  - Profilo pubblico/privato
  - Mostra email (si/no)
  - Mostra età (si/no)

- **Sezione Preferenze App**:
  - Lingua interfaccia (italiano/inglese)
  - Tema (chiaro/scuro/auto)
  - Unità di misura (€/$/£)

- **Sezione Supporto**:
  - FAQ
  - Contatta supporto
  - Termini e condizioni
  - Privacy policy
  - Versione app

- **Logout**:
  - Bottone rosso "Esci"
  - Conferma logout

---

### 3.14 FUNZIONALITÀ OFFLINE

#### Dati Locali (Core Data / Realm)
- **Cache**:
  - Profilo utente corrente
  - Ultimi viaggi visualizzati
  - Ultime chat e messaggi
  - Immagini scaricate

- **Sync**:
  - Auto-sync quando connessione disponibile
  - Conflict resolution per messaggi
  - Queue azioni offline (es. invio messaggio)

#### Offline Mode
- **Indicator**:
  - Banner "Nessuna connessione" quando offline
  - Nascondi quando online torna

- **Funzionalità Limitate**:
  - Visualizza dati cached
  - NO creazione/modifica contenuti
  - NO invio messaggi (queue)
  - Mostra messaggio esplicativo

---

### 3.15 SICUREZZA

#### Autenticazione
- **JWT Tokens**:
  - Access token (breve durata, es. 1h)
  - Refresh token (lunga durata, es. 30 giorni)
  - Stored in Keychain (iOS secure storage)

- **Biometrics**:
  - Face ID / Touch ID per login veloce
  - Opzionale, attivabile in impostazioni

#### API Security
- **HTTPS Only**:
  - Tutte le chiamate API su HTTPS
  - Certificate pinning (opzionale ma consigliato)

- **Headers**:
  - Authorization: Bearer {token}
  - Content-Type: application/json

- **Validation**:
  - Client-side validation (UX)
  - Server-side validation (security)
  - Sanitizzazione input

#### Data Protection
- **Keychain**:
  - Token authentication
  - Password (se "ricordami")

- **Encryption**:
  - Local database encryption
  - Secure communication (TLS 1.2+)

---

## 4. API ENDPOINTS NECESSARI

### Autenticazione
```
POST   /api/auth/register
POST   /api/auth/login
POST   /api/auth/logout
POST   /api/auth/refresh-token
POST   /api/auth/forgot-password
POST   /api/auth/reset-password
```

### Utenti
```
GET    /api/users/me
PUT    /api/users/me
GET    /api/users/{id}
GET    /api/users/featured
GET    /api/users/search
POST   /api/users/me/avatar
POST   /api/users/me/verify-document
GET    /api/users/{id}/reviews
GET    /api/users/{id}/badges
POST   /api/users/me/preferences
PUT    /api/users/me/preferences/{id}
DELETE /api/users/me/preferences/{id}
POST   /api/users/me/languages
DELETE /api/users/me/languages/{id}
```

### Viaggi
```
GET    /api/travels
GET    /api/travels/{id}
POST   /api/travels
PUT    /api/travels/{id}
DELETE /api/travels/{id}
GET    /api/travels/{id}/participants
POST   /api/travels/{id}/join
PUT    /api/travels/{id}/participants/{userId}  (accept/reject)
DELETE /api/travels/{id}/leave
GET    /api/users/me/travels  (created)
GET    /api/users/me/travels/joined
```

### Chat
```
GET    /api/chat/groups
GET    /api/chat/groups/{id}
GET    /api/chat/groups/{id}/messages
POST   /api/chat/groups/{id}/messages
GET    /api/chat/groups/{id}/members
GET    /api/chat/unread-count
PUT    /api/chat/groups/{id}/mark-read
```

### Recensioni
```
GET    /api/reviews/pending
GET    /api/reviews/users/{id}
POST   /api/reviews
GET    /api/reviews/users/{id}/stats
```

### Badge
```
GET    /api/badges
GET    /api/users/{id}/badges
```

### Upload
```
POST   /api/upload/profile-photo
POST   /api/upload/travel-cover
POST   /api/upload/verification-document
```

### Notifiche
```
POST   /api/notifications/register-device
DELETE /api/notifications/unregister-device
GET    /api/notifications
PUT    /api/notifications/{id}/read
```

---

## 5. DESIGN E UX

### Design System

#### Colori (da CSS)
```
Primary: #667eea (viola/blu)
Secondary: #764ba2 (viola scuro)
Success: #48bb78 (verde)
Error: #f56565 (rosso)
Warning: #ed8936 (arancione)
Info: #4299e1 (blu)

Background: #ffffff (light mode)
Background Secondary: #f7fafc
Text Primary: #2d3748
Text Secondary: #718096
Border: #e2e8f0
```

#### Tipografia
- **Font**: SF Pro (iOS system font) o Poppins se custom
- **Sizes**:
  - H1: 28pt Bold
  - H2: 22pt Semibold
  - H3: 18pt Semibold
  - Body: 16pt Regular
  - Caption: 14pt Regular
  - Small: 12pt Regular

#### Spacing
- 4pt grid system
- Padding standard: 16pt
- Card spacing: 12pt
- Section spacing: 24pt

#### Components
- **Buttons**:
  - Primary: Filled, rounded 8pt
  - Secondary: Outline, rounded 8pt
  - Heights: 44pt (touch target)

- **Cards**:
  - Shadow: 0 2pt 8pt rgba(0,0,0,0.1)
  - Corner radius: 12pt
  - Padding: 16pt

- **Forms**:
  - Input height: 44pt
  - Corner radius: 8pt
  - Border: 1pt solid border color
  - Focus: Primary color border

### Schermate Principali (Wireframe)
1. Splash Screen / Onboarding
2. Login / Register
3. Complete Profile
4. Dashboard (Tab 1)
5. Travels List (Tab 2)
6. Travel Detail
7. Create Travel
8. Chat List (Tab 3)
9. Chat Detail
10. Profile (Tab 4)
11. Edit Profile
12. User Profile (altri)
13. Review Form
14. Filters Modal
15. Settings

---

## 6. PRIORITÀ SVILUPPO

### FASE 1 - MVP (Minimum Viable Product)
**Durata stimata: 6-8 settimane**

- Setup progetto iOS (SwiftUI + MVVM)
- Sviluppo API backend REST
- Autenticazione (Register, Login, JWT)
- Profilo utente (Visualizza, Modifica base)
- Lista viaggi con filtri base
- Dettaglio viaggio
- Crea viaggio (form semplificato)
- Richiedi partecipazione
- Gestione partecipanti (accept/reject)
- Chat base (senza real-time)
- Design system e UI base

**Deliverable**: App funzionante con flusso completo per creare viaggio, richiedere partecipazione e chattare.

### FASE 2 - Core Features
**Durata stimata: 4-6 settimane**

- Sistema recensioni completo
- Dashboard avanzata con stats
- Profilo completo (preferenze, lingue, badge)
- Upload foto (profilo, cover viaggio)
- Chat real-time (WebSocket o polling migliorato)
- Notifiche push base
- Ricerca avanzata e filtri completi
- Badge system
- Homepage con featured

**Deliverable**: App completa con tutte le funzionalità principali del sito.

### FASE 3 - Polish & Advanced
**Durata stimata: 3-4 settimane**

- Notifiche push avanzate (tutti i tipi)
- Offline mode e caching
- Animazioni e transizioni
- Dark mode
- Localizzazione (EN + IT)
- Verifica profilo con documento
- Featured stories (se richiesto)
- Analytics e crash reporting
- Performance optimization
- Testing completo (Unit + UI)

**Deliverable**: App production-ready, polished, ottimizzata.

### FASE 4 - Post-Launch
**Durata: Ongoing**

- Bug fixes da feedback utenti
- Nuove features richieste
- A/B testing
- Ottimizzazioni conversione
- Social login (Google, Apple, Facebook)
- Integrazione mappe (destinazioni)
- Gallery foto viaggi
- Sistema referral/inviti
- Admin panel moderazione

---

## 7. METRICHE E ANALYTICS

### Eventi da Tracciare
- **Autenticazione**:
  - user_registered
  - user_login
  - user_logout

- **Viaggi**:
  - travel_created
  - travel_viewed
  - travel_join_requested
  - travel_join_accepted
  - travel_join_rejected
  - travel_left
  - travel_completed

- **Chat**:
  - chat_opened
  - message_sent

- **Recensioni**:
  - review_created
  - review_viewed

- **Engagement**:
  - profile_viewed
  - search_performed
  - filter_applied
  - badge_earned

- **Conversione**:
  - onboarding_completed
  - first_travel_created
  - first_participation
  - first_message_sent

### KPI Principali
- DAU / MAU (Daily/Monthly Active Users)
- Retention rate (D1, D7, D30)
- Viaggi creati per utente
- Conversion rate: visualizzazione → richiesta partecipazione
- Acceptance rate richieste
- Messaggi per utente
- Recensioni completate / viaggi finiti
- Tempo medio in app
- Crash rate < 1%

### Strumenti Consigliati
- Firebase Analytics (free, completo)
- Mixpanel / Amplitude (advanced analytics)
- Crashlytics (crash reporting)
- App Store Connect Analytics (iOS specific)

---

## 8. TESTING STRATEGY

### Unit Testing
- Models e business logic
- API client / networking layer
- Data persistence (Core Data)
- Validation logic
- Target coverage: > 70%

### UI Testing
- Flussi critici:
  - Registrazione → Completa profilo → Dashboard
  - Crea viaggio → Pubblica
  - Richiedi partecipazione → Accettazione → Chat
  - Login → Visualizza viaggi → Dettaglio
  - Lascia recensione
- Target: tutti i flussi principali

### Integration Testing
- API integration
- Push notifications
- Deep linking
- Image upload e download

### Manual Testing
- Device matrix:
  - iPhone SE (small screen)
  - iPhone 14 (standard)
  - iPhone 14 Pro Max (large)
  - iPad (se supportato)
- iOS versions: 15.0+
- Network conditions (3G, WiFi, offline)
- Accessibility (VoiceOver, Dynamic Type)

### Beta Testing
- TestFlight con gruppo chiuso (20-30 utenti)
- 2 settimane di beta
- Feedback form integrato
- Crash monitoring attivo

---

## 9. DEPLOYMENT E RILASCIO

### Requisiti iOS
- **iOS Version**: 15.0+ (per SwiftUI avanzato)
- **Xcode**: 14.0+
- **Swift**: 5.7+
- **Devices**: iPhone, possibile iPad (universal)

### App Store Requirements
- **App Name**: "Compagni di Viaggi"
- **Bundle ID**: com.[company].compagnidiviaggi
- **Category**: Travel
- **Content Rating**: 17+ (social interaction con sconosciuti)
- **Privacy Policy**: URL obbligatorio
- **App Preview**: Video demo app
- **Screenshots**:
  - iPhone 6.7" (required)
  - iPhone 6.5" (required)
  - iPhone 5.5" (optional)
  - iPad Pro (if supported)

### App Store Listing
- **Tagline**: "Trova il tuo compagno di viaggio ideale"
- **Description**:
  - Breve (170 caratteri) per preview
  - Completa con bullet points features
- **Keywords**: viaggi, travel, compagni, avventura, community
- **Support URL**: Website con FAQ
- **Marketing URL**: Landing page app

### Versioning
- **Semantic versioning**: MAJOR.MINOR.PATCH
- **First Release**: 1.0.0
- **Incrementi**:
  - PATCH: bug fixes (1.0.1)
  - MINOR: new features backward compatible (1.1.0)
  - MAJOR: breaking changes (2.0.0)

### Release Checklist
- [ ] Code complete e reviewed
- [ ] All tests passing
- [ ] No critical/high bugs
- [ ] Beta testing completato
- [ ] Analytics configurati
- [ ] Crash reporting attivo
- [ ] Push notifications testate
- [ ] Privacy policy pubblicata
- [ ] App icons (tutti i size)
- [ ] Launch screens
- [ ] Screenshots e preview
- [ ] App Store description
- [ ] Build archivato e uploaded
- [ ] Submitted for review

---

## 10. MANUTENZIONE E SUPPORTO

### Post-Launch Support
- **Monitoring**:
  - Crash rate < 1%
  - API error rate < 0.5%
  - Average response time < 500ms

- **Bug Fixing**:
  - Critical: fix entro 24h
  - High: fix entro 1 settimana
  - Medium: fix in prossimo release
  - Low: backlog

- **Updates**:
  - Bug fix releases: ogni 2-3 settimane se necessario
  - Feature releases: ogni 1-2 mesi
  - Major versions: 1-2 volte all'anno

### User Support
- **In-App**:
  - FAQ section
  - Contact form
  - Email support

- **Response Time**:
  - Target: < 24h per richieste supporto
  - Critical issues: < 4h

### Compliance
- **GDPR**:
  - Privacy policy aggiornata
  - Cookie consent (se web view)
  - Data export utente
  - Right to be forgotten (elimina account)

- **App Store Guidelines**:
  - Review guidelines compliance
  - Update per nuove policy
  - Age rating corretto
  - Content moderation

---

## 11. STIME COSTI E RISORSE

### Team Necessario
- **iOS Developer Senior**: 1 full-time (lead)
- **iOS Developer Mid**: 1 full-time (supporto)
- **Backend Developer**: 1 part-time (API development)
- **UI/UX Designer**: 1 part-time (design screens, assets)
- **QA Tester**: 1 part-time (testing e bug tracking)
- **Project Manager**: 1 part-time (coordinamento)

### Timeline Completa
- **MVP (Fase 1)**: 6-8 settimane
- **Core Features (Fase 2)**: 4-6 settimane
- **Polish (Fase 3)**: 3-4 settimane
- **Testing & Deploy**: 2 settimane
- **TOTALE**: 15-20 settimane (4-5 mesi)

### Costi Ricorrenti
- **Apple Developer Program**: $99/anno
- **Server hosting**: variabile (AWS, DigitalOcean)
- **Push notifications service**: free fino a soglia, poi a consumo
- **CDN per immagini**: a consumo
- **Analytics**: free tier disponibile
- **Database**: a consumo o fixed

### Strumenti e Servizi
- **Xcode**: Free
- **GitHub**: $0-$4/user/month
- **Firebase**: Free tier generoso, poi pay-as-you-go
- **Figma**: $12/editor/month per design
- **TestFlight**: Free (parte Apple Developer)
- **Monitoring**: Sentry/Crashlytics free tier

---

## 12. RISCHI E MITIGAZIONI

### Rischi Tecnici
1. **Real-time chat performance**
   - Mitigazione: Iniziare con polling, migrare a WebSocket in Fase 2

2. **Upload immagini lento**
   - Mitigazione: Compression client-side, CDN, lazy loading

3. **Database scaling**
   - Mitigazione: Indici corretti, query optimization, caching

4. **API rate limiting**
   - Mitigazione: Request batching, local caching, exponential backoff

### Rischi Business
1. **Basso adoption rate**
   - Mitigazione: Beta testing, user feedback, marketing strategy

2. **Alto churn rate**
   - Mitigazione: Onboarding fluido, engagement features, notifications

3. **Contenuti inappropriati**
   - Mitigazione: Reporting system, moderazione, ban system

### Rischi Legali
1. **Privacy violations (GDPR)**
   - Mitigazione: Legal review, privacy by design, consent management

2. **Content liability**
   - Mitigazione: Terms of service, user-generated content disclaimer

3. **App rejection**
   - Mitigazione: Guidelines review pre-submit, clear age rating

---

## 13. CONCLUSIONI E RACCOMANDAZIONI

### Priorità Implementazione
1. **Must Have (MVP)**:
   - Auth, Profili, Viaggi CRUD, Partecipanti, Chat base

2. **Should Have (Fase 2)**:
   - Recensioni, Badge, Notifiche, Upload foto, Ricerca avanzata

3. **Nice to Have (Fase 3)**:
   - Dark mode, Offline mode, Featured stories, Social login

### Approccio Consigliato
- **Sviluppo agile**: Sprint 2 settimane
- **MVP first**: Focus su core value proposition
- **Iterativo**: Release early, gather feedback, iterate
- **Mobile-first design**: Ottimizzato per mobile, non port da web
- **Performance**: 60fps scroll, < 1s load time
- **Accessibility**: VoiceOver support, Dynamic Type

### Success Factors
- ✅ UX fluida e intuitiva
- ✅ Onboarding chiaro (< 2 minuti)
- ✅ Performance eccellente (no lag)
- ✅ Design moderno e pulito
- ✅ Trust & Safety (verifiche, recensioni)
- ✅ Community engagement (notifiche, chat)

### Next Steps
1. **Setup**: Repository, project structure, design system
2. **Backend**: API development e documentazione
3. **Design**: Wireframes → Mockups → Prototype
4. **Dev**: Iniziare con auth e profili (base)
5. **Test**: Unit tests sin dall'inizio
6. **Deploy**: TestFlight beta → App Store review → Launch

---

## APPENDICE

### A. Glossario Termini
- **MVP**: Minimum Viable Product
- **JWT**: JSON Web Token
- **APNs**: Apple Push Notification service
- **CRUD**: Create, Read, Update, Delete
- **CDN**: Content Delivery Network
- **DAU/MAU**: Daily/Monthly Active Users

### B. Riferimenti Utili
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [App Store Review Guidelines](https://developer.apple.com/app-store/review/guidelines/)
- [Swift Style Guide](https://google.github.io/swift/)

### C. Contatti e Supporto
- **Repository**: GitHub [URL]
- **Project Management**: [Jira/Trello/Linear]
- **Design**: Figma [URL]
- **API Docs**: [Swagger/Postman URL]

---

**Report compilato il**: 2025-11-22
**Versione**: 1.0
**Autore**: Analisi Claude Code
**Status**: Ready for Development

---

## FINE REPORT
