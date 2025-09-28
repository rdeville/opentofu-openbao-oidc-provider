# Deploy and Manage an OIDC Key

This module allow to deploy a single Key to be used when setting up OpenBao as
an OIDC Provider.

## 🚀 Usage

### Deploy a minimal key

```hcl
module "oidc_key" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/key"

  # Required variable
  name = "key-name"
}
```

### Deploy a minimal key in another namespace

You may want to deploy a key in another namespace the one set in the provider
configuration.

```hcl
module "oidc_key" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/key"
  namespace_path = "path"

  # Required variable
  name = "key-name"
}
```

### Deploy a key using all variables

```hcl
module "oidc_key" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git//modules/key"

  # Required variable
  name = "key-name"

  # Optional variable, with default values
  algorithm        = "RS256"
  rotation_period  = 24 * 3600
  verification_ttl = 24 * 3600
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

* [resource.vault_identity_oidc_key.this](https://registry.terraform.io/providers/hashicorp/vault/latest/docs/resources/identity_oidc_key)
  > Manage OIDC key

<!-- markdownlint-capture -->
### Inputs

<!-- markdownlint-disable -->
#### Required Inputs

* [name](#name)

##### `name`

String, the name of the OIDC key.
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
* [algorithm](#algorithm)
* [rotation_period](#rotation_period)
* [verification_ttl](#verification_ttl)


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

##### `algorithm`

String, optional, signing algorithm to use. Signing algorithm to use. Allowed
values are: RS256 (default), RS384, RS512, ES256, ES384, ES512, EdDSA.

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
  RS256
  ```

  </div>
</details>

##### `rotation_period`

Number, optional, how often to generate a new signing key in number of seconds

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

##### `verification_ttl`

Number, optional, controls how long the public portion of a signing key will
be available for verification after being rotated in seconds.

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
<!-- markdownlint-restore -->

### Outputs

* `name`:
  String, the OIDC key
* `id`:
  String, the OIDC key

</details>

<!-- END TF-DOCS -->
