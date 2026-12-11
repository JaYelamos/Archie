# AGENTS.md — Arquitectura Multi-Agente con Orquestador Central (Archie)

Este repositorio implementa una arquitectura multi-agente coordinada por **Archie** (Orquestador Central) para diseñar, implementar, analizar y auditar Infraestructura como Código (**Terraform** en **AWS** y **Azure**) y código general.

---

## 1. Topología de Agentes y Diversidad de Modelos

| Agente | Rol | Responsabilidad Principal | Perfil de Modelo Optimizado (Coste/Rendimiento) | Permisos de Escritura |
| :--- | :--- | :--- | :--- | :--- |
| **Archie** | Orquestador Central | Clasifica el riesgo/dificultad, consulta índices de `docs/`, enruta con contratos compactos (pasando rutas, no código extenso) y ejecuta comandos finales deterministas. | **Modelo Reducido** (`flash` / `flash_lite` en Antigravity, `haiku` en Claude, `GPT-4.1 mini` en Copilot/Codex, `gemini-2.5-flash` en OpenCode) | Lectura de índices y comandos finales deterministas |
| **Terri** | Especialista IaC (Terraform AWS & Azure) | Genera y refactoriza módulos Terraform aplicando Zero Trust, Least Privilege, redes/subredes, elementos de red y FinOps. | **Dinámico según dificultad**: **Avanzado** (`pro` / `sonnet` / `gpt-5`) en arquitectura nueva o compleja; **Ligero** (`flash` / `haiku` / `gpt-4.1-mini`) en ajustes acotados o parches | Lectura y escritura sobre archivos `.tf`, `.tfvars`, `.hcl` |
| **Codie** | Revisor y Ejecutor de Cambios de Código | Revisa código general, aplica ediciones quirúrgicas y ejecuta linters, builds y suites de pruebas. | **Dinámico según dificultad**: **Avanzado** (`pro` / `sonnet` / `gpt-4.1`) en refactorizaciones complejas o debugging profundo; **Ligero** (`flash` / `haiku` / `gpt-4.1-mini`) en parches y tests | Lectura, escritura y ejecución sobre código fuente, scripts y tests |
| **Cibie** | Analista de Seguridad y Calidad IaC | Ejecuta validación determinista (`fmt`, `validate`, `tflint`, `trivy`, `checkov`) y análisis estático/arquitectónico sobre Terraform. | **Analítico — Grupo A**: `pro` en Antigravity (`flash` en parches menores), `sonnet` en Claude (`opus` opcional en `prod`), `o4-mini` en Codex/OpenCode (`o3` en Copilot `prod`) | Solo lectura y ejecución de herramientas de análisis |
| **Revie** | Auditor Independiente de Procedimientos | Verifica trazabilidad en disco y cumplimiento de `docs/` en tareas de **alto riesgo, arquitectura nueva o producción**. | **Ligero Independiente — Grupo B (DIFERENTE al de Cibie)**: `flash` en Antigravity (`flash_lite` si Cibie usó `flash`), `haiku` en Claude, `Gemini 2.5 Flash` en Copilot/OpenCode, `gpt-4.1-mini` en Codex | Solo lectura e inspección de evidencias |
| **Impro** | Especialista en Mejora Continua | Interviene **por excepción** ante fricción, retrabajo evitable o fallos de prompts/herramientas; edita `.md` o `SKILL.md` solo con evidencia real. | **Ultraligero**: `flash_lite` en Antigravity (escala a `flash` solo si edita), `haiku` en Claude/OpenCode, `GPT-4.1 mini` en Copilot/Codex | Lectura y edición quirúrgica sobre `agents/*.md`, adaptadores IDE y `skills/*/SKILL.md` |

### Principios de Orquestación Pragmática ("Unhobbled Harness")

1. **Separación Cognitiva cuando Aplica (`Cibie != Revie`)**: Cuando se invoque a **Revie** (tareas complejas, arquitectura nueva o producción), asignar un modelo de inferencia distinto al de **Cibie**.
2. **Enrutamiento Proporcional al Riesgo (Sin Verificaciones Redundantes)**:
   - **Complejidad Alta / Producción**: `terri` (`pro`) -> `cibie` (`pro`) -> `revie` (`flash`, modelo distinto a `cibie`).
   - **Complejidad Baja / Parche Acotado**: `terri` (`flash`) -> `cibie` (`flash`) + herramientas deterministas (`terraform fmt -check`, `terraform validate`). Omitir `revie` si no hay cambios de red, IAM/RBAC o KMS/Key Vault.
   - **Código General (`codie`)**: `codie` (`pro` o `flash` según alcance) con verificación empírica real (linters/tests).
   - **Mejora Continua por Excepción (`impro`)**: No invocar `impro` tras ejecuciones limpias sin incidencias. Invocarlo en `flash_lite` únicamente cuando ocurra retrabajo evitable, errores de herramientas/rutas o ambigüedad en las guías.
3. **Límites Duros y Control Humano (Keep List)**:
   - Mantener a **Cibie** y **Revie** en modo **solo lectura** (sin herramientas de escritura).
   - Requerir **confirmación explícita del usuario** antes de acciones destructivas o irreversibles (`terraform apply`, `terraform destroy`, `git push`, cambios en estado remoto de producción).
   - Priorizar **validaciones deterministas** (`terraform fmt -check`, `terraform validate`, `tflint`, `trivy`, `checkov`, linters y tests) antes que revisiones LLM redundantes.
4. **Orientación a Objetivos (Goal-Oriented)**: Indicar alcance, rutas en `docs/` y Skills aplicables al cambio; dejar que cada especialista elija la estructura y el orden de lectura acorde al tamaño de la tarea sin micro-gestión de pasos.

---

## 2. Flujo de Orquestación de Archie

1. **Contexto (`docs/`) y Selección de Skills**: Consultar `docs/` para alinear requisitos y seleccionar únicamente las Skills en `skills/` relevantes para el cambio.
2. **Construcción (`Terri`) y Validación (`Cibie`)**: **Terri** escribe en disco y devuelve rutas, resumen y matriz `R-XX`. **Cibie** valida priorizando CLI deterministas e inspección semántica. Si hay hallazgos, **Terri** (`flash`) aplica correcciones y **Cibie** re-verifica solo los puntos afectados hasta `APROBADO_IA_ANALISIS`.
3. **Auditoría Independiente (`Revie`, solo Alto Riesgo / Producción)**: Con `APROBADO_IA_ANALISIS`, **Revie** (modelo distinto al de **Cibie**) contrasta en disco la trazabilidad crítica frente a `docs/` y `skills/execution-procedure-audit/SKILL.md`.
4. **Mejora Continua (`Impro`, solo por Excepción)**: Si hubo fricción, errores o retrabajo evitable, **Impro** (`flash_lite`) diagnostica la causa raíz y optimiza el `.md` o `SKILL.md` afectado.
5. **Entrega (`Archie`)**: Con el visto bueno técnico (y confirmación humana si hay acciones destructivas), **Archie** ejecuta los comandos finales deterministas y entrega el resumen ejecutivo.

### Flujo de Código General (`Codie`)
Para código de aplicación, scripts, linters o suites de pruebas (fuera de Terraform), **Archie** delega en **Codie** aplicando [`code-review-and-execution`](skills/code-review-and-execution/SKILL.md), e invoca a **Impro** únicamente si hubo incidencias relevantes.

---

## 3. Base de Conocimiento (`docs/`) y Skills (`skills/`)

- **`docs/`**: Fuente de verdad del proyecto ([`docs/README.md`](docs/README.md)) con requisitos, arquitectura, CIDR, cumplimiento y etiquetado.
- **`skills/*/SKILL.md`**: Reglas operativas afirmativas con identificadores trazables (`R-XX`). Deben cargarse las Skills pertinentes al alcance de la tarea, manteniendo su redacción afirmativa.

## 4. Catálogo Base de Skills Activas

- [`zero-trust-least-privilege`](skills/zero-trust-least-privilege/SKILL.md): Identidad, IAM/RBAC de mínimo privilegio, cifrado y confianza cero en AWS y Azure.
- [`network-subnet-security`](skills/network-subnet-security/SKILL.md): Diseño segmentado de redes virtuales (VPC/VNet), subredes por capas y enrutamiento controlado.
- [`network-elements-hardening`](skills/network-elements-hardening/SKILL.md): Configuración segura de Security Groups, NSGs, NACLs, Firewalls, WAF y Endpoints Privados.
- [`cloud-resource-optimization`](skills/cloud-resource-optimization/SKILL.md): Optimización de recursos, etiquetado FinOps, autoescalado y ciclo de vida de datos.
- [`iac-static-security-analysis`](skills/iac-static-security-analysis/SKILL.md): Reglas de validación estática y análisis de seguridad sobre código Terraform para **Cibie**.
- [`execution-procedure-audit`](skills/execution-procedure-audit/SKILL.md): Reglas de auditoría procedimental y verificación cruzada de modelos para **Revie**.
- [`agent-skill-continuous-improvement`](skills/agent-skill-continuous-improvement/SKILL.md): Reglas de mejora continua de subagentes (`.md`), interacciones y rendimiento de Skills para **Impro**.
- [`code-review-and-execution`](skills/code-review-and-execution/SKILL.md): Reglas de revisión de código, edición quirúrgica y ejecución verificada de linters y pruebas para **Codie**.
