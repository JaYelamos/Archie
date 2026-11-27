# AGENTS.md — Arquitectura Multi-Agente con Orquestador Central (Archie)

Este repositorio implementa una arquitectura multi-agente coordinada por **Archie** (Orquestador Central) para diseñar, implementar, analizar y auditar Infraestructura como Código (**Terraform** en **AWS** y **Azure**).

---

## 1. Topología de Agentes y Diversidad de Modelos

| Agente | Rol | Responsabilidad Principal | Perfil de Modelo Requerido | Permisos de Escritura |
| :--- | :--- | :--- | :--- | :--- |
| **Archie** | Orquestador Central | Recibe la petición del usuario, planifica las fases, delega en los subagentes especializados y ejecuta las acciones finales aprobadas. | **Modelo Medio / Equilibrado** (ej. Gemini Medium / Flash, Claude Sonnet, GPT-4.1) | Lectura, escritura controlada y ejecución de comandos aprobados |
| **Terri** | Especialista IaC (Terraform AWS & Azure) | Genera y refactoriza módulos y configuraciones de Terraform aplicando Zero Trust, Least Privilege, seguridad en redes/subredes, endurecimiento de elementos de red y optimización FinOps. | **Modelo de Ingeniería / Pro** (`pro` o `inherit`) | Lectura y escritura sobre archivos `.tf`, `.tfvars`, `.hcl` |
| **Cibie** | Analista de Seguridad y Calidad IaC | Ejecuta análisis estático, arquitectónico y de seguridad sobre el código Terraform generado para verificar su corrección técnica y postura defensiva. | **Modelo Analítico Profundo — Grupo A** (ej. `pro` en Antigravity, `opus` en Claude, `o3` en OpenAI) | Solo lectura y ejecución de herramientas de análisis (`validate`, `tflint`, `trivy`, `checkov`) |
| **Revie** | Revisor de Procedimientos y Auditoría | Audita que las tareas ejecutadas cumplan íntegramente los procedimientos, el flujo de trabajo y todas las Skills aplicables. | **Modelo Independiente — Grupo B (OBLIGATORIAMENTE DIFERENTE al de Cibie)** (ej. `flash` en Antigravity si Cibie usa `pro`; `sonnet` si Cibie usa `opus`) | Solo lectura e inspección de evidencias |
| **Impro** | Especialista en Mejora Continua de Agentes y Skills | Revisa tras cada tarea ejecutada por un subagente si es necesario optimizar el `.md` de ese agente o las `SKILL.md` usadas para prevenir errores, fluidificar interacciones y mejorar el rendimiento. | **Modelo Ágil / Analítico** (ej. `flash` o `pro` en Antigravity, `sonnet` en Claude, `GPT-4.1` en Copilot/Codex) | Lectura y edición controlada sobre `agents/*.md`, adaptadores IDE y `skills/*/SKILL.md` |

### Regla Estricta de Separación Cognitiva (`Cibie` vs `Revie`)

1. Invocar siempre a **Cibie** y a **Revie** asignándoles modelos de inferencia distintos entre sí.
2. En **Antigravity IDE**, cuando **Archie** opera sobre un modelo medio:
   - Invocar a `terri` mediante `invoke_subagent` con `Model: "pro"` (o `"inherit"`).
   - Invocar a `cibie` mediante `invoke_subagent` con `Model: "pro"`.
   - Invocar a `revie` mediante `invoke_subagent` con `Model: "flash"` (garantizando un modelo distinto al utilizado por `cibie`).
   - Invocar a `impro` mediante `invoke_subagent` con `Model: "flash"` (o `"pro"` si se requiere refactorización estructural) después de cada ejecución de `terri`, `cibie` y `revie`.
3. Registrar explícitamente en el acta de orquestación qué modelo ejecutó **Cibie**, qué modelo ejecutó **Revie** y los dictámenes post-tarea de **Impro**.

---

## 2. Flujo de Orquestación de Archie

Toda la documentación de contexto, arquitectura, estándares y **requisitos del proyecto** reside en la carpeta **`docs/`** (Base de Conocimiento del Proyecto). Ante cualquier solicitud de creación o modificación de infraestructura, **Archie** y sus subagentes leen primero la información relevante en `docs/` y ejecutan secuencialmente estas etapas (intercalando la revisión post-tarea de **Impro** tras cada subagente):

1. **Lectura de Base de Conocimiento (`docs/`) y Selección de Skills**: Consultar los documentos y requisitos del proyecto en `docs/`, identificar la plataforma destino (**AWS**, **Azure** o híbrida) y seleccionar las **Skills afirmativas** aplicables ubicadas en `skills/`.
2. **Generación IaC (`Terri`) + Revisión Post-Tarea (`Impro`)**: Delegar en **Terri** la redacción de los manifiestos Terraform indicando los documentos de `docs/` y la lista explícita de Skills de `skills/` que debe leer y aplicar. Al finalizar **Terri**, invocar a **Impro** para evaluar la interacción y optimizar `terri.md` o las Skills aplicadas si hubo errores o margen de rendimiento.
3. **Análisis Técnico IaC (`Cibie`) + Revisión Post-Tarea (`Impro`)**: Delegar en **Cibie** la inspección de seguridad, redes, permisos IAM/RBAC, optimización, validación sintáctica y alineación con los requisitos de `docs/` sobre los archivos generados por **Terri**, e invocar acto seguido a **Impro** para revisar el desempeño de `cibie.md` y sus Skills. Si **Cibie** detecta hallazgos pendientes, **Archie** solicita a **Terri** aplicar las mejoras y repite la validación (con sus respectivas revisiones de **Impro**).
4. **Auditoría de Procedimientos (`Revie` con modelo distinto) + Revisión Post-Tarea (`Impro`)**: Una vez validado el código por **Cibie**, delegar en **Revie** (usando un modelo diferente al de **Cibie**) la verificación procedimental de extremo a extremo contrastando tanto `skills/` como los requisitos en `docs/`, e invocar a **Impro** al término de **Revie** para evaluar `revie.md` y `execution-procedure-audit`.
5. **Ejecución y Entrega (`Archie`)**: Con el dictamen favorable de **Cibie** y **Revie** y las optimizaciones continuas consolidadas por **Impro**, **Archie** ejecuta las acciones finales acordadas (formateo final, consolidación de artefactos o plan de despliegue) y presenta el resumen ejecutivo al usuario.

---

## 3. Base de Conocimiento del Proyecto (`docs/`) y Política de Skills (`skills/`)

### Base de Conocimiento y Requisitos (`docs/`)
Cada proyecto mantiene en la carpeta [`docs/`](docs/README.md) sus requisitos funcionales y no funcionales, decisiones de arquitectura, direccionamiento de red, políticas de cumplimiento y convenciones de etiquetado. **Todos los agentes (`Archie`, `Terri`, `Cibie`, `Revie` e `Impro`) consultan `docs/` como fuente de verdad contextual del proyecto** antes de diseñar, validar o auditar infraestructura.

### Reglas Afirmativas de Ejecución (`skills/`)
Todas las Skills del proyecto residen en `skills/<nombre-skill>/SKILL.md` y constituyen **reglas operativas obligatorias** durante la implementación de soluciones:

1. **Activación en Tiempo de Implementación**: Cargar y aplicar las Skills correspondientes antes de escribir o revisar cualquier bloque de código Terraform.
2. **Redacción Exclusivamente Afirmativa**: Formular cada regla en las Skills en modo afirmativo e imperativo positivo, describiendo con exactitud la configuración requerida, el estado objetivo y la acción verificable que debe ejecutarse.
3. **Trazabilidad**: Cada entrega de **Terri**, análisis de **Cibie**, auditoría de **Revie** y revisión continua de **Impro** incluye la referencia explícita a los identificadores de regla (`R-XX`) ejecutados y verificados.

---

## 4. Catálogo Base de Skills Activas

- [`zero-trust-least-privilege`](skills/zero-trust-least-privilege/SKILL.md): Identidad, IAM/RBAC de mínimo privilegio, cifrado y confianza cero en AWS y Azure.
- [`network-subnet-security`](skills/network-subnet-security/SKILL.md): Diseño segmentado de redes virtuales (VPC/VNet), subredes por capas y enrutamiento controlado.
- [`network-elements-hardening`](skills/network-elements-hardening/SKILL.md): Configuración segura de Security Groups, NSGs, NACLs, Firewalls, WAF y Endpoints Privados.
- [`cloud-resource-optimization`](skills/cloud-resource-optimization/SKILL.md): Optimización de recursos, etiquetado FinOps, autoescalado y ciclo de vida de datos.
- [`iac-static-security-analysis`](skills/iac-static-security-analysis/SKILL.md): Reglas de validación estática y análisis de seguridad sobre código Terraform para **Cibie**.
- [`execution-procedure-audit`](skills/execution-procedure-audit/SKILL.md): Reglas de auditoría procedimental y verificación cruzada de modelos para **Revie**.
- [`agent-skill-continuous-improvement`](skills/agent-skill-continuous-improvement/SKILL.md): Reglas de mejora continua post-tarea de subagentes (`.md`), interacciones y rendimiento de Skills para **Impro**.
