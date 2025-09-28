# Deploy and Manage an OIDC Scope

This module allow to deploy a single Scope to be used when setting up OpenBao as
an OIDC Provider.

## 🚀 Usage

### Deploy a minimal Scope

```hcl
module "oidc_scope" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/scope"

  # Required variable
  name = "scope-name"
}
```

### Deploy a minimal Scope in another namespace

You may want to deploy a scope in another namespace the one set in the provider
configuration.

```hcl
local {
  namespace = "path"
}

module "oidc_scope" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/scope"
  namespace_path = "path"

  # Required variable
  name = "scope-name"
}
```

### Deploy a Scope using all variables

```hcl
module "oidc_scope" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/scope"

  # Required variable
  name = "scope-name"
  # Optional variable, with default values
  description = "This is a fake description for the scope"
  template = <<-EOM
  {
    "userinfo": {
      "username": {{identity.entity.name}},
      "groups": {{identity.entity.groups.names}}
    },
    "nbf": {{time.now}}
  }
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
* [Outputs](#outputs)

### Requirements

* [opentofu](https://opentofu.org/docs/):
  `>= 1.8, < 2.0`
* [vault](https://search.opentofu.org/provider/hashicorp/vault/):
  `~>5.3`

### Resources

* [resource.vault_identity_oidc_scope.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/identity_oidc_scope)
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
* [description](#description)
* [template](#template)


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

##### `description`

String, a description of the scope.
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
  ""
  ```

  </div>
</details>

##### `template`

String, optional, The template string for the scope. This may be provided as
escaped JSON or base64 encoded JSON.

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
<!-- markdownlint-restore -->

### Outputs

* `name`:
  The deployed scope name

</details>

<!-- END TF-DOCS -->
