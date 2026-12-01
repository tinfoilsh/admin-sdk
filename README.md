# Tinfoil Admin SDK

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
use tinfoil_admin::apis::ContainersApi;
use tinfoil_admin::runtime::{auth::BearerAuth, client::Client};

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

`./generate.sh` regenerates all three clients from `openapi.yaml`. A daily workflow fetches the document from https://api.tinfoil.sh/openapi.yaml and opens a pull request when the clients change.
