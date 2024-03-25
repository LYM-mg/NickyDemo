# Reference Journey Client

The client is used to make network requests. It makes these requests by utising the mobile-network-ios library and mobile-network-client-ios library.

If you want to add networking logic to your journey, you should add a HTTPClient dependency to your Configuration. Make sure you import the Mobile Network Client to your journey framework first before doing this. See the Configuration class on more details on how to add this dependency.

## Making Requests

A journey framework may make network requests by utilisting the `HTTPClient`'s `.fetch` API. 

Firsty, you must create a request. For example:

```swift
private static func branchRequest(for language: String) throws -> HTTPRequest {
    return try HTTPRequest(method: .get, path: "/sandbox/open-banking/v1.0/branches",
                           queryItems: [:],
                           headers: atmParams(for: language),
                           expectedEnrichments: [])
}
```
This request above specifies that the request is an `HTTP GET` request and specifies the path of the API. Query items, headers and other enrichments can also be configured here.

Next, you must feed this request to the `HTTPClient`'s `fetch` function:

```swift
httpClient.fetch(request) { result in
    switch result {
    case .success(let response):
        let responseData = response.body.content
        do {
            let decodedData = try JSONDecoder().decode(DataJson.self, from: responseData)
            let branches = decodedData.brandContainer.brands.flatMap { $0.branches.compactMap { $0 } }
            completion(.success(branches))
        } catch let decodingError {
            completion(.failure(decodingError))
        }
    case .failure(let error):
        completion(.failure(error))
    }
}
```

In the code above, we pass a request to the `fetch` function's `request` parameter. The Journey framework does not need to worry about constructing anything like a `URLSession`. Instead, the response is interception in the completion block.

Inside the completion block, you must check the `result` paramater inside the block for errors and deal with it. In the case of the Reference Journey, we pass the error back up to the caller of `getDetailList`.

If the result is successful, then you want to Decode it to your UI's model and also deal with any decoding errors you may encounter.

## Defining the client

Defining the client typically should be done by the Host app, rather than the Journey Framework. In the case of the Reference Journey, we provide a default client if the host app does not provide one. You can see this client by searching for the `defaultClient` function. However typically the host app should provide one.

The Journey framework's Host App provides the Client in the `ReferenceConfiguration` configuration:

```
ReferenceConfiguration(httpClient: try OpenBankingAPI.client(), languageConfiguration: languageConfiguration)
```

```
static func client() throws -> MobileNetworkHTTPClient {
    return try MobileNetworkHTTPClient(service: MobileNetworkClient.HTTPService(
                                            remote: MobileNetworkClient.HTTPService.Remote(host: "developer.hsbc.com.hk",
                                            path: ""),
                                            behavior: MobileNetworkClient.HTTPService.Behavior(timeout: 30)),
                                      enrichmentProviders: [OpenBankingEnrichmentProvider()],
                                      responseProcessors: [],
                                      pinningConfiguration: .off)
}
```

## Intercepting Requests

Additionally, the app may intercept requests by providing one or more `enrichmentProviders`. You may use instances of  `URLRequestEnrichmentProvider` to mutate the url request:

```
struct OpenBankingEnrichmentProvider: URLRequestEnrichmentProvider {
    func applies(to request: HTTPRequest) -> Bool {
        return true
    }

    func enrich(_ request: URLRequest) -> URLRequest {
        var mutatedRequest = request
        mutatedRequest.setValue("bf20849b-0f1f-429d-9d46-ca94a6704ca5", forHTTPHeaderField: "ClientID")
        mutatedRequest.setValue("62f690eb-2899-4811-8f72-a8fd53ecf10a", forHTTPHeaderField: "ClientSecret")
        return mutatedRequest
    }
}
```

In the example above, the app is providing the clientID and clientSecret to the Open Banking API request


## Intercepting Responses

Likewise, the app (or the journey) may intercept responses by providing a `HTTPResponseProcessing` instance in a similar fashion to how it provides a `URLRequestEnrichmentProvider` to the client
