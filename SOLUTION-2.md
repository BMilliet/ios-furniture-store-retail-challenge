# 🛋️ Solution - Task 2: Filter Implementation

## 🕸️ Search filter

### 1. 🤓 Concept
When it comes to search filter there are two main options to choose.
1- Make the request normally with `searchTerm` receive an entire payload and filter the content on the app side.
2- Make the filter on the API and the app sends the requested filters.

#### Approach 1: Client-side Filtering

**Pros:**
- **Reduced API complexity**: Backend remains simpler with fewer endpoints to maintain
- **Lower server load**: Server processes fewer requests since filtering happens on the client
- **Instant filtering**: Once data is loaded, filter changes are instantaneous with no network delay
- **Works offline**: Can filter results even when the network connection is lost
- **Simpler implementation**: No need to build and maintain complex filter query parameters

**Cons:**
- **Increased initial payload**: Client must download all data upfront, potentially wasting bandwidth
- **Higher client memory usage**: Storing and processing all results consumes more device resources
- **Performance issues with large datasets**: May cause UI lag when filtering thousands of items
- **Less scalable**: As the dataset grows, this approach becomes increasingly impractical
- **Limited to received data**: Can only filter based on fields already included in the response

#### Approach 2: Server-side Filtering

**Pros:**
- **Reduced payload size**: Client only receives the filtered data, saving bandwidth
- **Better performance for large datasets**: Server can efficiently query databases using indexes
- **Lower client-side resource usage**: App processes only the filtered subset of data
- **More scalable**: Works well as inventory grows to thousands or millions of items
- **Can leverage complex database operations**: Server can perform advanced filtering that would be inefficient on mobile

**Cons:**
- **Increased network traffic**: Each filter change requires a new API request
- **Higher server load**: More processing required on the backend for each request
- **Network latency**: Users experience delay when changing filters while waiting for response
- **More complex API design**: Requires well-designed query parameter structure
- **Dependency on network**: Filtering doesn't work when offline

### 2. 🔧 Selected Approach & Implementation

For this furniture store application, I've selected **Approach 2: Server-side Filtering** as the primary solution for the following reasons:

1. **Scalability**: As noted in Task 3, the furniture inventory is expected to grow exponentially, making client-side filtering increasingly impractical.
2. **Resource efficiency**: Mobile devices have limited resources, and downloading the entire dataset would be wasteful.
3. **User experience**: While there's some latency with each filter change, the overall experience is better than having the app slow down with large datasets.
4. **Most common in real world**: This is the default approach used by Amazon and so on. It's easier to apply pagination, share search results and so on.

#### Implementation Details
The FurnitureStoreAPI handles filtering directly in the backend. When the client sends a search request, it can include optional query parameters like brand and category. The API reads these parameters and applies them to the search logic, returning only items that match both the search term and selected filters.

This is done by:

1. **Parsing** the query parameters from the request.
2. **Filtering** the list of furniture items in the database or mock data using the provided values.
3. **Returning** the filtered results to the client.
For example, a request like `/api/search/chair?brand=Acme&category=Office` will only return chairs from the brand "Acme" in the "Office" category.

This approach keeps the client lightweight and ensures users always get relevant results, even as the inventory grows.

--------------------------------------------------------------------------------

# 🛋️ Solution - Task 3: Scalable Fast Search

## 🗒️ API pagination

### 1. 🤓 Concept

Pagination is a crucial optimization technique for handling large datasets in API responses, particularly important for a furniture store application that expects exponential growth in its inventory. Here's why pagination is essential and how it improves scalability:

**Benefits of Pagination:**

1. **Optimized Response Times**
   - Instead of sending thousands of items at once, the API returns a manageable subset
   - Reduces server processing time and memory usage
   - Faster initial page load for users

2. **Network Efficiency**
   - Smaller payload sizes reduce bandwidth consumption
   - Better mobile data usage for users
   - Reduced risk of timeout errors on slow connections

3. **Resource Management**
   - Server resources are used more efficiently by processing smaller chunks
   - Client devices handle less data at once, preventing memory issues
   - Improved application responsiveness

4. **Better User Experience**
   - Users can see initial results quickly
   - Smooth scrolling and loading of additional items
   - Progress indication through page numbers or infinite scroll

5. **Scalability Benefits**
   - Handles growing datasets without performance degradation
   - Enables efficient database queries through proper indexing
   - Allows for better cache management
   - Supports concurrent users more effectively

### 2. 🔧 Implementation

The implementation is done in the API side following most recommended approaches.
🧠 NOTICE: This implementation is done purelly by code since this API relies on mock data and not a real database.
In a real world scenario we would use an `ORM` that would apply pagination and filtering internally 😉

1. **API Endpoint Structure**
   - Base endpoint: `/api/search/:searchTerm`
   - Query parameters:
     - `page`: Current page number (defaults to 1)
     - `brand`: Optional filter for furniture brand
     - `category`: Optional filter for furniture category

2. **Pagination Metadata**
   The API returns a `PaginationMetadata` object with each response containing:
   - Current page number
   - Items per page
   - Total items available
   - Total pages
   - Navigation helpers (`hasNextPage`, `hasPreviousPage`)

3. **Response Structure**
   Each search response includes:
   - The search term used
   - Array of furniture items for the current page
   - Pagination metadata for client-side navigation

4. **Error Handling**
   - Invalid page numbers (< 1) are automatically corrected to page 1
   - Logging is implemented for debugging pagination issues
   - Empty result sets return a valid response with zero items

5. **Implementation Highlights**
   ```swift
   // Example API Response Structure
   struct SearchResponse {
       let searchTerm: String
       let furnitureItems: [FurnitureItem]
       let pagination: PaginationMetadata
   }
   ```

This implementation allows the iOS client to efficiently load furniture items in chunks, supporting both traditional pagination and infinite scroll patterns while maintaining optimal performance.

--------------------------------------------------------------------------------

# 🛋️ Solution - Section II: Design

please refer to [DIAGRAM.md](./DIAGRAM.md).