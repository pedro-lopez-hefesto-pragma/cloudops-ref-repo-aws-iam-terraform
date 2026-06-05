# Changelog

Todos los cambios notables en este proyecto serán documentados en este archivo.

El formato está basado en [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
y este proyecto adhiere a [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.1] - 2026-06-04

### Añadido
- Soporte para múltiples políticas por rol (`policies` como lista) para evitar el límite de 6144 caracteres de AWS IAM Policy
- `locals.tf` con patrón flatten: genera una entrada por cada policy (`policy_flat` + `policy_map`)
- Fix en `sample/iam/data.tf`: `aws_caller_identity` ahora usa `provider = aws.alias01`

### Cambiado
- `main.tf`: recursos `aws_iam_policy` y `aws_iam_role_policy_attachment` iteran sobre `local.policy_map`
- Nomenclatura de policies incluye `policy_idx` para unicidad entre múltiples policies del mismo rol
- `terraform.tfvars.sample` actualizado con 3 ejemplos: una policy, múltiples policies, managed policies

### Nota
- Para múltiples policies, definir cada una como un objeto en la lista `policies`
- El campo `assume_role_actions` por defecto es `["sts:AssumeRole"]`; para EKS Auto Mode usar `["sts:AssumeRole", "sts:TagSession"]`

---

## [1.0.0] - 2023-09-20

### Añadido
- Versión inicial del módulo IAM
- Soporte para roles y políticas IAM con `iam_config` como `map(object())`
- Soporte para políticas administradas de AWS (`managed_policy_arns`)
- Campo `assume_role_actions` para personalizar acciones del assume role policy
- Campo `additional_tags` para tags específicos por rol
- Validaciones en `variables.tf` para campos obligatorios y tipos de principal
- Configuración de providers con alias (`aws.project`)
- Sample completo en `sample/iam/` con ejemplos funcionales
