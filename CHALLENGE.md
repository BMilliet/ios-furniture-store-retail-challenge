# Furniture Store Retail Exercise

[TOC]

# General Instructions

There are 2 sections. Each section is made up of two tasks. The number of tasks you are expected to complete depends on the engineer position that you are pursuing.

You must do tasks in order. Start with task 1, then 2, and so on. Tasks increase difficulty, so plan your time accordingly.

# Section I: Code

## Instructions

This repository contains a iOS application, which you will have to improve according to the tasks specified below, and a [Swift Vapor](https://vapor.codes/) backend that will respond to search and shopping cart requests. If you don't have Vapour installed, run `brew install vapor/tap/vapor` on the terminal first, then `swift run App` to start the server, or open the `Package.swift` and run the Xcode project.

You are provided with a simple Xcode project some components as a starting point. However, you can apply your own way of defining the project, composing and ordering the components, tests, files and folders, and external SPMs as you see fit, except do not use any UI layout tools, UI components, networking libraries from external providers. 

The server API is deployed at `http://localhost:8080`. The API is specified below in [Appendix: API Service Specification](#appendix-api-service-specification), for example, `http://localhost:8080/api/search/chair`.

The solution should support a minimum of iOS 16 as defined in the sample project. 

## Task I: Search
The code in the repository provides you with a basic SearchBox component that does not do anything.

You are expected to implement an interactive search feature: as user types in the SearchBox, the page shows results automatically.

The expected deliverables:

1. Fully working code.
2. Create a file SOLUTION-1.md documenting any design, coding, testing and file organisation decisions that you deem relevant (if not already in the code).

Note 1: Do not use Combine in the search to throttle network requests.  
Note 2: Beware that you will encounter difficulties with Swift Testing if you use URLProtocolMock concurrently with URLSession. 

## Task II: Filters
As many results returned for any particular search term, giving the user the capability of filtering the results can greatly improve the user experience. 

The expected deliverables:

1. The implementation of the filtering of the results by brand and category.
2. The implementation of some visual feedback of when a filter/s is being applied.
3. Create a file SOLUTION-2.md documenting any design decisions that you deem relevant.

# Section II: Design

## Instructions

The tasks in this section do not require you to write any code.

The tasks consist of coming up with a solution that includes a component diagram and a sequence diagram as well as an explanation for the solution provided.

There is no restriction or particular requirement as to the format of the diagrams you are to provide.


## Task 3: Scalable Fast Search

The furniture store has been a great success and the business begins to increment its inventory of furniture items exponentially. As a result, the number of items returned by each search starts to become immensely greater and makes the search request take a long time to return so many results.

Change the design of part I to guarantee that that users never have to wait a long time to see results, even with an inventory of hundreds or thousands of items.


The expected deliverables:

1. [Component](https://en.wikipedia.org/wiki/Component_diagram) and [sequence](https://en.wikipedia.org/wiki/Sequence_diagram) diagrams of your solution.
2. Append "SOLUTION-2.md" documenting any design decisions that you deem relevant. If your design requires changes to the backend, include them here.


## Task 4: Filter Counters

It is often useful for the user to know, before actually applying the filter, how many results are contained in a particular category or band.  

In this task you must offer a design for the implementation of this new functionality.


The expected deliverables:

1. [Component](https://en.wikipedia.org/wiki/Component_diagram) and [sequence](https://en.wikipedia.org/wiki/Sequence_diagram) diagrams of your solution.
2. Append "SOLUTION-2.md" documenting any design decisions that you deem relevant. If your design requires changes to the backend, include them here.


# Appendix: API Service Specification

### Types

* FurnitureItem
    * id: string
    * name: string
    * category: string
    * brand: string
    * description: string
    * price: number

* FurnitureSearch
    * furnitureItems: [FurnitureItem]
    * searchTerm: string

### Endpoints

* /api/search/:searchTerm
    * GET
    * JSON Response
        * SearchResponse
