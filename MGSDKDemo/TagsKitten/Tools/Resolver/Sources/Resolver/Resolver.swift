//
//  Copyright © 2021 HSBC plc. All rights reserved.
//

#if os(iOS)
    import SwiftUI
    import UIKit
#elseif os(macOS) || os(tvOS) || os(watchOS)
    import Foundation
    import SwiftUI
#else
    import Foundation
#endif

// swiftlint:disable file_length

protocol ResolverRegistering {
    static func registerAllServices()
}

/// The Resolving protocol is used to make the Resolver registries available to a given class.
protocol Resolving {
    var resolver: Resolver { get }
}

extension Resolving {
    var resolver: Resolver {
        Resolver.root
    }
}

/// Resolver is a Dependency Injection registry that registers Services for later resolution and
/// injection into newly constructed instances.
final class Resolver {
    // MARK: - Defaults

    /// Default registry used by the static Registration functions.
    static var main = Resolver()
    /// Default registry used by the static Resolution functions and by the Resolving protocol.
    static var root: Resolver = main
    /// Default scope applied when registering new objects.
    static var defaultScope: ResolverScope = .graph

    // MARK: - Lifecycle

    init(parent: Resolver? = nil) {
        if let parent = parent {
            childContainers.append(parent)
        }
    }

    /// Adds a child container to this container. Children will be searched if this container fails to find a registration factory
    /// that matches the desired type.
    func add(child: Resolver) {
        lock.lock()
        defer { lock.unlock() }
        childContainers.append(child)
    }

    /// Call function to force one-time initialization of the Resolver registries. Usually not needed as functionality
    /// occurs automatically the first time a resolution function is called.
    final func registerServices() {
        lock.lock()
        defer { lock.unlock() }
        registrationCheck()
    }

    /// Call function to force one-time initialization of the Resolver registries. Usually not needed as functionality
    /// occurs automatically the first time a resolution function is called.
    static var registerServices: (() -> Void)? = {
        lock.lock()
        defer { lock.unlock() }
        registrationCheck()
    }

    /// Called to effectively reset Resolver to its initial state, including recalling registerAllServices if it was provided. This will
    /// also reset the three known caches: application, cached, shared.
    static func reset() {
        lock.lock()
        defer { lock.unlock() }
        main = Resolver()
        root = main
        ResolverScope.application.reset()
        ResolverScope.cached.reset()
        ResolverScope.shared.reset()
        registrationNeeded = true
    }

    // MARK: - Service Registration

    /// Static shortcut function used to register a specifc Service type and its instantiating factory method.
    ///
    /// - parameter type: Type of Service being registered. Optional, may be inferred by factory result type.
    /// - parameter name: Named variant of Service being registered.
    /// - parameter factory: Closure that constructs and returns instances of the Service.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    static func register<Service>(
        _ type: Service.Type = Service.self,
        name: Resolver.Name? = nil,
        factory: @escaping ResolverFactory<Service>
    ) -> ResolverOptions<Service> {
        main.register(type, name: name, factory: factory)
    }

    /// Static shortcut function used to register a specifc Service type and its instantiating factory method.
    ///
    /// - parameter type: Type of Service being registered. Optional, may be inferred by factory result type.
    /// - parameter name: Named variant of Service being registered.
    /// - parameter factory: Closure that constructs and returns instances of the Service.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    static func register<Service>(
        _ type: Service.Type = Service.self,
        name: Resolver.Name? = nil,
        factory: @escaping ResolverFactoryResolver<Service>
    ) -> ResolverOptions<Service> {
        main.register(type, name: name, factory: factory)
    }

    /// Static shortcut function used to register a specifc Service type and its instantiating factory method with multiple argument support.
    ///
    /// - parameter type: Type of Service being registered. Optional, may be inferred by factory result type.
    /// - parameter name: Named variant of Service being registered.
    /// - parameter factory: Closure that accepts arguments and constructs and returns instances of the Service.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    static func register<Service>(
        _ type: Service.Type = Service.self,
        name: Resolver.Name? = nil,
        factory: @escaping ResolverFactoryArgumentsN<Service>
    ) -> ResolverOptions<Service> {
        main.register(type, name: name, factory: factory)
    }

    /// Registers a specifc Service type and its instantiating factory method.
    ///
    /// - parameter type: Type of Service being registered. Optional, may be inferred by factory result type.
    /// - parameter name: Named variant of Service being registered.
    /// - parameter factory: Closure that constructs and returns instances of the Service.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    final func register<Service>(
        _ type: Service.Type = Service.self,
        name: Resolver.Name? = nil,
        factory: @escaping ResolverFactory<Service>
    ) -> ResolverOptions<Service> {
        lock.lock()
        defer { lock.unlock() }
        let key = ObjectIdentifier(Service.self).hashValue
        let registration = ResolverRegistrationOnly(resolver: self, key: key, name: name, factory: factory)
        add(registration: registration, with: key, name: name)
        return registration
    }

    /// Registers a specifc Service type and its instantiating factory method.
    ///
    /// - parameter type: Type of Service being registered. Optional, may be inferred by factory result type.
    /// - parameter name: Named variant of Service being registered.
    /// - parameter factory: Closure that constructs and returns instances of the Service.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    final func register<Service>(
        _ type: Service.Type = Service.self,
        name: Resolver.Name? = nil,
        factory: @escaping ResolverFactoryResolver<Service>
    ) -> ResolverOptions<Service> {
        lock.lock()
        defer { lock.unlock() }
        let key = ObjectIdentifier(Service.self).hashValue
        let registration = ResolverRegistrationResolver(resolver: self, key: key, name: name, factory: factory)
        add(registration: registration, with: key, name: name)
        return registration
    }

    /// Registers a specifc Service type and its instantiating factory method with multiple argument support.
    ///
    /// - parameter type: Type of Service being registered. Optional, may be inferred by factory result type.
    /// - parameter name: Named variant of Service being registered.
    /// - parameter factory: Closure that accepts arguments and constructs and returns instances of the Service.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    final func register<Service>(
        _ type: Service.Type = Service.self,
        name: Resolver.Name? = nil,
        factory: @escaping ResolverFactoryArgumentsN<Service>
    ) -> ResolverOptions<Service> {
        lock.lock()
        defer { lock.unlock() }
        let key = ObjectIdentifier(Service.self).hashValue
        let registration = ResolverRegistrationArgumentsN(resolver: self, key: key, name: name, factory: factory)
        add(registration: registration, with: key, name: name)
        return registration
    }

    // MARK: - Service Resolution

    /// Static function calls the root registry to resolve a given Service type.
    ///
    /// - parameter type: Type of Service being resolved. Optional, may be inferred by assignment result type.
    /// - parameter name: Named variant of Service being resolved.
    /// - parameter args: Optional arguments that may be passed to registration factory.
    ///
    /// - returns: Instance of specified Service.
    static func resolve<Service>(_ type: Service.Type = Service.self, name: Resolver.Name? = nil, args: Any? = nil) -> Service {
        lock.lock()
        defer { lock.unlock() }
        registrationCheck()
        if let registration = root.lookup(type, name: name),
            let service = registration.scope.resolve(resolver: root, registration: registration, args: args) {
            return service
        }
        fatalError("RESOLVER: '\(Service.self):\(name?.rawValue ?? "NONAME")' not resolved. To disambiguate optionals use resolver.optional().")
    }

    /// Resolves and returns an instance of the given Service type from the current registry or from its
    /// parent registries.
    ///
    /// - parameter type: Type of Service being resolved. Optional, may be inferred by assignment result type.
    /// - parameter name: Named variant of Service being resolved.
    /// - parameter args: Optional arguments that may be passed to registration factory.
    ///
    /// - returns: Instance of specified Service.
    ///
    final func resolve<Service>(_ type: Service.Type = Service.self, name: Resolver.Name? = nil, args: Any? = nil) -> Service {
        lock.lock()
        defer { lock.unlock() }
        registrationCheck()
        if let registration = lookup(type, name: name),
            let service = registration.scope.resolve(resolver: self, registration: registration, args: args) {
            return service
        }
        fatalError("RESOLVER: '\(Service.self):\(name?.rawValue ?? "NONAME")' not resolved. To disambiguate optionals use resolver.optional().")
    }

    /// Static function calls the root registry to resolve an optional Service type.
    ///
    /// - parameter type: Type of Service being resolved. Optional, may be inferred by assignment result type.
    /// - parameter name: Named variant of Service being resolved.
    /// - parameter args: Optional arguments that may be passed to registration factory.
    ///
    /// - returns: Instance of specified Service.
    ///
    static func optional<Service>(_ type: Service.Type = Service.self, name: Resolver.Name? = nil, args: Any? = nil) -> Service? {
        lock.lock()
        defer { lock.unlock() }
        registrationCheck()
        if let registration = root.lookup(type, name: name),
            let service = registration.scope.resolve(resolver: root, registration: registration, args: args) {
            return service
        }
        return nil
    }

    /// Resolves and returns an optional instance of the given Service type from the current registry or
    /// from its parent registries.
    ///
    /// - parameter type: Type of Service being resolved. Optional, may be inferred by assignment result type.
    /// - parameter name: Named variant of Service being resolved.
    /// - parameter args: Optional arguments that may be passed to registration factory.
    ///
    /// - returns: Instance of specified Service.
    ///
    final func optional<Service>(_ type: Service.Type = Service.self, name: Resolver.Name? = nil, args: Any? = nil) -> Service? {
        lock.lock()
        defer { lock.unlock() }
        registrationCheck()
        if let registration = lookup(type, name: name),
            let service = registration.scope.resolve(resolver: self, registration: registration, args: args) {
            return service
        }
        return nil
    }

    // MARK: - Internal

    /// Internal function searches the current and parent registries for a ResolverRegistration<Service> that matches
    /// the supplied type and name.
    private final func lookup<Service>(_ type: Service.Type, name: Resolver.Name?) -> ResolverRegistration<Service>? {
        let key = ObjectIdentifier(Service.self).hashValue
        let containerName = name?.rawValue ?? NONAME
        if let container = registrations[key], let registration = container[containerName] {
            return registration as? ResolverRegistration<Service>
        }
        for child in childContainers {
            if let registration = child.lookup(type, name: name) {
                return registration
            }
        }
        return nil
    }

    /// Internal function adds a new registration to the proper container.
    private final func add<Service>(registration: ResolverRegistration<Service>, with key: Int, name: Resolver.Name?) {
        if var container = registrations[key] {
            container[name?.rawValue ?? NONAME] = registration
            registrations[key] = container
        } else {
            registrations[key] = [name?.rawValue ?? NONAME: registration]
        }
    }

    private let NONAME = "*"
    private let lock = Resolver.lock
    private var childContainers: [Resolver] = []
    private var registrations = [Int: [String: Any]]()
}

/// Resolving an instance of a service is a recursive process (service A needs a B which needs a C).
private final class ResolverRecursiveLock {
    init() {
        pthread_mutexattr_init(&recursiveMutexAttr)
        pthread_mutexattr_settype(&recursiveMutexAttr, PTHREAD_MUTEX_RECURSIVE)
        pthread_mutex_init(&recursiveMutex, &recursiveMutexAttr)
    }

    @inline(__always)
    func lock() {
        pthread_mutex_lock(&recursiveMutex)
    }

    @inline(__always)
    func unlock() {
        pthread_mutex_unlock(&recursiveMutex)
    }

    private var recursiveMutex = pthread_mutex_t()
    private var recursiveMutexAttr = pthread_mutexattr_t()
}

extension Resolver {
    fileprivate static let lock = ResolverRecursiveLock()
}

/// Resolver Service Name Space Support
extension Resolver {
    /// Internal class used by Resolver for typed name space support.
    struct Name: ExpressibleByStringLiteral {
        let rawValue: String
        init(_ rawValue: String) {
            self.rawValue = rawValue
        }

        init(stringLiteral: String) {
            rawValue = stringLiteral
        }

        static func name(fromString string: String?) -> Name? {
            if let string = string { return Name(string) }
            return nil
        }
    }
}

/// Resolver Multiple Argument Support
extension Resolver {
    /// Internal class used by Resolver for multiple argument support.
    struct Args {
        private var args: [String: Any?]

        init(_ args: Any?) {
            if let args = args as? Args {
                self.args = args.args
            } else if let args = args as? [String: Any?] {
                self.args = args
            } else {
                self.args = ["": args]
            }
        }

        #if swift(>=5.2)
            func callAsFunction<T>() -> T {
                assert(args.count == 1, "argument order indeterminate, use keyed arguments")
                return (args.first?.value as? T)!
            }

            func callAsFunction<T>(_ key: String) -> T {
                (args[key] as? T)!
            }
        #endif

        func optional<T>() -> T? {
            args.first?.value as? T
        }

        func optional<T>(_ key: String) -> T? {
            args[key] as? T
        }

        func get<T>() -> T {
            assert(args.count == 1, "argument order indeterminate, use keyed arguments")
            return (args.first?.value as? T)!
        }

        func get<T>(_ key: String) -> T {
            (args[key] as? T)!
        }
    }
}

// Registration Internals

private var registrationNeeded: Bool = true

@inline(__always)
private func registrationCheck() {
    guard registrationNeeded else {
        return
    }
    if let registering = (Resolver.root as Any) as? ResolverRegistering {
        type(of: registering).registerAllServices()
    }
    registrationNeeded = false
}

typealias ResolverFactory<Service> = () -> Service?
typealias ResolverFactoryResolver<Service> = (_ resolver: Resolver) -> Service?
typealias ResolverFactoryArgumentsN<Service> = (_ resolver: Resolver, _ args: Resolver.Args) -> Service?
typealias ResolverFactoryMutator<Service> = (_ resolver: Resolver, _ service: Service) -> Void
typealias ResolverFactoryMutatorArgumentsN<Service> = (_ resolver: Resolver, _ service: Service, _ args: Resolver.Args) -> Void

/// A ResolverOptions instance is returned by a registration function in order to allow additonal configuratiom. (e.g. scopes, etc.)
class ResolverOptions<Service> {
    // MARK: - Parameters

    var scope: ResolverScope

    fileprivate var mutator: ResolverFactoryMutator<Service>?
    fileprivate var mutatorWithArgumentsN: ResolverFactoryMutatorArgumentsN<Service>?
    fileprivate weak var resolver: Resolver?

    // MARK: - Lifecycle

    init(resolver: Resolver) {
        self.resolver = resolver
        scope = Resolver.defaultScope
    }

    // MARK: - Fuctionality

    /// Indicates that the registered Service also implements a specific protocol that may be resolved on
    /// its own.
    ///
    /// - parameter type: Type of protocol being registered.
    /// - parameter name: Named variant of protocol being registered.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    final func implements<Protocol>(_ type: Protocol.Type, name: Resolver.Name? = nil) -> ResolverOptions<Service> {
        resolver?.register(type.self, name: name) { r, args in r.resolve(Service.self, args: args) as? Protocol }
        return self
    }

    /// Allows easy assignment of injected properties into resolved Service.
    ///
    /// - parameter block: Resolution block.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    final func resolveProperties(_ block: @escaping ResolverFactoryMutator<Service>) -> ResolverOptions<Service> {
        mutator = block
        return self
    }

    /// Allows easy assignment of injected properties into resolved Service.
    ///
    /// - parameter block: Resolution block that also receives resolution arguments.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    final func resolveProperties(_ block: @escaping ResolverFactoryMutatorArgumentsN<Service>) -> ResolverOptions<Service> {
        mutatorWithArgumentsN = block
        return self
    }

    /// Defines scope in which requested Service may be cached.
    ///
    /// - parameter block: Resolution block.
    ///
    /// - returns: ResolverOptions instance that allows further customization of registered Service.
    ///
    @discardableResult
    final func scope(_ scope: ResolverScope) -> ResolverOptions<Service> {
        self.scope = scope
        return self
    }

    /// Internal function to apply mutations with and w/o arguments
    fileprivate func mutate(_ service: Service, resolver: Resolver, args: Any?) {
        mutator?(resolver, service)
        if let mutatorWithArgumentsN = mutatorWithArgumentsN {
            mutatorWithArgumentsN(resolver, service, Resolver.Args(args))
        }
    }
}

/// ResolverRegistration base class stores the registration keys.
class ResolverRegistration<Service>: ResolverOptions<Service> {
    var key: Int
    var cacheKey: String

    init(resolver: Resolver, key: Int, name: Resolver.Name?) {
        self.key = key
        if let namedService = name {
            cacheKey = String(key) + ":" + namedService.rawValue
        } else {
            cacheKey = String(key)
        }
        super.init(resolver: resolver)
    }

    func resolve(resolver: Resolver, args: Any?) -> Service? {
        fatalError("abstract function")
    }
}

/// ResolverRegistration stores a service definition and its factory closure.
final class ResolverRegistrationOnly<Service>: ResolverRegistration<Service> {
    var factory: ResolverFactory<Service>

    init(resolver: Resolver, key: Int, name: Resolver.Name?, factory: @escaping ResolverFactory<Service>) {
        self.factory = factory
        super.init(resolver: resolver, key: key, name: name)
    }

    override final func resolve(resolver: Resolver, args: Any?) -> Service? {
        guard let service = factory() else {
            return nil
        }
        mutate(service, resolver: resolver, args: args)
        return service
    }
}

/// ResolverRegistrationResolver stores a service definition and its factory closure.
final class ResolverRegistrationResolver<Service>: ResolverRegistration<Service> {
    var factory: ResolverFactoryResolver<Service>

    init(resolver: Resolver, key: Int, name: Resolver.Name?, factory: @escaping ResolverFactoryResolver<Service>) {
        self.factory = factory
        super.init(resolver: resolver, key: key, name: name)
    }

    override final func resolve(resolver: Resolver, args: Any?) -> Service? {
        guard let service = factory(resolver) else {
            return nil
        }
        mutate(service, resolver: resolver, args: args)
        return service
    }
}

/// ResolverRegistrationArguments stores a service definition and its factory closure.
final class ResolverRegistrationArgumentsN<Service>: ResolverRegistration<Service> {
    var factory: ResolverFactoryArgumentsN<Service>

    init(resolver: Resolver, key: Int, name: Resolver.Name?, factory: @escaping ResolverFactoryArgumentsN<Service>) {
        self.factory = factory
        super.init(resolver: resolver, key: key, name: name)
    }

    override final func resolve(resolver: Resolver, args: Any?) -> Service? {
        guard let service = factory(resolver, Resolver.Args(args)) else {
            return nil
        }
        mutate(service, resolver: resolver, args: args)
        return service
    }
}

// Scopes

/// Resolver scopes exist to control when resolution occurs and how resolved instances are cached. (If at all.)
protocol ResolverScopeType: AnyObject {
    func resolve<Service>(resolver: Resolver, registration: ResolverRegistration<Service>, args: Any?) -> Service?
}

class ResolverScope: ResolverScopeType {
    // Moved definitions to ResolverScope to allow for dot notation access

    /// All application scoped services exist for lifetime of the app. (e.g Singletons)
    static let application = ResolverScopeCache()
    /// Cached services exist for lifetime of the app or until their cache is reset.
    static let cached = ResolverScopeCache()
    /// Graph services are initialized once and only once during a given resolution cycle. This is the default scope.
    static let graph = ResolverScopeGraph()
    /// Shared services persist while strong references to them exist. They're then deallocated until the next resolve.
    static let shared = ResolverScopeShare()
    /// Unique services are created and initialized each and every time they're resolved.
    static let unique = ResolverScopeUnique()

    // abstract base for class never called
    func resolve<Service>(resolver: Resolver, registration: ResolverRegistration<Service>, args: Any?) -> Service? {
        fatalError("abstract")
    }
}

extension Resolver {
    // Resolver scope definitions maintained for compatibility with previous usage.
    @available(swift, deprecated: 4.1, message: "Please use .application to access scope.")
    static let application = ResolverScope.application
    @available(swift, deprecated: 4.1, message: "Please use .cached to access scope.")
    static let cached = ResolverScope.cached
    @available(swift, deprecated: 4.1, message: "Please use .graph to access scope.")
    static let graph = ResolverScope.graph
    @available(swift, deprecated: 4.1, message: "Please use .shared to access scope.")
    static let shared = ResolverScope.shared
    @available(swift, deprecated: 4.1, message: "Please use .unique to access scope.")
    static let unique = ResolverScope.unique
}

/// Cached services exist for lifetime of the app or until their cache is reset.
class ResolverScopeCache: ResolverScope {
    override init() {}

    override final func resolve<Service>(resolver: Resolver, registration: ResolverRegistration<Service>, args: Any?) -> Service? {
        if let service = cachedServices[registration.cacheKey] as? Service {
            return service
        }
        let service = registration.resolve(resolver: resolver, args: args)
        if let service = service {
            cachedServices[registration.cacheKey] = service
        }
        return service
    }

    final func reset() {
        cachedServices.removeAll()
    }

    fileprivate var cachedServices = [String: Any](minimumCapacity: 32)
}

/// Graph services are initialized once and only once during a given resolution cycle. This is the default scope.
final class ResolverScopeGraph: ResolverScope {
    override init() {}

    override final func resolve<Service>(resolver: Resolver, registration: ResolverRegistration<Service>, args: Any?) -> Service? {
        if let service = graph[registration.cacheKey] as? Service {
            return service
        }
        resolutionDepth += 1
        let service = registration.resolve(resolver: resolver, args: args)
        resolutionDepth -= 1
        if resolutionDepth == 0 {
            graph.removeAll()
        } else if let service = service, type(of: service as Any) is AnyClass {
            graph[registration.cacheKey] = service
        }
        return service
    }

    private var graph = [String: Any?](minimumCapacity: 32)
    private var resolutionDepth: Int = 0
}

/// Shared services persist while strong references to them exist. They're then deallocated until the next resolve.
final class ResolverScopeShare: ResolverScope {
    override init() {}

    override final func resolve<Service>(resolver: Resolver, registration: ResolverRegistration<Service>, args: Any?) -> Service? {
        if let service = cachedServices[registration.cacheKey]?.service as? Service {
            return service
        }
        let service = registration.resolve(resolver: resolver, args: args)
        if let service = service, type(of: service as Any) is AnyClass {
            cachedServices[registration.cacheKey] = BoxWeak(service: service as AnyObject)
        }
        return service
    }

    final func reset() {
        cachedServices.removeAll()
    }

    private struct BoxWeak {
        weak var service: AnyObject?
    }

    private var cachedServices = [String: BoxWeak](minimumCapacity: 32)
}

/// Unique services are created and initialized each and every time they're resolved.
final class ResolverScopeUnique: ResolverScope {
    override init() {}
    override final func resolve<Service>(resolver: Resolver, registration: ResolverRegistration<Service>, args: Any?) -> Service? {
        registration.resolve(resolver: resolver, args: args)
    }
}

#if os(iOS)
    /// Storyboard Automatic Resolution Protocol
    protocol StoryboardResolving: Resolving {
        func resolveViewController()
    }

    /// Storyboard Automatic Resolution Trigger
    extension UIViewController {
        // swiftlint:disable unused_setter_value
        @objc dynamic var resolving: Bool {
            get {
                true
            }
            set {
                if let vc = self as? StoryboardResolving {
                    vc.resolveViewController()
                }
            }
        }
    }
#endif

// Swift Property Wrappers

#if swift(>=5.1)
    /// Immediate injection property wrapper.
    ///
    /// Wrapped dependent service is resolved immediately using Resolver.root upon struct initialization.
    ///
    @propertyWrapper struct Injected<Service> {
        private var service: Service
        init() {
            service = Resolver.resolve(Service.self)
        }

        init(name: Resolver.Name? = nil, container: Resolver? = nil) {
            service = container?.resolve(Service.self, name: name) ?? Resolver.resolve(Service.self, name: name)
        }

        var wrappedValue: Service {
            get { service }
            mutating set { service = newValue }
        }

        var projectedValue: Injected<Service> {
            get { self }
            mutating set { self = newValue }
        }
    }

    /// OptionalInjected property wrapper.
    ///
    /// If available, wrapped dependent service is resolved immediately using Resolver.root upon struct initialization.
    ///
    @propertyWrapper struct OptionalInjected<Service> {
        private var service: Service?
        init() {
            service = Resolver.optional(Service.self)
        }

        init(name: Resolver.Name? = nil, container: Resolver? = nil) {
            service = container?.optional(Service.self, name: name) ?? Resolver.optional(Service.self, name: name)
        }

        var wrappedValue: Service? {
            get { service }
            mutating set { service = newValue }
        }

        var projectedValue: OptionalInjected<Service> {
            get { self }
            mutating set { self = newValue }
        }
    }

    /// Lazy injection property wrapper. Note that embedded container and name properties will be used if set prior to service instantiation.
    ///
    /// Wrapped dependent service is not resolved until service is accessed.
    ///
    @propertyWrapper struct LazyInjected<Service> {
        private var lock = Resolver.lock
        private var initialize: Bool = true
        private var service: Service!
        var container: Resolver?
        var name: Resolver.Name?
        var args: Any?
        init() {}
        init(name: Resolver.Name? = nil, container: Resolver? = nil) {
            self.name = name
            self.container = container
        }

        var isEmpty: Bool {
            lock.lock()
            defer { lock.unlock() }
            return service == nil
        }

        var wrappedValue: Service {
            mutating get {
                lock.lock()
                defer { lock.unlock() }
                if initialize {
                    self.initialize = false
                    self.service = container?.resolve(Service.self, name: name, args: args) ?? Resolver.resolve(Service.self, name: name, args: args)
                }
                return service
            }
            mutating set {
                lock.lock()
                defer { lock.unlock() }
                initialize = false
                service = newValue
            }
        }

        var projectedValue: LazyInjected<Service> {
            get { self }
            mutating set { self = newValue }
        }

        mutating func release() {
            lock.lock()
            defer { lock.unlock() }
            service = nil
        }
    }

    /// Weak lazy injection property wrapper. Note that embedded container and name properties will be used if set prior to service instantiation.
    ///
    /// Wrapped dependent service is not resolved until service is accessed.
    ///
    @propertyWrapper struct WeakLazyInjected<Service> {
        private var lock = Resolver.lock
        private var initialize: Bool = true
        private weak var service: AnyObject?
        var container: Resolver?
        var name: Resolver.Name?
        var args: Any?
        init() {}
        init(name: Resolver.Name? = nil, container: Resolver? = nil) {
            self.name = name
            self.container = container
        }

        var isEmpty: Bool {
            lock.lock()
            defer { lock.unlock() }
            return service == nil
        }

        var wrappedValue: Service? {
            mutating get {
                lock.lock()
                defer { lock.unlock() }
                if initialize {
                    self.initialize = false
                    self.service = (container?.resolve(Service.self, name: name, args: args) ?? Resolver.resolve(Service.self, name: name, args: args)) as AnyObject
                }
                return service as? Service
            }
            mutating set {
                lock.lock()
                defer { lock.unlock() }
                initialize = false
                service = newValue as AnyObject
            }
        }

        var projectedValue: WeakLazyInjected<Service> {
            get { self }
            mutating set { self = newValue }
        }
    }

    #if os(iOS) || os(macOS) || os(tvOS) || os(watchOS)
        /// Immediate injection property wrapper for SwiftUI ObservableObjects. This wrapper is meant for use in SwiftUI Views and exposes
        /// bindable objects similar to that of SwiftUI @observedObject and @environmentObject.
        ///
        /// Dependent service must be of type ObservableObject. Updating object state will trigger view update.
        ///
        /// Wrapped dependent service is resolved immediately using Resolver.root upon struct initialization.
        ///
        @available(OSX 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
        @propertyWrapper struct InjectedObject<Service>: DynamicProperty where Service: ObservableObject {
            @ObservedObject private var service: Service
            init() {
                service = Resolver.resolve(Service.self)
            }

            init(name: Resolver.Name? = nil, container: Resolver? = nil) {
                service = container?.resolve(Service.self, name: name) ?? Resolver.resolve(Service.self, name: name)
            }

            var wrappedValue: Service {
                get { service }
                mutating set { service = newValue }
            }

            var projectedValue: ObservedObject<Service>.Wrapper {
                $service
            }
        }
    #endif
#endif
