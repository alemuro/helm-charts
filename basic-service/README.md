# basic-service

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 1.0.0](https://img.shields.io/badge/AppVersion-1.0.0-informational?style=flat-square)

A Helm chart to deploy a basic Kubernetes service, replicating the terraform-kubernetes-expose-service-ingress module.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| args | list | `[]` |  |
| configMaps | object | `{}` |  |
| env | object | `{}` |  |
| extraPorts | list | `[]` |  |
| fullnameOverride | string | `""` |  |
| hostNetwork | bool | `false` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.pullSecrets | list | `[]` |  |
| image.repository | string | `"nginx"` |  |
| image.tag | string | `"latest"` |  |
| ingress.annotations | object | `{}` |  |
| ingress.cloudflare.hosts | list | `[]` |  |
| ingress.hosts | list | `[]` |  |
| ingress.http | bool | `false` |  |
| ingress.https | bool | `true` |  |
| nameOverride | string | `""` |  |
| networkPolicy.allow | list | `[]` |  |
| nodeSelector | object | `{}` |  |
| persistence.claims | list | `[]` |  |
| persistence.hostPaths | object | `{}` |  |
| podSecurityContext.supplementalGroups | list | `[]` |  |
| replicaCount | int | `1` |  |
| resources.limits | object | `{}` |  |
| resources.requests | object | `{}` |  |
| securityContext.capabilities.add | list | `[]` |  |
| securityContext.privileged | bool | `false` |  |
| service.annotations | object | `{}` |  |
| service.hostPort | string | `nil` |  |
| service.port | int | `80` |  |
| service.targetPort | string | `nil` |  |
| service.type | string | `"ClusterIP"` |  |

