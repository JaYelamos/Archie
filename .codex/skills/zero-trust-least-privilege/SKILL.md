---
name: zero-trust-least-privilege
description: >-
  Ejecutar reglas afirmativas de seguridad Zero Trust y Mínimo Privilegio (Least Privilege)
  al implementar o auditar identidades, permisos, secretos y cifrado con Terraform en Azure y AWS.
---

# Skill: Identidad Zero Trust y Mínimo Privilegio (Azure & AWS)

Esta Skill establece las **reglas afirmativas obligatorias** que se ejecutan durante el diseño, generación (`Terri`) y validación (`Cibie` / `Revie`) de identidades, control de acceso y protección criptográfica en código Terraform.

## Reglas Afirmativas de Ejecución Obligatoria

### 1. Identidades Nativas y Credenciales Efímeras
- **R-ZT-01**: Asignar a cada servicio de cómputo, contenedor o función serverless una identidad administrada dedicada: `aws_iam_role` (con IRSA, Pod Identity o Instance Profile) en AWS y `azurerm_user_assigned_identity` en Azure.
- **R-ZT-02**: Configurar la autenticación de pipelines CI/CD hacia AWS y Azure mediante federación **OpenID Connect (OIDC)** con tokens de corta duración (`aws_iam_openid_connect_provider` y `azurerm_federated_identity_credential`).
- **R-ZT-03**: Aislar una identidad distinta por cada microservicio, función o componente funcional para acotar el radio de alcance a su propio dominio operativo.

### 2. Políticas de Mínimo Privilegio (Least Privilege)
- **R-ZT-04**: Construir todas las políticas IAM en AWS usando el bloque de datos `data "aws_iam_policy_document"` enumerando explícitamente la lista exacta de verbos requeridos en `actions` y los ARNs específicos de destino en `resources`.
- **R-ZT-05**: Declarar en Azure asignaciones `azurerm_role_assignment` vinculadas al ámbito más específico posible (recurso individual o grupo de recursos dedicado) empleando roles granulares integrados como `Storage Blob Data Reader` o `Key Vault Secrets User`, o definiciones `azurerm_role_definition` a medida.
- **R-ZT-06**: Incorporar bloques `condition` de verificación contextual en las políticas de confianza y acceso exigiendo transporte cifrado (`aws:SecureTransport = "true"`), origen desde VPC/Endpoint conocido (`aws:SourceVpce`) o pertenencia organizativa verificada.

### 3. Gestión de Secretos y Cifrado de Datos
- **R-ZT-07**: Almacenar todas las contraseñas generadas, cadenas de conexión, claves API y certificados dentro de **AWS Secrets Manager** (`aws_secretsmanager_secret`) o **Azure Key Vault** (`azurerm_key_vault_secret`) con autorización basada en RBAC (`enable_rbac_authorization = true`).
- **R-ZT-08**: Habilitar el cifrado en reposo mediante claves administradas por el cliente (**CMK**) en **AWS KMS** (`enable_key_rotation = true`) y **Azure Key Vault Keys** con `purge_protection_enabled = true` y `soft_delete_retention_days` mínimo de 30 días.
- **R-ZT-09**: Marcar como `sensitive = true` todas las variables de entrada (`variable`) y valores de salida (`output`) de Terraform que transporten identificadores confidenciales, endpoints internos firmados o atributos sensibles.

## Procedimiento de Verificación al Implementar
1. Confirmar que cada recurso `aws_iam_policy` o `azurerm_role_assignment` apunta a recursos con ARNs o IDs concretos parametrizados.
2. Confirmar que todos los almacenes de datos (`S3`, `EBS`, `RDS`, `DynamoDB`, `Azure Storage`, `Azure SQL`, `Managed Disks`) declaran explícitamente su configuración de cifrado con KMS o Key Vault.
3. Registrar en la entrega la correspondencia entre cada componente y su identidad dedicada.
