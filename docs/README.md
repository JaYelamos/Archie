# Base de Conocimiento y Requisitos del Proyecto (`docs/`)

Este directorio centraliza los **documentos de contexto, arquitectura, estándares corporativos y requisitos funcionales/no funcionales** de cada proyecto donde operan **Archie** y sus subagentes (**Terri**, **Cibie**, **Revie** e **Impro**).

## Uso por parte de los Agentes

1. **Archie (Orquestador Central)**: Inspecciona `docs/` al inicio de cada solicitud para extraer el contexto del proyecto, restricciones de plataforma (AWS/Azure), direccionamiento de red, convenciones de nombres y requisitos antes de delegar tareas.
2. **Terri (Especialista Terraform)**: Consulta los requisitos, diagramas/especificaciones y estándares en `docs/` antes de diseñar y escribir los manifiestos `.tf`.
3. **Cibie (Analista IaC)**: Contrasta los recursos Terraform generados frente a las políticas, arquitectura objetivo y requisitos de seguridad documentados en `docs/`.
4. **Revie (Auditor Procedimental)**: Verifica que la entrega final cumple íntegramente los requisitos y acuerdos registrados en `docs/` además de las Skills afirmativas de `skills/`.
5. **Impro (Mejora Continua)**: Comprueba tras cada tarea que los subagentes hayan interpretado sin fricciones la base de conocimiento en `docs/` y optimiza sus `.md` o Skills si detecta omisiones.

## Estructura Recomendada en cada Proyecto

Puedes organizar libremente tus archivos Markdown, ADR o especificaciones dentro de `docs/`, por ejemplo:

- `docs/requirements.md` — Requisitos funcionales, SLA, RPO/RTO y alcance de la infraestructura.
- `docs/architecture.md` — Topología cloud (cuentas AWS / suscripciones Azure, regiones, bloques CIDR, conectividad híbrida).
- `docs/security-compliance.md` — Normativas aplicables, políticas IAM/RBAC corporativas, KMS/Key Vault y restricciones de red.
- `docs/naming-and-tags.md` — Convenciones de nomenclatura y valores obligatorios de etiquetado FinOps (`Project`, `CostCenter`, `Owner`).
- `docs/adr/` — Registros de decisiones de arquitectura (*Architecture Decision Records*).
