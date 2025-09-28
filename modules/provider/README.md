# Deploy and Manage an OIDC Provider

This module allow to deploy a single OIDC Provider to setup OpenBao as an OIDC
Provider.

If `allowed_client_ids` and `scopes_supported` are provided, the clients and
scopes must already be deployed.

## 🚀 Usage

⚠️ In the first examples below, OIDC Provider can't be used since no
`allowed_client_ids` neither `scopes_supported` are provided.

### Deploy a minimal provider

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/provider"

  # Required variable
  name = "provider-name"
}
```

### Deploy a minimal provider in another namespace

You may want to deploy a provider in another namespace the one set in the
provider configuration.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/provider"
  namespace_path = "path"

  # Required variable
  name = "provider-name"
}
```

### Deploy a provider using all variables

To fully use all variables, some resources must be deployed first, such as an
identity (either a entity or a group), an OIDC key, an OIDC assignment, an OIDC
client and an OIDC scope.

```hcl
resource "vault_identity_oidc_key" "this" {
  name = "key-name"
}

resource "vault_identity_group" "this" {
  name = "group-name"
}

resource "vault_identity_oidc_assignment" "this" {
  name       = "assignment-name"
  group_ids  = [
    vault_identity_group.this.id
  ]
}

resource "vault_identity_oidc_client" "this" {
  name          = "client-name"
  key           = vault_identity_oidc_key.this.name
  redirect_uris = [
    "http://localhost/callback"
  ]
  assignments = [
    vault_identity_oidc_assignment.this.name
  ]
}

resource "vault_identity_oidc_scope" "this" {
  name        = "scope-name"
  template    = jsonencode(
    {
      groups = "{{identity.entity.groups.names}}",
    }
  )
}

module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/client"

  # Required variable
  name = "client-name"

  # Optional variables
  https_enabled = false
  issuer_host = "127.0.0.1:8200"
  allowed_client_ids = [
    vault_identity_oidc_client.this.client_id
  ]
  scopes_supported = [
    vault_identity_oidc_scope.this.name
  ]
}
```

<!-- BEGIN TF-DOCS -->
## ⚙️ Module Content

<details><summary>Click to reveal</summary>

### Table of Content

* [Requirements](#requirements)
* [Resources](#resources)
* [Inputs](#inputs)
  * [Required Inputs](#required-inputs)
  * [Optional Inputs](#optional-inputs)

### Requirements

* [opentofu](https://opentofu.org/docs/):
  `>= 1.8, < 2.0`
* [vault](https://search.opentofu.org/provider/hashicorp/vault/):
  `~>5.3`

### Resources

* [resource.vault_identity_oidc_provider.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/identity_oidc_provider)
  >

<!-- markdownlint-capture -->
### Inputs

<!-- markdownlint-disable -->
#### Required Inputs

* [name](#name)

##### `name`

String to set the name of the OIDC Application.
Will be used for all OIDC Provider associated resources (key, role, etc).

<div style="display:inline-block;width:100%;">
<div style="float:left;border-color:#FFFFFF;width:75%;">
<details><summary>Type</summary>

```hcl
string
```

</details>
</div>
</div>

#### Optional Inputs

* [namespace_path](#namespace_path)
* [issuer](#issuer)
* [https_enabled](#https_enabled)
* [allowed_client_ids](#allowed_client_ids)
* [scopes_supported](#scopes_supported)


##### `namespace_path`

Namespace where to deploy the identity if not the namespace set in the
provider.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  string
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  null
  ```

  </div>
</details>

##### `issuer`

The host for the issuer. Can be either host or host:port.
<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  string
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  null
  ```

  </div>
</details>

##### `https_enabled`

String, set to true if the issuer endpoint uses HTTPS.
<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  bool
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  null
  ```

  </div>
</details>

##### `allowed_client_ids`

Set of string, optional, the client IDs that are permitted to
use the provider. If empty, no clients are allowed. If [*], all clients are
allowed.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  set(string)
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  []
  ```

  </div>
</details>

##### `scopes_supported`

Set of string, optional, the scopes available for requesting on the provider.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  set(string)
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  []
  ```

  </div>
</details>
<!-- markdownlint-restore -->

</details>

<!-- END TF-DOCS -->
