locals {
  doc_apps = {
    for app_key, app in var.container_apps : app_key => {
      key         = app_key
      name        = try(app.name, app_key)
      environment = var.systemenv
      cpu         = try(app.cpu, null)
      memory      = try(app.memory, null)

      hostnames = (
        try(app.ingress.hostname, null) == null
        ? []
        : can(tolist(app.ingress.hostname))
            ? [for h in tolist(app.ingress.hostname) : "https://${h}"]
            : ["https://${app.ingress.hostname}"]
        )

      ingress_target_port = try(app.ingress.target_port, null)

      env_vars = flatten([
        for secret_set_name, secret_set in try(app.secret_sets, {}) : [
          for secret_name, secret in try(secret_set.secrets, {}) : {
            secret_set   = secret_set_name
            secret_name  = secret_name
            env_var_name = try(secret.secret_envvar, null)
            secret_id    = try(secret.secret_id, null)
          }
        ]
      ])
    }
  }

  rendered_markdown = templatefile("${path.module}/templates/apps-wiki.md.tftpl", {
    systemenv = var.systemenv
    apps      = local.doc_apps
  })
}