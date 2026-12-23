# KeepNote

KeepNote is a Flutter-based mobile application designed to create, manage, and track the completion
status of notes efficiently. The app provides a seamless note-taking experience with local data
storage. This project primarily focuses on implementing Clean Architecture in Flutter.

### Project Structure

```
lib/
  main.dart                 # Entry point, creates the repository
  app.dart                  # Root widget
  config/                   # Routes and theme
  core/                     # Constants, failures and utilities
  shared/                   # Widgets and pages reusable by any feature
  features/notes/
    data/                   # SQLite data source, model, repository implementation
    domain/                 # Entities, repository contract, use cases
    presentation/           # Blocs, pages and widgets
```

### Features

| S.N. | Feature            | Packages  |
|------|--------------------|-----------|
| 1.   | Local Data Storage | sqflite   |
| 2.   | Navigation         | go_router |
| 3.   | Error Handling     | Dartz     |

[🛠️ Click Here to Test App](https://drive.google.com/drive/folders/1BzQtV0TW5MXOx-e5CvaGTklww_g8xykB)

[▶️ Click Here to Watch Demo](https://drive.google.com/file/d/1DmMWdsP16eOMHwdItX1_VAiROHJWe1pC/view?usp=drive_link)

[📷 Click here to see all the screenshots](https://drive.google.com/drive/folders/13_uBk3WEpKdbNY0W4bzucESpONYAY3Ih?usp=drive_link)

![Main Screenshot](https://drive.google.com/thumbnail?id=1V-jIb4I5gPct3xnvH9L22CWfc_PyYlO-&sz=s2000)