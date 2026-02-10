# atosw-samples — Test Apps for Symbolication Testing

Sample C/ObjC/Swift applications used to test the [atosw](https://github.com/whatap/atosw) symbolication system.

These apps are compiled with debug symbols, then dSYM bundles are generated and converted to `.atosw` format for end-to-end symbolication testing.

## Test Apps

| App | Language | Files | Functions | Description |
|-----|----------|-------|-----------|-------------|
| `c-app/` | C | 2 | 14 | Basic C application |
| `objc/` | Objective-C | 7 | ~20 | Small ObjC app (3 classes) |
| `objc-large/` | Objective-C | 39 | 261 | Large ObjC app (19 classes, 35 source files) |
| `swift/` | Swift | 4 | ~15 | Small Swift app |
| `swift-large/` | Swift | 16 | 483 | Large Swift app (15 types + extensions) |

## Build Instructions

### Prerequisites

- Xcode Command Line Tools (`xcode-select --install`)
- atosw Rust CLI ([whatap/atosw-rust](https://github.com/whatap/atosw-rust))

### C App

```bash
cd c-app
clang -g -O0 -o test_app main.c utils.c
dsymutil test_app
atosw build --dsym test_app.dSYM --output test_app.atosw
```

### Objective-C App

```bash
cd objc
clang -g -O0 -fobjc-arc -framework Foundation \
  -o objc_app main.m WPAppDelegate.m WPCrashReporter.m WPNetworkManager.m
dsymutil objc_app
atosw build --dsym objc_app.dSYM --output objc_app.atosw
```

### Large Objective-C App

```bash
cd objc-large
clang -g -O0 -fobjc-arc -framework Foundation \
  -o objc_large_app main.m WP*.m
dsymutil objc_large_app
atosw build --dsym objc_large_app.dSYM --output objc_large_app.atosw
```

### Swift App

```bash
cd swift
swiftc -g -Onone -o swift_app main.swift AppDelegate.swift CrashHandler.swift NetworkConfig.swift
dsymutil swift_app
atosw build --dsym swift_app.dSYM --output swift_app.atosw
```

### Large Swift App

```bash
cd swift-large
swiftc -g -Onone -save-temps -o swift_large_app *.swift
dsymutil swift_large_app
atosw build --dsym swift_large_app.dSYM --output swift_large_app.atosw
```

## Verification Workflow

```bash
# 1. Build the app with debug symbols
clang -g -O0 -o app main.c

# 2. Generate dSYM
dsymutil app

# 3. Convert to .atosw
atosw build --dsym app.dSYM --output app.atosw

# 4. Look up addresses
atosw lookup -o app.atosw -l 0x0 0x100001234

# 5. Compare with Apple atos
atos -o app.dSYM -l 0x0 0x100001234
```

## Related Repositories

- [whatap/atosw](https://github.com/whatap/atosw) — Project hub (documentation)
- [whatap/atosw-rust](https://github.com/whatap/atosw-rust) — Phase 1: dSYM → .atosw converter
- [whatap/atosw-kotlin](https://github.com/whatap/atosw-kotlin) — Phase 2: .atosw reader & symbolication

## License

MIT
