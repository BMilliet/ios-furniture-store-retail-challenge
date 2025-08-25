# Solution Overview

```mermaid
graph TB
    subgraph "iOS App"
        V[View] --> VM[ViewModel]
        VM --> NS[NetworkService]
        VM -->|State Management| PG[Pagination State]
        VM -->|State Management| FT[Filter State]
    end

    subgraph "Vapor API"
        NS -->|GET http://localhost:8080/api/search/b?brand=d&category=bed&page=1| RC[Router/Controller]
        RC --> S[FurnitureService]
        S -->|Apply Filters| F[Filter Logic]
        S -->|Paginate Results| P[Pagination Logic]

        subgraph "Data Layer"
            F --> D[(Mock Database)]
            P --> D
        end

        D -->|Filtered & Paginated| S
        S -->|Response| RC
    end

    RC -->|JSON Response| NS
    NS -->|Update Data| VM
    VM -->|Update UI| V

    style V fill:#e1f0ff,stroke:#333,stroke-width:2px
    style VM fill:#e1f0ff,stroke:#333,stroke-width:2px
    style NS fill:#e1f0ff,stroke:#333,stroke-width:2px
    style RC fill:#fff3e0,stroke:#333,stroke-width:2px
    style S fill:#fff3e0,stroke:#333,stroke-width:2px
    style D fill:#ffe5e5,stroke:#333,stroke-width:2px
    style F fill:#e6ffe6,stroke:#333,stroke-width:2px
    style P fill:#e6ffe6,stroke:#333,stroke-width:2px
```

## Key Components

### iOS App
- **View**: SwiftUI views displaying furniture items and filter options
- **ViewModel**: Manages UI state and business logic
- **NetworkService**: Handles API communication
- **State Management**: Tracks pagination and filter states

### Vapor API
- **Router/Controller**: Handles incoming HTTP requests
- **FurnitureService**: Core business logic
- **Filter Logic**: Processes category and search filters
- **Pagination Logic**: Handles page size and offset
- **Mock Database**: In-memory storage of furniture items

## Flow
1. iOS app requests furniture items with pagination and filter parameters
2. API receives request and applies filters
3. API paginates filtered results
4. Response is sent back to iOS app
5. ViewModel updates the UI with new data
