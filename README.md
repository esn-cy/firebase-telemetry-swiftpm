# Firebase Telemetry (SwiftPM)

Minimal Swift Package Manager wrapper exposing **only** Firebase telemetry products:

- `FirebaseCore`
- `FirebaseAnalytics`
- `FirebaseCrashlytics`
- `FirebasePerformance`

Binary release artifacts are referenced directly from [akaffenberger/firebase-ios-sdk-xcframeworks](https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks) (`13.3.0`), avoiding the ~1+ GB of unused `firebase-ios-sdk` git history, `grpc-binary`, `abseil-cpp-binary`, `leveldb`, and Firestore/Auth/Storage/Messaging frameworks.

Shared Google base packages (`nanopb`, `GoogleDataTransport`, `GoogleUtilities`, `promises`) are resolved from source so they deduplicate cleanly alongside `mlkit-barcode-swiftpm`.

## Usage (Kotlin Multiplatform `swiftPMDependencies`)

```kotlin
swiftPMDependencies {
    iosMinimumDeploymentTarget.set("15.5")
    swiftPackage(
        url = "https://github.com/esn-cy/firebase-telemetry-swiftpm",
        version = "13.3.0",
        products = listOf(
            "FirebaseCore",
            "FirebaseAnalytics",
            "FirebaseCrashlytics",
            "FirebasePerformance",
        ),
    )
}
```
