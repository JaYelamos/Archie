---
name: cloud-resource-optimization
description: >-
  Ejecutar estas reglas afirmativas al dimensionar cómputo, almacenamiento,
  bases de datos, autoescalado y etiquetado FinOps en Terraform para optimizar
  costes y eficiencia en AWS y Azure.
---

# Skill: Optimización de Recursos y FinOps en Cloud (AWS & Azure)

Reglas afirmativas obligatorias para maximizar la eficiencia operativa, el control presupuestario y la sostenibilidad de los recursos desplegados con Terraform.

## Reglas Afirmativas de Ejecución

- **R-OPT-01 (Etiquetado Estándar FinOps y Gobernanza)**: Aplicar en todos los recursos etiquetables (y mediante `default_tags` en el provider `aws` junto con un mapa `local.common_tags` en `azurerm`) el conjunto mínimo de etiquetas: `Project`, `Environment`, `Owner`, `CostCenter`, `ManagedBy = "Terraform"` y `WorkloadTier`.
- **R-OPT-02 (Dimensionamiento Parametrizado por Entorno - Right-Sizing)**: Parametrizar tamaños de instancia, SKUs y capacidades mediante mapas tipados por entorno (`dev`, `staging`, `prod`) en `variables.tf`, seleccionando familias de última generación de alta relación rendimiento/coste (como arquitecturas Graviton `t4g`/`m7g`/`c7g` en AWS o series v5/v6 eficientes en Azure).
- **R-OPT-03 (Elasticidad y Autoescalado Dinámico)**: Configurar políticas de escalado automático (`aws_appautoscaling_policy` / `aws_autoscaling_group` o `azurerm_monitor_autoscale_setting`) con umbrales mínimos y máximos acotados para adaptar la capacidad a la demanda real.
- **R-OPT-04 (Gestión del Ciclo de Vida del Almacenamiento)**: Definir reglas automáticas de transición a capas frías/archivo y expiración controlada de objetos antiguos, versiones previas y cargas multiparte incompletas mediante `aws_s3_bucket_lifecycle_configuration` y `azurerm_storage_management_policy`.
- **R-OPT-05 (Retención Acotada de Logs y Backups)**: Establecer periodos explícitos de retención (`retention_in_days` en `aws_cloudwatch_log_group` y `azurerm_log_analytics_workspace`) alineados con los requisitos de cumplimiento del entorno para mantener un consumo predecible de almacenamiento de telemetría.
- **R-OPT-06 (Limpieza y Reutilización de Recursos de Red y Cómputo)**: Utilizar volúmenes de almacenamiento modernos y eficientes (`gp3` en AWS EBS, `StandardSSD_LRS` / `Premium_ZRS` según criticidad en Azure) y consolidar endpoints o gateways compartidos por zona para optimizar el coste fijo por hora.
- **R-OPT-07 (Alertas Presupuestarias Proactivas)**: Incluir o referenciar controles presupuestarios (`aws_budgets_budget` o `azurerm_consumption_budget_resource_group`) cuando se aprovisionen entornos completos o suscripciones/cuentas base.

## Verificación de Cumplimiento

1. Verificar la existencia de `local.common_tags` / `default_tags` con las seis claves obligatorias.
2. Comprobar que los SKUs de cómputo y base de datos provienen de variables validadas con valores ajustados al entorno.
3. Confirmar que cada bucket S3, Storage Account y grupo de logs posee política explícita de ciclo de vida o retención.
