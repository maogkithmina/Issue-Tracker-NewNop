# Issue Tracker App

A comprehensive mobile issue tracking application built with Flutter that allows users to create, manage, and track issues with offline persistence.

## Features

### Core Functionality
- **Authentication**: Email/password validation with mock login flow
- **Dashboard**: Summary counts by issue status (Open, In Progress, Resolved)
- **Issue Management**: Create, read, update, and resolve issues
- **Offline Persistence**: All data persists locally using SQLite
- **API Integration**: Mock API for initial data fetching
- **Search & Filter**: Filter by title, status, and priority
- **Pull-to-Refresh**: Manual refresh from mock API
- **Responsive UI**: Material Design 3 with smooth animations

### Technical Implementation
- **State Management**: Provider pattern for reactive UI updates
- **Local Database**: SQLite with sqflite package
- **Networking**: HTTP client for API calls
- **Navigation**: Named routes with argument passing
- **Error Handling**: Comprehensive error states and user feedback

## Setup Instructions

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Android Emulator, IOS Simulator or Physical Device

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/issue_tracker_app.git
cd issue_tracker_app