# Tinfoil Admin SDK

[![CI](https://github.com/tinfoilsh/admin-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/tinfoilsh/admin-sdk/actions/workflows/ci.yml)
[![Go Reference](https://pkg.go.dev/badge/github.com/tinfoilsh/admin-sdk/go.svg)](https://pkg.go.dev/github.com/tinfoilsh/admin-sdk/go)
[![crates.io](https://img.shields.io/crates/v/tinfoil-admin-sdk.svg)](https://crates.io/crates/tinfoil-admin-sdk)
[![docs.rs](https://img.shields.io/docsrs/tinfoil-admin-sdk)](https://docs.rs/tinfoil-admin-sdk)

Go, Rust and TypeScript SDKs for interacting with the [Tinfoil Admin API](https://docs.tinfoil.sh/admin/admin-api). Every request requires an [admin API key](https://docs.tinfoil.sh/admin/get-admin-key).

## Go

```go
import (
	"github.com/tinfoilsh/admin-sdk/go/apis"
	"github.com/tinfoilsh/admin-sdk/go/runtime"
)

client := runtime.NewClient("https://api.tinfoil.sh", runtime.WithAuth(runtime.BearerAuth{Token: os.Getenv("TINFOIL_ADMIN_KEY")}))
containers, err := apis.NewContainersAPI(client).ListContainers(ctx)
```

## Rust

```rust
use tinfoil_admin_sdk::apis::ContainersApi;
use tinfoil_admin_sdk::runtime::{auth::BearerAuth, client::Client};

let client = Client::new("https://api.tinfoil.sh").with_auth(BearerAuth::new(std::env::var("TINFOIL_ADMIN_KEY")?));
let containers = ContainersApi::new(&client).list_containers().await?;
```

## TypeScript

```ts
import { Configuration, ContainersApi } from '@tinfoilsh/admin';

const api = new ContainersApi(new Configuration({ accessToken: process.env.TINFOIL_ADMIN_KEY }));
const containers = await api.listContainers();
```

## Regenerating

`./generate.sh` regenerates all three clients from https://api.tinfoil.sh/openapi.yaml. CI, which also runs daily, fails when the committed clients no longer match it.
