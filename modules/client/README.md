# Deploy and Manage an OIDC Client

This module allow to deploy a single Client to be used when setting up OpenBao as
an OIDC Provider.

A Key must be previously deployed.

If `member_group_ids` is provided, the groups must already be deployed.

## 🚀 Usage

⚠️ In the first example below, no OIDC group will be able to use this client
neither any application as no `member_group_ids` nor `redirect_uris` are
defined.

### Deploy a minimal client

```hcl
resource "vault_identity_oidc_key" "this" {
  name = "key-name"
}

module "oidc_client" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/client"

  # Required variable
  name = "client-name"
  key  = vault_identity_oidc_key.this.name
}
```

### Deploy a minimal Client in another namespace

You may want to deploy a client in another namespace the one set in the provider
configuration.

```hcl
local {
  namespace = "path"
}

resource "vault_identity_oidc_key" "this" {
  namespace = local.namespace

  name = "key-name"
}

module "oidc_client" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/client"
  namespace_path = local.namespace

  # Required variable
  name = "client-name"
  key  = vault_identity_oidc_key.this.name
}
```

### Deploy a client using all variables

```hcl
resource "vault_identity_group" "this" {
  name = "group-name"
}

resource "vault_identity_oidc_key" "this" {
  name = "key-name"
}

module "oidc_client" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/client"

  # Required variable
  name = "client-name"
  key  = vault_identity_oidc_key.this.name

  # Optional variable, with default values
  redirect_uris = [
    "https://domain.tld/callback",
    "https://sub.domain.tld/callback",
  ]
  member_group_ids = [
    vault_identity_group.this.id,
  ]
  id_token_ttl     = 24 * 3600
  access_token_ttl = 24 * 3600
  client_type      = "confidential"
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
* [Outputs](#outputs)

### Requirements

* [opentofu](https://opentofu.org/docs/):
  `>= 1.8, < 2.0`
* [vault](https://search.opentofu.org/provider/hashicorp/vault/):
  `~>5.3`

### Resources

* [resource.vault_identity_oidc_assignment.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/identity_oidc_assignment)
  > Manage assignment name with a identity group
* [resource.vault_identity_oidc_client.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/identity_oidc_client)
  > Manage OIDC client

<!-- markdownlint-capture -->
### Inputs

<!-- markdownlint-disable -->
#### Required Inputs

* [name](#name)
* [key](#key)

##### `name`

String to set the name of the OIDC client.
<div style="display:inline-block;width:100%;">
<div style="float:left;border-color:#FFFFFF;width:75%;">
<details><summary>Type</summary>

```hcl
string
```

</details>
</div>
</div>

##### `key`

A configured named key, the key must already exist before tokens can be
issued.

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
* [redirect_uris](#redirect_uris)
* [id_token_ttl](#id_token_ttl)
* [access_token_ttl](#access_token_ttl)
* [client_type](#client_type)
* [member_group_ids](#member_group_ids)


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

##### `redirect_uris`

Set of string, optional, redirection URI values used by the client. One of
these values must exactly match the redirect_uri parameter value used in each
authentication request.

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

##### `id_token_ttl`

String, optional, the time-to-live for ID tokens obtained by the client. The
value should be less than the verification_ttl on the key.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  number
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  86400
  ```

  </div>
</details>

##### `access_token_ttl`

String, optional, the time-to-live for access tokens
  obtained by the client.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  number
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  86400
  ```

  </div>
</details>

##### `client_type`

String, optional, the client type based on its ability to maintain
confidentiality of credentials. The following client types are supported:
confidential, public. Defaults to confidential.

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
  confidential
  ```

  </div>
</details>

##### `member_group_ids`

A set of OpenBao group IDs assigned to this OIDC Identity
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

### Outputs

* `client_id`:
  String, the ID key of the client

</details>

<!-- END TF-DOCS -->
