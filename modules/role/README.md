# Deploy and Manage an OIDC Role

This module allow to deploy a single Role to be used when setting up OpenBao as
an OIDC Provider.

A Key must be previously deployed.

## 🚀 Usage

### Deploy a minimal role

```hcl
resource "vault_identity_oidc_key" "this" {
  name = "key-name"
}

module "oidc_role" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/role"

  # Required variable
  name = "role-name"
  key  = vault_identity_oidc_key.this.name
}
```

### Deploy a minimal Role in another namespace

You may want to deploy a role in another namespace the one set in the provider
configuration.

```hcl
local {
  namespace = "path"
}

resource "vault_identity_oidc_key" "this" {
  namespace = local.namespace

  name = "key-name"
}

module "oidc_role" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/role"
  namespace_path = local.namespace

  # Required variable
  name = "role-name"
  key  = vault_identity_oidc_key.this.name
}
```

### Deploy a role using all variables

```hcl
resource "vault_identity_oidc_key" "this" {
  name = "key-name"
}

module "oidc_role" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/role"

  # Required variable
  name = "role-name"
  key  = vault_identity_oidc_key.this.name

  # Optional variable, with default values
  template = jsonencode({
    groups = "{{identity.entity.groups.names}}"
    nbf    = "{{time.now}}"
  })
  ttl = 24 * 3600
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

* [resource.vault_identity_oidc_key_allowed_client_id.role](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/identity_oidc_key_allowed_client_id)
  > Manage attachment between an OIDC Key and an OIDC role
* [resource.vault_identity_oidc_role.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/identity_oidc_role)
  > Manage OIDC role

<!-- markdownlint-capture -->
### Inputs

<!-- markdownlint-disable -->
#### Required Inputs

* [name](#name)
* [key](#key)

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
* [template](#template)
* [ttl](#ttl)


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

##### `template`

The template string to use for generating tokens. This may be in string-ified
JSON or base64 format. See the documentation for the template format.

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
  {}
  ```

  </div>
</details>

##### `ttl`

TTL of the tokens generated against the role in number of seconds.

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
  86400
  ```

  </div>
</details>
<!-- markdownlint-restore -->

</details>

<!-- END TF-DOCS -->
