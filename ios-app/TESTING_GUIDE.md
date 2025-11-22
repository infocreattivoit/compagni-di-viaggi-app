# Testing Guide - Compagni di Viaggi iOS App

Guida rapida per testare l'app iOS senza backend.

## 🚀 Quick Start - Test senza Backend

### Setup in 5 Minuti

1. **Apri il progetto in Xcode**
2. **Attiva Mock Mode** (vedi sotto)
3. **Run** (⌘R)
4. **Test!**

---

## 🎭 Mock Mode (Test Senza Backend)

### Step 1: Crea MockDataProvider

Crea file `CompagniDiViaggi/Core/MockDataProvider.swift`:

```swift
import Foundation

class MockDataProvider {
    static let shared = MockDataProvider()

    // Mock User
    let mockUser = User(
        id: 1,
        email: "mario.rossi@example.com",
        username: "mariorossi",
        firstName: "Mario",
        lastName: "Rossi",
        bio: "Amante dei viaggi e delle avventure! Ho visitato 15 paesi e non vedo l'ora di scoprirne altri.",
        profilePhoto: nil,
        isVerified: true,
        dateOfBirth: Calendar.current.date(byAdding: .year, value: -30, to: Date()),
        gender: .male,
        city: "Roma",
        country: "Italia",
        reputationScore: 4.7,
        totalTrips: 12,
        createdAt: Date(),
        lastLogin: Date(),
        isActive: true
    )

    // Mock Travels
    var mockTravels: [TravelPost] {
        [
            TravelPost(
                id: 1,
                creatorId: 1,
                title: "Avventura in Patagonia",
                description: "Trekking di 10 giorni tra le montagne della Patagonia. Cercando compagni di viaggio per condividere costi e esperienze!",
                destination: "El Calafate",
                country: "Argentina",
                startDate: Calendar.current.date(byAdding: .month, value: 2, to: Date())!,
                endDate: Calendar.current.date(byAdding: .month, value: 2, to: Date())!.addingTimeInterval(86400 * 10),
                travelType: .avventura,
                budgetLevel: .medium,
                estimatedCost: 1500,
                maxParticipants: 6,
                currentParticipants: 3,
                accommodationType: .hostel,
                isFlexible: true,
                status: .planning,
                coverImage: nil,
                createdAt: Date(),
                updatedAt: Date(),
                creatorFirstName: "Mario",
                creatorLastName: "Rossi",
                creatorProfilePhoto: nil,
                creatorReputationScore: 4.7
            ),
            TravelPost(
                id: 2,
                creatorId: 2,
                title: "Relax alle Maldive",
                description: "Una settimana di relax totale alle Maldive. Resort 4 stelle con pensione completa.",
                destination: "Malé",
                country: "Maldive",
                startDate: Calendar.current.date(byAdding: .month, value: 1, to: Date())!,
                endDate: Calendar.current.date(byAdding: .month, value: 1, to: Date())!.addingTimeInterval(86400 * 7),
                travelType: .mare,
                budgetLevel: .high,
                estimatedCost: 3000,
                maxParticipants: 4,
                currentParticipants: 2,
                accommodationType: .hotel,
                isFlexible: false,
                status: .confirmed,
                coverImage: nil,
                createdAt: Date(),
                updatedAt: Date(),
                creatorFirstName: "Laura",
                creatorLastName: "Bianchi",
                creatorProfilePhoto: nil,
                creatorReputationScore: 4.9
            ),
            TravelPost(
                id: 3,
                creatorId: 3,
                title: "Smart Working a Barcellona",
                description: "Un mese di smart working a Barcellona. Cercando altri remote workers per condividere appartamento.",
                destination: "Barcellona",
                country: "Spagna",
                startDate: Calendar.current.date(byAdding: .day, value: 15, to: Date())!,
                endDate: Calendar.current.date(byAdding: .month, value: 1, to: Date())!.addingTimeInterval(86400 * 15),
                travelType: .smartWorking,
                budgetLevel: .medium,
                estimatedCost: 1200,
                maxParticipants: 3,
                currentParticipants: 1,
                accommodationType: .airbnb,
                isFlexible: true,
                status: .planning,
                coverImage: nil,
                createdAt: Date(),
                updatedAt: Date(),
                creatorFirstName: "Giulia",
                creatorLastName: "Verdi",
                creatorProfilePhoto: nil,
                creatorReputationScore: 4.5
            )
        ]
    }

    // Mock Chat Groups
    var mockChatGroups: [ChatGroup] {
        [
            ChatGroup(
                id: 1,
                travelPostId: 1,
                groupName: "Chat: Avventura in Patagonia",
                createdBy: 1,
                createdAt: Date(),
                updatedAt: Date(),
                isActive: true,
                travelTitle: "Avventura in Patagonia",
                lastMessage: "Perfetto! Ci vediamo all'aeroporto!",
                lastMessageAt: Date().addingTimeInterval(-3600),
                unreadCount: 2,
                memberCount: 3
            ),
            ChatGroup(
                id: 2,
                travelPostId: 2,
                groupName: "Chat: Relax alle Maldive",
                createdBy: 2,
                createdAt: Date(),
                updatedAt: Date(),
                isActive: true,
                travelTitle: "Relax alle Maldive",
                lastMessage: "Ho prenotato l'escursione alle isole!",
                lastMessageAt: Date().addingTimeInterval(-7200),
                unreadCount: 0,
                memberCount: 2
            )
        ]
    }

    // Mock Messages
    var mockMessages: [ChatMessage] {
        [
            ChatMessage(
                id: 1,
                chatGroupId: 1,
                senderId: 2,
                message: "Ciao a tutti! Non vedo l'ora di partire!",
                createdAt: Date().addingTimeInterval(-7200),
                isRead: true,
                senderFirstName: "Laura",
                senderLastName: "Bianchi",
                senderProfilePhoto: nil
            ),
            ChatMessage(
                id: 2,
                chatGroupId: 1,
                senderId: 1,
                message: "Anche io! Ho già preparato la valigia 😄",
                createdAt: Date().addingTimeInterval(-5400),
                isRead: true,
                senderFirstName: "Mario",
                senderLastName: "Rossi",
                senderProfilePhoto: nil
            ),
            ChatMessage(
                id: 3,
                chatGroupId: 1,
                senderId: 3,
                message: "Perfetto! Ci vediamo all'aeroporto!",
                createdAt: Date().addingTimeInterval(-3600),
                isRead: false,
                senderFirstName: "Giulia",
                senderLastName: "Verdi",
                senderProfilePhoto: nil
            )
        ]
    }

    // Mock Badges
    var mockBadges: [Badge] {
        [
            Badge(
                id: 1,
                userId: 1,
                badgeType: .earlyAdopter,
                badgeName: "Early Adopter",
                badgeIcon: "🌟",
                earnedAt: Date().addingTimeInterval(-86400 * 30)
            ),
            Badge(
                id: 2,
                userId: 1,
                badgeType: .travelMaster,
                badgeName: "Travel Master",
                badgeIcon: "🎒",
                earnedAt: Date().addingTimeInterval(-86400 * 15)
            ),
            Badge(
                id: 3,
                userId: 1,
                badgeType: .verified,
                badgeName: "Verificato",
                badgeIcon: "✓",
                earnedAt: Date().addingTimeInterval(-86400 * 20)
            )
        ]
    }

    // Mock Review Stats
    var mockReviewStats: ReviewStats {
        ReviewStats(
            totalReviews: 8,
            averageOverall: 4.7,
            averagePunctuality: 4.8,
            averageGroupSpirit: 4.9,
            averageRespect: 4.6,
            averageAdaptability: 4.5
        )
    }

    // Mock Pending Reviews
    var mockPendingReviews: [PendingReview] {
        [
            PendingReview(
                id: 1,
                travelPostId: 5,
                travelTitle: "Weekend a Praga",
                userId: 10,
                userFirstName: "Anna",
                userLastName: "Neri",
                userProfilePhoto: nil
            )
        ]
    }
}
```

### Step 2: Attiva Mock Mode nei ViewModels

#### AuthViewModel (Login Mock)

In `AuthViewModel.swift`, modifica il metodo `login`:

```swift
func login(email: String, password: String) async {
    isLoading = true
    errorMessage = nil

    // MOCK MODE - Remove for production
    try? await Task.sleep(nanoseconds: 1_000_000_000) // Simulate network delay

    let mockData = MockDataProvider.shared
    let response = AuthResponse(
        user: mockData.mockUser,
        accessToken: "mock-access-token-12345",
        refreshToken: "mock-refresh-token-67890"
    )

    KeychainManager.shared.saveAccessToken(response.accessToken)
    KeychainManager.shared.saveRefreshToken(response.refreshToken)
    UserDefaultsManager.shared.saveCurrentUser(response.user)

    currentUser = response.user
    isAuthenticated = true
    isLoading = false
}
```

#### TravelListViewModel (Viaggi Mock)

In `TravelListViewModel.swift`, modifica `fetchTravels`:

```swift
func fetchTravels(refresh: Bool = false) async {
    if refresh {
        currentPage = 1
        travels = []
    }

    isLoading = true

    // MOCK MODE
    try? await Task.sleep(nanoseconds: 500_000_000)
    travels = MockDataProvider.shared.mockTravels

    isLoading = false
}
```

#### ChatViewModel (Chat Mock)

In `ChatViewModel.swift`:

```swift
func fetchChatGroups() async {
    isLoading = true

    // MOCK MODE
    try? await Task.sleep(nanoseconds: 500_000_000)
    chatGroups = MockDataProvider.shared.mockChatGroups

    isLoading = false
}

func fetchMessages(groupId: Int) async {
    // MOCK MODE
    try? await Task.sleep(nanoseconds: 300_000_000)
    messages = MockDataProvider.shared.mockMessages
}
```

#### DashboardViewModel (Dashboard Mock)

In `DashboardViewModel.swift`:

```swift
func fetchDashboardData() async {
    isLoading = true

    // MOCK MODE
    try? await Task.sleep(nanoseconds: 500_000_000)

    myTravels = Array(MockDataProvider.shared.mockTravels.prefix(2))
    joinedTravels = Array(MockDataProvider.shared.mockTravels.suffix(1))
    pendingReviews = MockDataProvider.shared.mockPendingReviews

    isLoading = false
}
```

#### ProfileViewModel (Profilo Mock)

In `ProfileViewModel.swift`:

```swift
func fetchUserProfile(userId: Int) async {
    isLoading = true

    // MOCK MODE
    try? await Task.sleep(nanoseconds: 500_000_000)

    user = MockDataProvider.shared.mockUser
    badges = MockDataProvider.shared.mockBadges
    reviewStats = MockDataProvider.shared.mockReviewStats

    isLoading = false
}
```

---

## ✅ Scenario di Test Completi

### Test 1: Login e Navigazione

1. **Apri l'app** → Vedi schermata Login
2. **Inserisci qualsiasi email/password** → es. "test@test.com" / "password"
3. **Clicca "Accedi"** → Loading spinner per 1 secondo
4. **Verifica**:
   - ✅ Reindirizzamento a Dashboard
   - ✅ Nome "Mario" visualizzato
   - ✅ Statistiche: 4.7⭐, 12 viaggi

### Test 2: Dashboard

1. **Verifica sezioni**:
   - ✅ "Benvenuto, Mario! 👋"
   - ✅ "I Miei Viaggi" → 2 viaggi
   - ✅ "Viaggi a cui Partecipo" → 1 viaggio
   - ✅ "Recensioni da completare" → 1 recensione
2. **Pull to refresh** → Ricarica dati
3. **Tap su un viaggio** → Vai a dettaglio

### Test 3: Lista Viaggi

1. **Vai al tab "Viaggi"**
2. **Verifica lista**:
   - ✅ 3 viaggi visibili
   - ✅ "Avventura in Patagonia"
   - ✅ "Relax alle Maldive"
   - ✅ "Smart Working a Barcellona"
3. **Tap su "Avventura in Patagonia"**
4. **Verifica dettaglio**:
   - ✅ Titolo, descrizione
   - ✅ Destinazione: El Calafate, Argentina
   - ✅ Partecipanti: 3/6
   - ✅ Budget: Medio

### Test 4: Chat

1. **Vai al tab "Chat"**
2. **Verifica lista chat**:
   - ✅ 2 gruppi chat
   - ✅ Badge "2" messaggi non letti su primo gruppo
3. **Apri "Chat: Avventura in Patagonia"**
4. **Verifica messaggi**:
   - ✅ 3 messaggi visibili
   - ✅ Messaggi di Laura, Mario, Giulia
5. **Scrivi un messaggio** → "Ciao a tutti!"
6. **Invia** → Messaggio appare (mock, non salvato)

### Test 5: Profilo

1. **Vai al tab "Profilo"**
2. **Verifica info**:
   - ✅ Nome: Mario Rossi
   - ✅ Badge "Verificato" ✓
   - ✅ Stats: 4.7 Rating, 12 Viaggi, 3 Badge
   - ✅ Bio visualizzata
   - ✅ Location: Roma, Italia
3. **Verifica Badge**:
   - ✅ 3 badge: Early Adopter 🌟, Travel Master 🎒, Verificato ✓
4. **Verifica Recensioni**:
   - ✅ 8 recensioni totali
   - ✅ Statistiche per criterio (Puntualità 4.8, etc.)

### Test 6: Logout

1. **Nel profilo, clicca "Esci"**
2. **Verifica**:
   - ✅ Ritorno a schermata Login
   - ✅ Dati puliti
3. **Login di nuovo** → Tutto funziona

---

## 🎯 Checklist Completa

### Funzionalità Core
- [ ] Login mock funziona
- [ ] Dashboard mostra dati mock
- [ ] Lista viaggi visualizzata
- [ ] Dettaglio viaggio accessibile
- [ ] Chat lista e dettaglio funzionano
- [ ] Profilo completo visualizzato
- [ ] Logout funziona
- [ ] Tab navigation fluida

### UI/UX
- [ ] Colori corretti (Primary: #667eea)
- [ ] Font e spacing consistenti
- [ ] Loading indicators visibili
- [ ] Pull to refresh funziona
- [ ] Scroll fluido
- [ ] Card design corretto
- [ ] Bottoni responsive

### Edge Cases
- [ ] Scroll viaggi (solo 3 mock, no infinite scroll testabile)
- [ ] Chat senza messaggi (modifica mock per testare)
- [ ] Profilo senza badge (modifica mock per testare)
- [ ] Dashboard senza viaggi (modifica mock per testare)

---

## 🔄 Passaggio a Backend Reale

Quando sei pronto per il backend:

1. **Commenta il codice mock** in tutti i ViewModels
2. **Decomenta il codice reale** (API calls)
3. **Configura AppConfig.baseURL** con URL backend
4. **Testa connessione** con Postman prima
5. **Run app** e verifica

---

## 📝 Note

- **Mock data è hardcoded** → Non viene salvato
- **Messaggi chat non persistono** → Solo visivi
- **Upload foto non funziona** → Serve backend
- **Filtri viaggi ignorati** → Restituisce sempre 3 viaggi mock
- **Pagination non testabile** → Solo 3 viaggi disponibili

Per testing completo serve **backend funzionante**!

---

**Happy Testing! 🧪✨**
