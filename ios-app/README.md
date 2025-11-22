# Compagni di Viaggi - iOS App

App iOS nativa per la piattaforma "Compagni di Viaggi" - trova il tuo compagno di viaggio ideale.

## 📱 Requisiti

- **Xcode**: 14.0 o superiore
- **iOS**: 15.0 o superiore
- **Swift**: 5.7+
- **macOS**: 12.0 (Monterey) o superiore

## 🏗️ Architettura

L'app utilizza un'architettura **MVVM (Model-View-ViewModel)** con SwiftUI:

```
CompagniDiViaggi/
├── App/                    # Entry point dell'app
├── Core/                   # Configurazione e networking
│   ├── Config/            # Configurazione app
│   ├── Network/           # API client e network layer
│   └── Storage/           # Keychain e UserDefaults
├── Models/                # Data models (User, Travel, Chat, Review, Badge)
├── Services/              # Business logic services
├── ViewModels/            # ViewModels MVVM
├── Views/                 # SwiftUI Views
│   ├── Auth/             # Login, Register
│   ├── Dashboard/        # Dashboard principale
│   ├── Travels/          # Lista e dettaglio viaggi
│   ├── Chat/             # Chat di gruppo
│   ├── Profile/          # Profilo utente
│   └── Components/       # Componenti riutilizzabili
├── Design/                # Design system (Colors, Typography, Spacing)
└── Utils/                 # Utilities ed extensions
```

## 🚀 Setup Progetto

### 1. Aprire il Progetto in Xcode

Ci sono due modi per aprire il progetto:

#### Metodo A: Creare un nuovo progetto Xcode

1. Apri Xcode
2. Seleziona **File > New > Project**
3. Scegli **iOS > App**
4. Configura:
   - **Product Name**: CompagniDiViaggi
   - **Team**: Il tuo team di sviluppo
   - **Organization Identifier**: com.tuodominio
   - **Interface**: SwiftUI
   - **Language**: Swift
   - **Storage**: None
5. Salva in una cartella temporanea
6. Sostituisci il contenuto della cartella con i file di questo progetto

#### Metodo B: Importare i file manualmente

1. Apri Xcode
2. Seleziona **File > New > Project**
3. Scegli **iOS > App**
4. Configura come sopra
5. Trascina tutti i file e cartelle da `CompagniDiViaggi/` nel navigator di Xcode
6. Quando richiesto, seleziona "Copy items if needed"
7. Sostituisci `Info.plist` con quello fornito

### 2. Configurare il Backend API

Modifica `CompagniDiViaggi/Core/Config/AppConfig.swift`:

```swift
static let baseURL = "https://your-api-domain.com/api"  // ← Cambia questo!
```

**IMPORTANTE**: Sostituisci `your-api-domain.com` con l'URL del tuo backend API.

### 3. Configurare il Bundle Identifier

1. Seleziona il progetto nel navigator
2. Vai in **Targets > CompagniDiViaggi > Signing & Capabilities**
3. Cambia **Bundle Identifier** in: `com.tuodominio.compagnidiviaggi`
4. Seleziona il tuo **Team** di sviluppo

### 4. Build e Run

1. Seleziona un simulatore (es. iPhone 14 Pro)
2. Premi **⌘ + R** o clicca sul pulsante Play
3. L'app verrà compilata e lanciata sul simulatore

## 🧪 Come Testare l'App

### Opzione 1: Testare con Backend Mock (Consigliato per Test Iniziali)

Se non hai ancora configurato il backend, puoi testare l'app con dati mock:

1. Crea un file `MockAPIClient.swift` in `Core/Network/`:

```swift
class MockAPIClient {
    static let shared = MockAPIClient()

    func mockLogin() -> AuthResponse {
        let user = User(
            id: 1,
            email: "test@example.com",
            username: "testuser",
            firstName: "Mario",
            lastName: "Rossi",
            bio: "Amante dei viaggi!",
            profilePhoto: nil,
            isVerified: true,
            dateOfBirth: Date(),
            gender: .male,
            city: "Roma",
            country: "Italia",
            reputationScore: 4.5,
            totalTrips: 10,
            createdAt: Date(),
            lastLogin: Date(),
            isActive: true
        )

        return AuthResponse(
            user: user,
            accessToken: "mock-token",
            refreshToken: "mock-refresh-token"
        )
    }
}
```

2. In `AuthViewModel.swift`, modifica temporaneamente il metodo `login`:

```swift
func login(email: String, password: String) async {
    isLoading = true

    // Mock login for testing
    let response = MockAPIClient.shared.mockLogin()

    KeychainManager.shared.saveAccessToken(response.accessToken)
    KeychainManager.shared.saveRefreshToken(response.refreshToken)
    UserDefaultsManager.shared.saveCurrentUser(response.user)

    currentUser = response.user
    isAuthenticated = true
    isLoading = false
}
```

### Opzione 2: Testare con Backend Reale

#### Prerequisiti Backend

Prima di testare, assicurati che il backend abbia implementato questi endpoint:

**Autenticazione:**
- `POST /api/auth/login`
- `POST /api/auth/register`
- `POST /api/auth/logout`
- `POST /api/auth/refresh-token`

**Utenti:**
- `GET /api/users/me`
- `GET /api/users/{id}`
- `PUT /api/users/me`
- `GET /api/users/featured`

**Viaggi:**
- `GET /api/travels`
- `GET /api/travels/{id}`
- `POST /api/travels`
- `GET /api/travels/{id}/participants`
- `POST /api/travels/{id}/join`

**Chat:**
- `GET /api/chat/groups`
- `GET /api/chat/groups/{id}/messages`
- `POST /api/chat/groups/{id}/messages`
- `GET /api/chat/unread-count`

**Recensioni:**
- `GET /api/reviews/pending`
- `GET /api/reviews/users/{id}`
- `POST /api/reviews`

#### Testare con Postman/Curl

Prima di usare l'app, verifica che le API funzionino:

```bash
# Test login
curl -X POST https://your-api-domain.com/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

Se ricevi una risposta con token, il backend funziona!

### Opzione 3: Usare un Backend di Sviluppo Locale

Se hai il backend PHP in esecuzione localmente:

1. **Avvia il backend locale**:
```bash
cd path/to/backend
php -S localhost:8000 -t public
```

2. **Configura l'app per usare localhost**:

In `AppConfig.swift`:
```swift
static let baseURL = "http://localhost:8000/api"
```

3. **IMPORTANTE**: Per iOS Simulator, usa l'IP del tuo Mac invece di localhost:
   - Trova il tuo IP: `ifconfig | grep "inet " | grep -v 127.0.0.1`
   - Usa: `http://192.168.X.X:8000/api`

## 📱 Flusso di Test Completo

### 1. Test Login/Registrazione

**Registrazione:**
1. Apri l'app
2. Clicca su "Registrati ora"
3. Compila il form con:
   - Email valida
   - Password (min 8 caratteri)
   - Username (min 3 caratteri)
   - Nome e Cognome
   - Data di nascita (18+ anni)
   - Opzionali: Città, Paese
4. Clicca "Registrati"
5. Se il backend risponde OK, dovresti essere loggato automaticamente

**Login:**
1. Inserisci email e password
2. Clicca "Accedi"
3. Dovresti vedere la Dashboard

### 2. Test Dashboard

Nella Dashboard dovresti vedere:
- Benvenuto con nome utente
- Statistiche (rating, numero viaggi)
- Sezioni:
  - I Miei Viaggi (creati da te)
  - Viaggi a cui Partecipo
  - Consigliati per Te
  - Recensioni da Completare (se ci sono)

**Pull to Refresh** per ricaricare i dati.

### 3. Test Lista Viaggi

1. Vai al tab "Viaggi" (icona aereo)
2. Dovresti vedere una lista di viaggi disponibili
3. **Test Filtri**:
   - Clicca sull'icona filtri (in alto a destra)
   - Seleziona un tipo di viaggio
   - Seleziona budget
   - Attiva "Solo posti disponibili"
   - Clicca "Applica"
4. **Scroll Infinito**: scorri verso il basso per caricare più viaggi

### 4. Test Dettaglio Viaggio

1. Clicca su un viaggio dalla lista
2. Dovresti vedere:
   - Cover image / gradient
   - Titolo e descrizione
   - Destinazione, date, partecipanti, budget
   - Lista partecipanti accettati
   - Bottone "Partecipa" (se non sei già partecipante)
3. **Test Richiesta Partecipazione**:
   - Clicca "Partecipa"
   - Scrivi un messaggio di presentazione
   - Clicca "Invia Richiesta"
   - Dovresti vedere conferma

### 5. Test Chat

1. Vai al tab "Chat" (icona messaggio)
2. Dovresti vedere lista chat di gruppi a cui partecipi
3. Clicca su una chat
4. **Test Invio Messaggio**:
   - Scrivi un messaggio nella barra in basso
   - Clicca l'icona send
   - Il messaggio dovrebbe apparire
5. **Test Polling**:
   - I nuovi messaggi dovrebbero apparire automaticamente ogni 3 secondi
   - Testa con un secondo dispositivo/browser

### 6. Test Profilo

1. Vai al tab "Profilo" (icona persona)
2. Dovresti vedere:
   - Foto profilo (o iniziali se non caricata)
   - Nome completo
   - Badge "Verificato" se applicabile
   - Statistiche: Rating, Viaggi, Badge
   - Bio
   - Location
   - Badge ottenuti
   - Statistiche recensioni (se presenti)
3. **Test Logout**:
   - Clicca "Esci"
   - Dovresti tornare alla schermata di login

### 7. Test Offline Mode

1. Disabilita la connessione internet (Airplane Mode)
2. Apri l'app (già loggato)
3. Dovresti vedere i dati cached
4. Provare a fare azioni (login, inviare messaggi) → dovrebbero fallire con errori appropriati

## 🐛 Debugging e Troubleshooting

### Errori Comuni

#### 1. "Cannot connect to localhost"
**Problema**: Il simulatore iOS non riesce a connettersi al backend locale.

**Soluzione**:
- Usa l'IP del tuo Mac invece di `localhost`
- Verifica che il firewall non blocchi la porta 8000
- Assicurati che il backend sia in esecuzione

#### 2. "Unauthorized" / 401 Error
**Problema**: Token non valido o scaduto.

**Soluzione**:
- Fai logout e login di nuovo
- Verifica che il backend gestisca correttamente i token JWT
- Controlla che `KeychainManager` salvi/recuperi i token correttamente

#### 3. "Decoding Error"
**Problema**: La risposta API non corrisponde ai modelli Swift.

**Soluzione**:
- Controlla i log in console Xcode
- Verifica che i nomi dei campi JSON corrispondano a `CodingKeys`
- Testa l'endpoint con Postman per vedere la risposta raw

#### 4. App crasha all'avvio
**Problema**: Errori di compilazione o missing files.

**Soluzione**:
- Product > Clean Build Folder (⇧⌘K)
- Chiudi e riapri Xcode
- Verifica che tutti i file siano inclusi nel target

### Console Logging

Per vedere i log dettagliati, aggiungi print statements:

```swift
// In APIClient.swift
do {
    let (data, response) = try await session.data(for: request)

    // Log response
    if let jsonString = String(data: data, encoding: .utf8) {
        print("📥 Response: \(jsonString)")
    }

    // ... rest of code
} catch {
    print("❌ Error: \(error)")
}
```

## 🧪 Unit Testing (Opzionale)

Per aggiungere unit tests:

1. **File > New > Target > iOS Unit Testing Bundle**
2. Crea test per i ViewModels:

```swift
import XCTest
@testable import CompagniDiViaggi

class AuthViewModelTests: XCTestCase {
    func testLoginValidation() {
        let viewModel = AuthViewModel()
        // Test login logic
    }
}
```

3. Run tests: **⌘ + U**

## 📊 Performance Testing

Per testare le performance:

1. **Product > Profile (⌘I)**
2. Scegli **Time Profiler**
3. Run app e usa normalmente
4. Identifica bottlenecks nel codice

## 🔧 Customizzazione

### Modificare i Colori

In `Design/Colors.swift`:

```swift
static let primary = Color(hex: "667eea")  // Cambia colore primario
static let secondary = Color(hex: "764ba2") // Cambia colore secondario
```

### Modificare le Font

In `Design/Typography.swift`:

```swift
static let h1 = Font.system(size: 28, weight: .bold) // Cambia dimensioni
```

### Modificare gli Spacing

In `Design/Spacing.swift`:

```swift
static let padding: CGFloat = 16  // Cambia padding di default
```

## 📦 Build per Distribuzione

### TestFlight (Beta Testing)

1. **Archive** l'app:
   - Product > Archive
2. **Validate** l'archive
3. **Distribute** a App Store Connect
4. In App Store Connect:
   - Crea un nuovo gruppo di test
   - Aggiungi tester
   - Invia la build

### App Store Release

1. Archive come sopra
2. Prepara metadata in App Store Connect:
   - Screenshots (richiesti per iPhone 6.7")
   - App description
   - Keywords
   - Privacy policy URL
3. Submit for review

## 📱 Device Testing

### Su iPhone Fisico

1. Connetti iPhone via USB
2. In Xcode, seleziona il device
3. Potrebbe richiedere:
   - Trust this computer su iPhone
   - Developer Mode (Settings > Privacy & Security)
4. Run (⌘R)

### Su Simulatori Diversi

Testa su:
- iPhone SE (schermo piccolo)
- iPhone 14 (standard)
- iPhone 14 Pro Max (schermo grande)
- iPad (se supportato)

## 🚀 Next Steps

Una volta che l'app funziona:

1. **Implementare funzionalità mancanti**:
   - Crea viaggio (form completo)
   - Modifica profilo
   - Upload foto
   - Sistema recensioni completo

2. **Migliorare UX**:
   - Animazioni
   - Transizioni
   - Loading states migliori
   - Error handling robusto

3. **Aggiungere feature avanzate**:
   - Push notifications
   - Deep linking
   - Dark mode
   - Localizzazione (EN/IT)
   - Offline mode completo

4. **Ottimizzazioni**:
   - Caching immagini
   - Lazy loading
   - Performance profiling

## 📚 Risorse Utili

- [Apple SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [App Store Review Guidelines](https://developer.apple.com/app-store/review/guidelines/)
- [TestFlight Guide](https://developer.apple.com/testflight/)

## 🆘 Supporto

Per problemi o domande:
1. Controlla la console Xcode per errori dettagliati
2. Verifica che il backend API funzioni correttamente
3. Consulta la documentazione Apple

## 📝 Note Importanti

- **Sicurezza**: I token sono salvati nel Keychain (secure storage iOS)
- **Privacy**: Info.plist include le permission necessarie (Camera, Photo Library)
- **Network**: App usa HTTPS only (NSAppTransportSecurity configurato)
- **Versioning**: Segue semantic versioning (MAJOR.MINOR.PATCH)

---

**Versione App**: 1.0.0
**Ultima Modifica**: 2025-11-22
**Autore**: Compagni di Viaggi Team

**Buon Testing! 🚀✈️**
