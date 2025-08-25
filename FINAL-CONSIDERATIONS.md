This challenge was very interesting; even with simple tasks like search and filtering, we could explore important core concepts regarding scalability and design decisions.
Throughout the tasks, I had the option to implement solutions either in the front-end (iOS app) or in the back-end (Vapor API). This was an interesting approach.
I decided to minimize business logic and data handling in the frontend, implementing a significant portion of the solution on the server-side.
The repository didn't have an iOS project created yet, which gave me the freedom to create it from scratch and experiment with some ideas.

## API
Initially, the API was quite simple, relying on just two basic files.
With the implementation of core logic behind filtering and pagination, I decided to also implement a basic MVC architecture.

**To keep things simple:**
1. Used mocked data since the objective was not to implement actual databases.

2. Used a lightweight implementation of MVC, a classical architecture found in common API frameworks such as `Spring Boot`, `Ruby on Rails`, `Django`, and so on.
I could have implemented a proper DI (Dependency Injection) system, but since it was not the main goal, I decided to handle instantiations within the classes.
It's worth mentioning that `Spring Boot`, for instance, is a very interesting framework we could explore regarding DI since everything is "auto-injected" using decorators.

3. Because we are not using an actual database, there is no use for an ORM (Object-Relational Mapping), so I had to implement the `pagination` and `filtering` using pure Swift code.
If we needed to implement an actual database, I would suggest using `Fluent` as an ORM for pagination and filtering. Fluent differs from other ORMs such as JPA from Spring Boot, so it requires a bit of "manual" handling, but it could easily solve the pagination requirements.

## iOS app

The iOS app is built entirely with `SwiftUI`, following Apple's vision for modern iOS development.
It implements an adapted version of the MVVM pattern specifically designed for SwiftUI.
The modules are divided into three sections: Interfaces, Implementations, and Tests. Interfaces are public and can be shared across modules. Implementations contain the internal logic of each module, and their corresponding tests.
The sharing of implementations is managed through a DI module (`Dependency Injection`). This module can take different forms, such as a Service Locator or, as in this case, the main module. In some cases, implementations are explicitly injected, as seen in the Tests where direct implementations from `uCommonMocks` are used to avoid code duplication.

The architecture was simplified. In a regular production case we would have something like:
```
View -> ViewModel -> Interface -> Repository -> NetworkService
```
But in this case Interface was very empty being used as a proxy so I decided to skip it, leaving it like:
```
View -> ViewModel -> Repository -> NetworkService
```

The communication between View and ViewModel was done using Task so it could be cancelled in the middle of a request, making the user experience more fluid also avoiding hangging network calls behind.
The overall view updates are done reactivelly by SwiftUI @Publishers and @States binded to the viewModel.

### Modularization

The app was designed to be handled by `Tuist`, which is a powerful yet lightweight solution for iOS build systems.
This decision may look over-engineered for such a small app, but I can explain my reasoning 😅.

**Why modularization on such a small project?**

1. I decided to modularize the app right away to align the challenge with the real problems we aim to tackle in our actual project. 🎯

2. Since we have a plan for converting our current modularization to a Tuist modularization, this was an opportunity for me to test out some solutions and get more familiar with the tool 😉

The Tuist choice was pretty obvious due to our plans for the project, but here are my overall thoughts:

### Modularization choices

1. For small projects, we could use `Xcodegen` for the main App (small app btw) and have `SPM (Swift Package Manager)` modules for each module. This approach is quite nice and simple. SPM doesn't need metadata such as PBX and can hold resources (in newer versions) and tests, making it very flexible and easy to use. Additionally, SPM is deeply integrated within the Xcode ecosystem, making its setup a no-brainer.
This structure is simple but could struggle with large codebases since Xcode doesn't handle caching as well as other tools.

2. Similar to the previous option, we could also use `Pods (CocoaPods)`. This was a popular option before SPM. Since Pods was already used for dependency management, using it to also handle modularization would be an interesting choice. The problem with Pods is that it's going to be archived by the maintainers, so it might not be a good idea to rely on it for the long term. Also, Pods are built on top of Xcode projects depending on PBX files which are auto-generated by Pods, meaning it needs to run every time a developer gets code from the main/dev branch.

3. There are other techniques as well, but I will not go into detail since they are more limited. These include `XCFrameworks`, Projects (similar to Pods), etc. They are not as powerful and/or practical as the previously mentioned options.

4. Another option could be `Bazel` (also `BUCK`, though less known). Bazel is very powerful, handling metadata, optimized builds, targeting, segmented testing, and so on. However, it's an unfamiliar tool for most developers. It uses its own scripting language (similar to Python) that's also not very popular.
Bazel can build many other languages, making it an amazing solution, especially if you have to build many projects in different languages.
The downside is that the learning curve is steep, and in our case, it might not make much sense since it's difficult to maintain.

5. `Tuist` was the final choice. This tool solves the main problems that medium to large iOS codebases face. It can solve Xcode metadata issues, improve caching, provide better compilation time, and enable selective testing. It has a much more friendly interface than Bazel and is fully written in Swift, using a similar syntax to SPM, which makes for an easier transition for iOS developers.

Notice that it's hard to completely move away from the Xcode ecosystem. Even tools like Bazel or Tuist use Xcode's build system or build tools (actool, ibtool, codesign, lipo...) under the hood.

### Resources
Im not a genius of course, so I had to study and use materials for this challenge.
Here are the valuable resources I found:

- https://docs.tuist.dev/pt/guides/features/projects/cost-of-convenience
- https://docs.tuist.dev/pt/guides/features/projects/tma-architecture
- https://bazel.build/about/why
- https://narlei.com/development/scalable-modularization-with-tuist/
- https://ronanociosoig.medium.com/modular-apps-with-a-tuist-8fdd8d3fd4bb
- https://medium.com/@bilalbakhrom/understanding-the-networking-aspect-of-swift-programming-cdf30334a55e
- https://docs.spring.io/spring-framework/reference/core/beans/dependencies/factory-collaborators.html
- https://docs.vapor.codes/fluent/overview/
- https://docs.vapor.codes/basics/controllers/
- https://docs.vapor.codes/basics/environment/
- https://docs.vapor.codes/basics/logging/