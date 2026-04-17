## NY Times Most Popular Articles App 📰
A simple Flutter application that displays the most popular articles from the New York Times API.

## 📋 Overview
This Flutter project displays articles fetched from the New York Times Most Popular API, including:
- Most Shared, Most Viewed, and Most Emailed articles.
- Users can add their favorite articles to a personalized favorites list for quick access later.
- The app also highlights the most popular tags, allowing users to explore trending topics easily.

It combines clean architecture, modern UI design, and organized data handling to deliver a simple yet engaging news experience.

## 🚀 Features
- Fetches the Most Shared, Most Viewed, and Most Emailed articles from the NY Times API.
- Allows users to filter articles by period (1, 7, or 30 days).
- Displays article details such as title, author, publish date, and abstract.
- Allows users to add or remove articles from Favorites.
- Highlights the most popular tags to explore trending topics.
- Handles loading, success, and error states gracefully.
- Pull-to-refresh support for updating content easily.


## Output
-> Go to assets to see screen recording 


<img width="200" height="500" alt="image" src="https://github.com/user-attachments/assets/3add4e26-5a62-4af2-babb-bbaf6e9eef0d" />
<img width="200" height="500" alt="image" src="https://github.com/user-attachments/assets/bc416200-17aa-4d2c-8af8-a4d9b462a597" />
<img width="200" height="500" alt="image" src="https://github.com/user-attachments/assets/a26ba007-b325-445a-b068-38fa3c26a6a3" />
<img width="200" height="500" alt="image" src="https://github.com/user-attachments/assets/006a7b71-e9f1-461d-80c2-e2992e3899e2" />
<img width="200" height="500" alt="image" src="https://github.com/user-attachments/assets/fab44395-d3a3-4bb1-a49e-fe12ecc0be96" />
<img width="200" height="500" alt="image" src="https://github.com/user-attachments/assets/a15537a6-a55f-464c-99c2-701267573a4f" />








## 🧩 Widgets and External Packages Used
Widgets: 
- **ListView.builder** Displays the list of articles.
- **Card** – Shows each article in a clean, separate card layout.
- **InkWell** – Adds tap interaction to navigate to the detail screen.
- **RefreshIndicator** – Enables pull-to-refresh functionality.
- **SpinKitCircle** – Shows a smooth loading animation while fetching data.
- Center / Text / Column / Row - Used for text layout and UI structure.
- **Scaffold & AppBar**– Provides the basic Material Design page structure.

External Packages:

- **dio** – Handles API requests and network operations.
- **get_it** – Dependency Injection (Service Locator pattern).
- **dart_mappable** – Converts API JSON data into Dart models.
- **result_dart** – Manages success and failure results cleanly.
- **flutter_spinkit**– Provides animated loading indicators.
- **shared_preferences** – Stores small local data and preferences.
- **url_launcher**– Opens the original article link in the browser.
- **cupertino_icons**– Adds iOS-style icons for cross-platform UI.


## 🛠️ Tech Stack
- **Flutter** – Cross-platform framework for building the app UI.
- **Dart** – Programming language used for all business logic and UI code

## 🗂️ Project Structure
```
📦 
├─ lib
├─ feature
│  ├─ article_details
│  │  ├─ screen
│  │  ├─ widget
│  │  └─ controller
│  ├─ favorites
│  │  ├─ screen
│  │  ├─ widget
│  │  └─ controller
│  ├─ home
│  │  ├─ screen
│  │  ├─ widget
│  │  └─ controller
│  ├─ navigation
│  │  ├─ screen
│  │  ├─ widget
│  │  └─ controller
│  ├─ topics
│  │  └─ screen
│  │     └─ topics_screen.dar
│  └─ topics_article
│     └─ screen
│        └─ topics_article.dart
├─ layer
│  └─ articles_layers.dart
├─ models
│  ├─ articles
│  ├─ media
│  ├─ media_metadata
│  └─ resulets
├─ network
│  ├─ error
│  │  └─ catch_error_response.dart
│  └─ method
│     ├─ const_api.dart
│     ├─ emailed_api.dart
│     ├─ network_api.dart
│     ├─ shared_api.dart
│     └─ viewed_api.dart
├─ services
│  └─ set_up.dar
├─ theme
│  └─ app_theme.dar
└─ main.dart
```


## ⚙️ How to Run
```bash
git clone https://github.com/Camp-management/project-news-rana_mohammed_team.git

flutter pub get

flutter run
```
## Team Members:
- Mohammed Saleh 👦🏽
- Rana Alharbi 👧🏽


