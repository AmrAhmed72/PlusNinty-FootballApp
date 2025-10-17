# ⚽ Football Live Scores & Matches

A modern Flutter application for tracking live football matches, scores, and league standings. Get real-time updates, match details, and team statistics all in one place.


## 🔑 Configuration

### API Keys Setup

1. **Football Data API**
   - Get your API key from [Football Data API](https://www.football-data.org/)

2. **News API** (Optional - for news features)
   - Get your API key from [News API](https://newsapi.org/)

3. **Setup `secrets.json`**
   Create a file named `secrets.json` in the root of your project with:
   ```json
   {
     "news_api_key": "your-news-api-key-here",
     "football_api_key": "your-football-api-key-here"
   }
   ```
   
   Replace the placeholder values with your actual API keys.

## 🌟 Features

### 📱 Live Matches
- Real-time match updates
- Live scores and match events
- Match statistics and lineups
- Team and player statistics

### 📅 Match Schedule
- Today's matches
- Upcoming fixtures
- Match details and head-to-head
- League standings

### 🏆 Leagues & Competitions
- Multiple league support
- Team information
- Top scorers and assists
- Match history

### ⚙️ User Experience
- Dark/Light theme support
- Offline mode with caching
- Push notifications for match events
- Responsive design for all screen sizes

## 🛠️ Technical Stack

### 📱 Core Framework
- **Flutter 3.x** - Cross-platform UI toolkit
- **Dart 3.x** - Strongly-typed programming language
- **Provider 6.x** - State management with ChangeNotifier
- **Hive 2.x** - Fast, lightweight NoSQL database for local caching
  - Used for storing match data, team info, and league standings
  - Offline-first data persistence
  - Type-safe data models with Hive TypeAdapters

### 🌐 Networking Layer
- **Dio 5.x** - Powerful HTTP client with interceptors
  - Request/response logging
  - Error handling and retries
  - Timeout management
- **Retrofit 4.x** - Type-safe API client generator
  - Auto-generated API service classes
  - Request/response serialization
  - Query parameter support
- **WebSockets** - Real-time match updates
- **Dartz** - Functional programming in Dart (Either/Error handling)

### 💾 Data Persistence
- **Hive** - Local database
  - Boxes for different data types (matches, teams, leagues)
  - Efficient binary serialization
  - Lazy loading support
- **Shared Preferences 2.x** - Lightweight key-value storage
  - User preferences
  - App settings
  - Theme mode (dark/light)

### 🖼️ UI Components
- **Material Design 3** - Modern UI components
- **Cached Network Image** - Efficient image loading with caching
- **Lottie** - Beautiful animations
- **Shimmer** - Skeleton loading effects
- **Flutter SVG** - Vector graphics rendering
- **Intl** - Internationalization and localization

### 🚀 Performance Optimization
- **Freezed** - Immutable data classes
- **Build Runner** - Code generation
- **Flutter Bloc** - State management (where applicable)
- **Equatable** - Value equality for objects

### 🔄 Data Flow Architecture
```
┌─────────────────┐     ┌───────────────────┐     ┌──────────────────┐
│                 │     │                   │     │                  │
│   UI Layer      │◄───►│   ViewModel       │◄───►│  Repository      │
│   (Widgets)     │     │   (Provider)      │     │  (Hive + Dio)    │
│                 │     │                   │     │                  │
└─────────────────┘     └───────────────────┘     └──────────────────┘
                                                           ▲
                                                           │
                                                           ▼
                                                 ┌──────────────────┐
                                                 │                  │
                                                 │   Remote API     │
                                                 │   (Football API) │
                                                 │                  │
                                                 └──────────────────┘
```

### 📡 API Integration
- **Football Data API** - Comprehensive football data
  - Live scores
  - Match events
  - Team statistics
  - Player information
- **Rate limiting** - Proper request throttling
- **Response caching** - Intelligent caching strategy
  - 5-minute cache duration for match data
  - 1-hour cache for static data (leagues, teams)
  - Offline-first approach with network fallback

## 📱 Screenshots

| Live Matches | Match Details | League Standings |
|--------------|---------------|------------------|
| <img src="screenshots/live_matches.jpg" width="250"> | <img src="screenshots/match_details.jpg" width="250"> | <img src="screenshots/standings.jpg" width="250"> |

## 🚀 Getting Started

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/football-app.git
   cd football-app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```




