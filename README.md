# 🏡 Furniture Store

A furniture store retail application consisting of a Vapor-based API and an iOS client app built with SwiftUI and Tuist. 🛋️

## 🏗️ Project Structure

The project is divided into two main components:

- 🔌 `FurnitureStoreAPI/`: A Swift-based backend API built with Vapor
- 📱 `FurnitureStore/`: iOS client application built with SwiftUI and modularized using Tuist

## ⚙️ Prerequisites

Before you begin, ensure you have the following installed:
- Xcode 14.0+
- macOS 13.0+
- [Homebrew](https://brew.sh)

## 🚀 Setup

1. Install project dependencies:
```bash
make install
```
This will install:
- 🌫️ Vapor CLI
- 🛠️ Tuist

2. Generate the iOS project:
```bash
make generate
```

3. Open the project in Xcode:
```bash
make xcode
```

Alternatively, you can use the following command to generate and open the project in one go:
```bash
make start
```

## 🏃‍♂️ Running the Application

### 🔌 Starting the API

To run the backend API:
```bash
make api
```

The API will be available at `http://localhost:8080` 🌐

### 📱 Running the iOS App

1. Open the workspace in Xcode:
```bash
make xcode
```

## 🧪 Running the Tests

To run tests:
```bash
make tests
```

### 📱 Running the iOS App

1. Open the workspace in Xcode:
```bash
make xcode
```

2. Select your target device/simulator 🎯
3. Press ⌘R or click the Run button ▶️

## 🏛️ Project Architecture

### API (Vapor)
- Built with Vapor framework
- Implements MVC architecture
- Provides endpoints for furniture listing and search
- Features pagination and filtering capabilities

### iOS App (SwiftUI + Tuist)
- Built with SwiftUI
- Follows MVVM architecture
- Modularized using Tuist for better scalability and maintenance
- Features:
  - Furniture browsing
  - Search functionality
  - Filtering options

## 🛠️ Available Make Commands

```bash
make help
```

## Project Organization

## 📁 Project Organization

```
.
├── FurnitureStore/       # iOS App
│   ├── Tuist/           # Tuist configuration
│   └── Modules/         # App modules
├── FurnitureStoreAPI/   # Backend API
│   ├── Sources/         # API source code
│   └── Tests/           # API tests
└── Makefile            # Build and run commands
```

## 👩‍💻 Development

## Development

For detailed information about the project's architecture and design decisions, please refer to [FINAL-CONSIDERATIONS.md](./FINAL-CONSIDERATIONS.md).

## Challenge

[CHALLENGE.md](./CHALLENGE.md).
[SOLUTION-1.md](./SOLUTION-1.md).
[SOLUTION-2.md](./SOLUTION-2.md).
[DIAGRAM.md](./DIAGRAM.md).
