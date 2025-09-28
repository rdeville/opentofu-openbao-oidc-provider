<!-- BEGIN DOTGIT-SYNC BLOCK MANAGED -->
<!-- markdownlint-disable -->

# 👋 Welcome to OpenBao OIDC Provider

<center>

> ⚠️ IMPORTANT !
>
> Main repo is on [framagit.org](https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider).
>
> On other online git platforms, they are just mirror of the main repo.
>
> Any issues, pull/merge requests, etc., might not be considered on those other
> platforms.

</center>

---

<center>

[![Licenses: (MIT OR BEERWARE)][license_badge]][license_url]
[![Changelog][changelog_badge]][changelog_badge_url]
[![Build][build_badge]][build_badge_url]
[![Release][release_badge]][release_badge_url]

</center>

[build_badge]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/badges/main/pipeline.svg
[build_badge_url]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/-/commits/main
[release_badge]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/-/badges/release.svg
[release_badge_url]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/-/releases/
[license_badge]: https://img.shields.io/badge/Licenses-MIT%20OR%20BEERWARE-blue
[license_url]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/blob/main/LICENSE
[changelog_badge]: https://img.shields.io/badge/Changelog-Python%20Semantic%20Release-yellow
[changelog_badge_url]: https://github.com/python-semantic-release/python-semantic-release

Deployment and management to setup OpenBao as an OIDC Provider.

**This module do not deploy authentication using external oidc provider !**

---

<!-- BEGIN DOTGIT-SYNC BLOCK EXCLUDED CUSTOM_README -->

## 🚀 Usage

### ⚠️ Prerequisite

To deploy resources, the identity defined in the provider configuration must
have enough permission.

The policies can be attached individually or to the groups to which below the
identity.

See [OpenBao Documentation - Policy](https://openbao.org/docs/concepts/policies/)
for more information.

### Deploy in another namespaces

If the resources need to be deployed in another namespace than the one defined
with the provider configuration, you can use variable `namespace_path`.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  namespace_path = "namespace-name"
}
```

### OIDC Keys

#### Deploy keys

Since keys is the first resources needed for an OIDC provider to sign ID tokens,
you can create specific key for an OIDC provider.

If no keys are created, default key will be used.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  keys = {
    # Deployed key name will be prefixed by the provider name
    key-name = {}
  }
}
```

#### Using all optional keys configurations.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  keys = {
    # Deployed key name will be prefixed by the provider name
    key-name = {
      # Default values
      algorithm = "RS256"
      rotation_period = 24 * 3600
      verification_ttl = 24 * 3600
    }
  }
}
```

### OIDC Roles

#### Deploy Roles

In below example, no key is explicitly configured. Nevertheless, if no key is
explicitly defined but referenced in role, the key associated with the role will
automatically be created with module key using default values.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  roles = {
    # Deployed role name will be prefixed by the provider name
    role-name = {
      key = "key-name" # Key will automatically be created
    }
  }
}
```

#### Deploy Roles using all variables

In below example, no key is explicitly configured. Nevertheless, if no key is
explicitly defined but referenced in role, the key associated with the role will
automatically be created with module key using default values.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  roles = {
    # Deployed role name will be prefixed by the provider name
    role-name = {
      key = "key-name" # Key will automatically be created
      template = jsonencode({
        groups = "{{identity.entity.groups.names}}"
        nbf    = "{{time.now}}"
      })
      ttl = 24 * 3600
    }
  }
}
```

#### Deploy Roles and Keys using all variables

```hcl
local {
  # Ease usage of the key name for resources
  key = "key-name"
}

module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  keys = {
    # Deployed key name will be prefixed by the provider name
    "${local.key}" = {
      # Default values
      algorithm        = "RS256"
      rotation_period  = 24 * 3600
      verification_ttl = 24 * 3600
    }
  }
  roles = {
    # Deployed role name will be prefixed by the provider name
    role-name = {
      key = local.key # Will use the key declared above
      template = jsonencode({
        groups = "{{identity.entity.groups.names}}"
        nbf    = "{{time.now}}"
      })
      ttl = 24 * 3600
    }
  }
}
```

### OIDC Clients

#### Deploy Clients

In below example, no key is explicitly configured. Nevertheless, if no key is
explicitly defined but referenced in client, the key associated with the client will
automatically be created with module key using default values.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  clients = {
    # Deployed client name will be prefixed by the provider name
    client-name = {
      key = "key-name" # Key will automatically be created
    }
  }
}
```

#### Deploy Clients using all variables

In below example, no key is explicitly configured. Nevertheless, if no key is
explicitly defined but referenced in client, the key associated with the client will
automatically be created with module key using default values.

```hcl
resource "vault_identity_group" "this" {
  name = "group-name"
}

module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  clients = {
    # Deployed client name will be prefixed by the provider name
    client-name = {
      key = "key-name" # Key will automatically be created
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
  }
}
```

#### Deploy Clients and Keys using all variables

```hcl
local {
  # Ease usage of the key name for resources
  key = "key-name"
}

resource "vault_identity_group" "this" {
  name = "group-name"
}

module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  keys = {
    # Deployed key name will be prefixed by the provider name
    "${local.key}" = {
      # Default values
      algorithm        = "RS256"
      rotation_period  = 24 * 3600
      verification_ttl = 24 * 3600
    }
  }
  clients = {
    # Deployed client name will be prefixed by the provider name
    client-name = {
      key = local.key # Will use the key declared above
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
  }
}
```

### OIDC Scopes

#### Deploy minimal scopes

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  scopes = {
    # Deployed scope name will be prefixed by the provider name
    scope-name = {
      description = "This is the description for the scope"
    }
  }
}
```

#### Deploy Scopes using all variables

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  scopes = {
    # Deployed scope name will be prefixed by the provider name
    scope-name = {
      description = "This is the description for the scope"
      template    = <<-EOM
      {
        "userinfo": {
          "username": {{identity.entity.name}},
          "groups": {{identity.entity.groups.names}}
        },
        "nbf": {{time.now}}
      }
      EOM
    }
  }
}
```

### OIDC Provider

#### Deploy minimal provider

⚠️ Below example is quiet useless as wit will deploy a provider without any
keys, nor client or scope attached to it.

```hcl
module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"
}
```

#### Deploy provider using all minimal resources

⚠️ Below example is quiet useless as wit will deploy a provider with key, client
and scope, but clients and scopes have no ID Tokens data configuration.

```hcl
local {
  key = "key-name"
}

module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  keys = {
    # Deployed key name will be prefixed by the provider name
    "${key-name}" = {}
  }
   # Optional variables
  roles = {
    # Deployed role name will be prefixed by the provider name
    role-name = {
      key = local.key
    }
  }
  clients = {
    # Deployed client name will be prefixed by the provider name
    client-name = {
      key = local.key # Key will automatically be created
    }
  }
  scopes = {
    # Deployed scope name will be prefixed by the provider name
    scope-name = {
      description = "This is the description for the scope"
    }
  }
}
```

#### Full deploy provider using all resources

```hcl
local {
  key = "key-name"
}

 resource "vault_identity_group" "this" {
  name = "group-name"
}

module "oidc_provider" {
  source = "git::https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider.git"

  # Required variable
  name = "my-provider"

  # Optional variables
  keys = {
    # Deployed key name will be prefixed by the provider name
    "${key-name}" = {
      algorithm        = "RS256"
      rotation_period  = 24 * 3600
      verification_ttl = 24 * 3600
    }
  }
   # Optional variables
  roles = {
    # Deployed role name will be prefixed by the provider name
    role-name = {
      key = local.key
      template = jsonencode({
        groups = "{{identity.entity.groups.names}}"
        nbf    = "{{time.now}}"
      })
      ttl = 24 * 3600
    }
  }
  clients = {
    # Deployed client name will be prefixed by the provider name
    client-name = {
      key = local.key # Will use the key declared above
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
  }
  scopes = {
    # Deployed scope name will be prefixed by the provider name
    scope-name = {
      description = "This is the description for the scope"
      template    = <<-EOM
      {
        "userinfo": {
          "username": {{identity.entity.name}},
          "groups": {{identity.entity.groups.names}}
        },
        "nbf": {{time.now}}
      }
      EOM
    }
  }
}
```

<!-- BEGIN TF-DOCS -->
## ⚙️ Module Content

<details><summary>Click to reveal</summary>

### Table of Content

* [Requirements](#requirements)
* [Modules](#modules)
* [Inputs](#inputs)
  * [Required Inputs](#required-inputs)
  * [Optional Inputs](#optional-inputs)

### Requirements

* [opentofu](https://opentofu.org/docs/):
  `>= 1.8, < 2.0`
* [vault](https://search.opentofu.org/provider//):
  `~>5.3`

### Modules

* [oidc_keys](./modules/key)
  > Module to deploy OIDC keys
* [oidc_roles](./modules/role)
  > Module to deploy OIDC Roles
* [oidc_clients](./modules/client)
  > Module do deploy OIDC Clients
* [oidc_scopes](./modules/scope)
  > Module to deploy OIDC Scopes
* [oidc_provider](./modules/provider)
  > Module that setup a single OIDC provider from previously deployed resources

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
* [keys](#keys)
* [roles](#roles)
* [clients](#clients)
* [scopes](#scopes)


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

##### `keys`

Map of object to creates an Identity OIDC Named Key for OpenBao Identity
secrets engine which is used by a role to sign identity tokens and assign
client to use created keys. The name of the keys will be prefixed with the
provider name.
Object support following attributes:
* `algorithm`: String, optional, signing algorithm to use. Signing algorithm
  to use. Allowed values are: RS256 (default), RS384, RS512, ES256, ES384,
  ES512, EdDSA.
* `rotation_period`: Number, optional, how often to generate a new signing key
  in number of seconds
* `verification_ttl`: Number, optional, controls how long the public portion
  of a signing key will be available for verification after being rotated in
  seconds.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  map(object({
    algorithm        = optional(string, "RS256")
    rotation_period  = optional(number, 24 * 3600)
    verification_ttl = optional(number, 24 * 3600)
  }))
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  {}
  ```

  </div>
</details>

##### `roles`

Map of Object to creates an Identity OIDC Role for OpenBao Identity secrets
engine to issue identity tokens. The name of the roles will be prefixed by the
provider name.
Object support following attributes:
* `key`: A configured named key, the key must already exist before tokens can
  be issued.
* `template`: string, optional, the template string to use for generating
  tokens. This may be in string-ified JSON or base64 format.
  See the [documentation](https://openbao.org/docs/secrets/identity/) for the
template format.
* `ttl`: Number, optional, TTL of the tokens generated against the role in
  number of seconds.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  map(object({
    key      = string
    template = optional(string, null)
    ttl      = optional(number, 24 * 3600)
  }))
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  {}
  ```

  </div>
</details>

##### `clients`

Map of object to manages OIDC Clients in a OpenBao server. The key is the name
of the client, prefixed with the OIDC provider name.
Object support following attributes:
* `redirect_uris`: Set of string, optional, redirection URI values used by the
  client. One of these values must exactly match the redirect_uri parameter
  value used in each authentication request.
* `id_token_ttl`: String, optional, the time-to-live for ID tokens obtained by
  the client. The value should be less than the verification_ttl on the key.
* `access_token_ttl`: String, optional, the time-to-live for access tokens
  obtained by the client.
* `client_type`: String, optional, the client type based on its ability to
  maintain confidentiality of credentials. The following client types are
  supported: confidential, public. Defaults to confidential.
* `allowed_group_ids`: A set of OpenBao group IDs assigned to this OIDC
  Identity

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  map(object({
    redirect_uris    = optional(set(string), [])
    id_token_ttl     = optional(number, 3600)
    access_token_ttl = optional(number, 2 * 3600)
    client_type      = optional(string, "confidential")
    member_group_ids = optional(set(string), [])
    key              = string
  }))
  ```

  </div>
  <div style="width:34%;float:right;">
  <p style="border-bottom: 1px solid #333333;">Default</p>

  ```hcl
  {}
  ```

  </div>
</details>

##### `scopes`

Map of object to manages OIDC Scopes in a OpenBao server. The key is the name
of the scope to assign to the scope. The name of the scopes will be prefixed
with the OIDC provider name.
Object support following attributes:
* `description`: String, a description of the scope.
* `template`: String, optional, The template string for the scope. This may be
  provided as escaped JSON or base64 encoded JSON.

<details style="width: 100%;display: inline-block">
  <summary>Type & Default</summary>
  <div style="height: 1em"></div>
  <div style="width:64%; float:left;">
  <p style="border-bottom: 1px solid #333333;">Type</p>

  ```hcl
  map(object({
    description = string
    template    = optional(string, "{}")
  }))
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

</details>

<!-- END TF-DOCS -->
<!-- END DOTGIT-SYNC BLOCK EXCLUDED CUSTOM_README -->

## 🤝 Contributing

Contributions, issues and feature requests are welcome!

Feel free to check [issues page][issues_pages].

You can also take a look at the [CONTRIBUTING.md][contributing].

[issues_pages]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/-/issues
[contributing]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/blob/main/CONTRIBUTING.md

## 👤 Maintainers

- 📧 [**Romain Deville** \<code@romaindeville.fr\>](mailto:code@romaindeville.fr)
  - Website: [https://romaindeville.fr](https://romaindeville.fr)
  - Github: [@rdeville](https://github.com/rdeville)
  - Gitlab: [@r.deville](https://gitlab.com/r.deville)
  - Framagit: [@rdeville](https://framagit.org/rdeville)

## 📝 License

Copyright © 2025

- [Romain Deville \<code@romaindeville.fr\>](code@romaindeville.fr)

This project is under following licenses (**OR**) :

- [MIT][main_license]
- [BEERWARE][beerware_license]

[main_license]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/blob/main/LICENSE
[beerware_license]: https://framagit.org/rdeville-public/opentofu/openbao-oidc-provider/blob/main/LICENSE.BEERWARE

<!-- END DOTGIT-SYNC BLOCK MANAGED -->
