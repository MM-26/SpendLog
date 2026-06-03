# SpendLog

A desktop expense tracking application built using Flutter, ASP.NET Core Web API, and SQLite.

## Overview

SpendLog is a desktop application designed to help users manage personal expenses efficiently. Users can record daily expenses, monitor monthly spending, review archived records, and maintain a complete history of their financial activity.

The application combines a Flutter desktop frontend with an ASP.NET Core backend and SQLite database for local storage.

## Features

* User authentication using JWT
* Add expenses
* Edit expenses
* Delete expenses
* Monthly spending summaries
* Historical monthly archives
* SQLite local database storage
* Automatic backend startup
* Automatic backend shutdown
* Modern desktop user interface

## Tech Stack

### Frontend

* Flutter
* Riverpod
* Dio
* Intl

### Backend

* ASP.NET Core Web API
* Entity Framework Core
* SQLite
* JWT Authentication

## Project Structure

```text
SpendLog/
├── README.md
├── docs/
│   └── screenshots/
│
├── spendlog_api/
│   ├── spendlog_api/
│   │   ├── Controllers/
│   │   ├── Data/
│   │   ├── Migrations/
│   │   ├── Models/
│   │   ├── Services/
│   │   └── Program.cs
│   │
│   └── spendlog_api.sln
│
└── spendlog_app/
    ├── lib/
    ├── windows/
    ├── android/
    ├── ios/
    ├── linux/
    ├── macos/
    └── web/
```

## Screenshots

### Login Screen

![Login Screen](docs/screenshots/login.png)

### Dashboard

![Dashboard](docs/screenshots/dashboard.png)

### Archives

![Archives](docs/screenshots/archives.png)

### Archive Details

![Archive Details](docs/screenshots/archive_detail.png)

## Running the Project

### Backend

```bash
cd spendlog_api/spendlog_api
dotnet publish -c Release
```

### Frontend

```bash
cd spendlog_app
flutter pub get
flutter run -d windows
```

## Future Enhancements

* Mobile adaptation using Flutter
* Expense categories
* Search and filtering
* Spending analytics
* Charts and reports
* Cloud synchronization
* Data export options

## Current Status

Version 1 completed.

Implemented features include authentication, expense management, monthly summaries, archive history, desktop deployment support, automatic backend lifecycle management, and local SQLite persistence.
