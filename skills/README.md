# Catálogo de Skills (Reglas Afirmativas de Ejecución)

Cada subdirectorio dentro de `skills/` constituye una unidad modular de **reglas ejecutables obligatorias** que los agentes (**Archie**, **Terri**, **Cibie**, **Revie** e **Impro**) aplican al implementar, auditar y optimizar soluciones de infraestructura.

## Principio de Diseño: Reglas 100% Afirmativas

Todas las reglas de este catálogo expresan **en modo afirmativo e imperativo positivo** qué configuración, recurso, atributo o verificación implementa la solución:

| Enfoque Afirmativo | Efecto en Implementación y Auditoría |
| :--- | :--- |
| *"Definir cada regla de filtrado especificando protocolo exacto, puerto mínimo indispensable y orígenes acotados a Security Groups o bloques CIDR privados conocidos."* | Determina con precisión el bloque HCL esperado en Terraform. |
| *"Almacenar todas las credenciales y certificados dentro de AWS Secrets Manager o Azure Key Vault con autorización RBAC."* | Especifica el recurso exacto que **Terri** genera y **Cibie** verifica. |
| *"Construir políticas IAM enumerando explícitamente la lista exacta de verbos en `actions` y los ARNs específicos en `resources`."* | Asegura trazabilidad directa en la auditoría de **Revie**. |

## Catálogo Base de Skills Activas

1. [`zero-trust-least-privilege`](./zero-trust-least-privilege/SKILL.md): Identidades administradas dedicadas, federación OIDC, políticas IAM/RBAC de mínimo privilegio, gestión de secretos y cifrado KMS/Key Vault (`R-ZT-01` a `R-ZT-09`).
2. [`network-subnet-security`](./network-subnet-security/SKILL.md): Segmentación multicapa VPC/VNet (perimetral, aplicación y datos), alta disponibilidad Multi-AZ, tablas de rutas dedicadas, validación CIDR y DNS privado (`R-NET-01` a `R-NET-06`).
3. [`network-elements-hardening`](./network-elements-hardening/SKILL.md): Endurecimiento de Security Groups, NSGs, NACLs, Private Endpoints / VPC Endpoints, WAF, Firewalls centrales y Flow Logs (`R-ELM-01` a `R-ELM-07`).
4. [`cloud-resource-optimization`](./cloud-resource-optimization/SKILL.md): Etiquetado FinOps transversal, dimensionamiento eficiente (Graviton/ARM y series modernas Azure), autoescalado, ciclo de vida de almacenamiento y presupuestos (`R-OPT-01` a `R-OPT-07`).
5. [`iac-static-security-analysis`](./iac-static-security-analysis/SKILL.md): Fijación de versiones, estado remoto cifrado, `terraform fmt/validate`, escaneo de seguridad estático y registro del modelo analítico para **Cibie** (`R-ANA-01` a `R-ANA-06`).
6. [`execution-procedure-audit`](./execution-procedure-audit/SKILL.md): Certificación de independencia de modelos (`Revie != Cibie`), verificación en disco del cierre de hallazgos y autorización ejecutiva hacia **Archie** (`R-AUD-01` a `R-AUD-06`).
7. [`agent-skill-continuous-improvement`](./agent-skill-continuous-improvement/SKILL.md): Diagnóstico post-tarea de interacciones entre subagentes, prevención de errores y optimización de rendimiento en archivos `.md` de agentes y `SKILL.md` para **Impro** (`R-IMP-01` a `R-IMP-06`).
8. [`code-review-and-execution`](./code-review-and-execution/SKILL.md): Revisión de cambios de código, edición quirúrgica y ejecución verificada de linters, builds y pruebas para **Codie** (`R-COD-01` a `R-COD-06`).

## Cómo Crear Nuevas Skills

1. Duplicar la plantilla [`_template`](./_template/SKILL.md) en `skills/<nombre-skill>/SKILL.md`.
2. Asignar el mismo identificador en minúsculas con guiones al campo `name` del bloque YAML inicial y describir en `description` cuándo se ejecuta.
3. Redactar cada regla comenzando con un verbo en infinitivo afirmativo (`Configurar`, `Habilitar`, `Asignar`, `Cifrar`, `Declarar`, `Asociar`) y asignarle un código (`R-XXX-01`).
4. **Antigravity IDE** carga automáticamente las nuevas carpetas de `skills/` mediante `.agents/skills.json` (excluyendo `_template`). Para sincronizarlas con `.claude/skills` o `.codex/skills`, ejecutar `.\scripts\export-ide.ps1 -Ide all`.
