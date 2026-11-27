---
name: iac-static-security-analysis
description: >-
  Ejecutar estas reglas afirmativas de análisis estático, calidad HCL y
  revisión de seguridad sobre módulos Terraform cuando el subagente Cibie
  inspecciona la infraestructura generada.
---

# Skill: Análisis Estático y de Seguridad sobre IaC (Cibie)

Reglas afirmativas que ejecuta **Cibie** al analizar configuraciones Terraform de **AWS** y **Azure**.

## Reglas Afirmativas de Ejecución

- **R-ANA-01 (Verificación de Versiones y Estado Seguro)**: Confirmar que `versions.tf` declara `required_version` de Terraform, fija versiones semánticas en todos los `required_providers` y estructura un backend remoto con cifrado de estado y bloqueo de concurrencia.
- **R-ANA-02 (Validación Sintáctica y Formato Canónico)**: Ejecutar `terraform fmt -check -recursive` y `terraform validate` (cuando el binario esté disponible en el entorno) o validar estructuralmente cada bloque HCL asegurando referencias válidas entre recursos, variables, `locals` y `outputs`.
- **R-ANA-03 (Inspección de Seguridad con Escáneres IaC y Reglas Cloud)**: Ejecutar escáneres estáticos disponibles (`tflint`, `trivy config`, `checkov`) y contrastar exhaustivamente cada atributo de seguridad frente a las Skills `zero-trust-least-privilege`, `network-subnet-security` y `network-elements-hardening`.
- **R-ANA-04 (Evaluación de Eficiencia y Etiquetado)**: Revisar cada recurso aprovisionado frente a la Skill `cloud-resource-optimization` confirmando cobertura del 100% en etiquetas FinOps, políticas de retención/ciclo de vida y SKUs parametrizados.
- **R-ANA-05 (Clasificación Accionable de Hallazgos)**: Documentar cada oportunidad de mejora indicando severidad (`CRITICA`, `ALTA`, `MEDIA`, `MEJORA`), ruta exacta del archivo, número de línea, identificador de regla afirmativa aplicable y fragmento HCL exacto propuesto para alcanzar el estado seguro.
- **R-ANA-06 (Registro Explícito del Modelo Analítico)**: Consignar en la cabecera del informe el identificador exacto del modelo con el que se ejecutó **Cibie**, permitiendo a **Archie** y **Revie** certificar la separación de modelos en la fase posterior.

## Salida Esperada

Informe estructurado con dictamen `APROBADO_IA_ANALISIS` (cuando se cumplen todas las reglas críticas y altas) o `REQUIERE_AJUSTES_TERRI` junto con el plan exacto de remediación.
