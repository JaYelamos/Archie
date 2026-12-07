# AGENTS.md — Arquitectura Multi-Agente con Orquestador Central (Archie)

Este repositorio implementa una arquitectura multi-agente coordinada por **Archie** (Orquestador Central) para diseñar, implementar, analizar y auditar Infraestructura como Código (**Terraform** en **AWS** y **Azure**).

---

## 1. Topología de Agentes y Diversidad de Modelos

| Agente | Rol | Responsabilidad Principal | Perfil de Modelo Optimizado (Coste/Rendimiento) | Permisos de Escritura |
| :--- | :--- | :--- | :--- | :--- |
| **Archie** | Orquestador Central | Clasifica la dificultad, lee índices de `docs/`, enruta a subagentes con contratos de retorno compacto (sin código extenso en su contexto) y ejecuta comandos finales deterministas. | **Modelo Reducido Estricto** (`flash` / `flash_lite` en Antigravity, `haiku` en Claude, `GPT-4.1 mini` en Copilot/Codex, `gemini-2.5-flash` en OpenCode) | Lectura de índices y comandos finales deterministas |
| **Terri** | Especialista IaC (Terraform AWS & Azure) | Genera y refactoriza módulos Terraform aplicando Zero Trust, Least Privilege, redes/subredes, elementos de red y FinOps. | **Dinámico según dificultad**: **Avanzado** (`pro` / `sonnet` / `gpt-5`) en arquitecturas nuevas o complejas; **Ligero** (`flash` / `haiku` / `gpt-4.1-mini`) en ajustes menores o parches ya detallados por Cibie | Lectura y escritura sobre archivos `.tf`, `.tfvars`, `.hcl` |
| **Codie** | Revisor y Ejecutor de Cambios de Código | Revisa cambios de código general, aplica ediciones o refactorizaciones seguras y ejecuta linters, builds y suites de pruebas. | **Dinámico según dificultad**: **Avanzado** (`pro` / `sonnet` / `gpt-4.1`) en refactorizaciones complejas o debugging profundo; **Ligero** (`flash` / `haiku` / `gpt-4.1-mini`) en revisiones puntuales, parches o ejecución de tests | Lectura, escritura y ejecución sobre código fuente, scripts y tests |
| **Cibie** | Analista de Seguridad y Calidad IaC | Ejecuta análisis estático, arquitectónico y de seguridad sobre el código Terraform generado. | **Analítico — Grupo A**: `pro` en Antigravity (`flash` solo en re-chequeos triviales), `sonnet` en Claude (`opus` opcional en `prod`), `o4-mini` en Codex/OpenCode (`o3` en Copilot `prod`) | Solo lectura y ejecución de herramientas de análisis (`validate`, `tflint`, `trivy`, `checkov`) |
| **Revie** | Revisor de Procedimientos y Auditoría | Verifica el checklist procedimental, evidencias `R-XX` en líneas exactas y cumplimiento de `docs/`. | **Ligero Independiente — Grupo B (OBLIGATORIAMENTE DIFERENTE al de Cibie)**: `flash` en Antigravity (`flash_lite` si Cibie usó `flash`), `haiku` en Claude, `Gemini 2.5 Flash` en Copilot/OpenCode, `gpt-4.1-mini` en Codex | Solo lectura e inspección de evidencias |
| **Impro** | Especialista en Mejora Continua de Agentes y Skills | Triaje rápido post-tarea para detectar errores o fricciones; edita `.md` o `SKILL.md` solo cuando hay mejora real. | **Ultraligero**: `flash_lite` en Antigravity (escala a `flash` solo si requiere editar), `haiku` en Claude/OpenCode, `GPT-4.1 mini` en Copilot/Codex | Lectura y edición quirúrgica sobre `agents/*.md`, adaptadores IDE y `skills/*/SKILL.md` |

### Reglas de Separación Cognitiva (`Cibie != Revie`) y Optimización de Costes FinOps IA

1. **Separación Cognitiva Estricta**: Invocar siempre a **Cibie** y a **Revie** asignándoles modelos de inferencia distintos entre sí.
2. **Enrutamiento Dinámico por Dificultad (Antigravity IDE)**:
   - **Tareas Complejas** (módulos nuevos, diseño multi-subred, IAM/RBAC, KMS/Key Vault): invocar `terri` con `Model: "pro"`, `cibie` con `Model: "pro"` y `revie` con `Model: "flash"`.
   - **Tareas Ligeras o Iteraciones de Parche** (etiquetas, variables, outputs o aplicar bloques HCL exactos ya dictados por `cibie`): invocar `terri` con `Model: "flash"`, `cibie` con `Model: "flash"` y `revie` con `Model: "flash_lite"` (manteniendo `cibie != revie`).
   - **Cambios y Ejecución de Código General (`codie`)**: invocar `codie` con `Model: "pro"` en refactorizaciones multi-archivo o debugging profundo, o `Model: "flash"` en revisiones puntuales, parches acotados y ejecución de tests; tras concluir `codie`, invocar siempre a `impro` en `Model: "flash_lite"`.
   - **Mejora Continua Económica (`impro`)**: invocar siempre `impro` en modo triaje con **`Model: "flash_lite"`** al cierre de cada fase relevante (`Terri + Cibie` tras resolver hallazgos, `Revie` o `Codie`) o inmediatamente ante incidencias; escalar a `"flash"` únicamente si detecta un error que requiera refactorizar un archivo `.md` o `SKILL.md`.
3. **Ahorro de Contexto en el Orquestador (`Archie`) y Contratos sin Código**: **Archie** pasa rutas de archivos (`docs/*`, `*.tf`, código fuente) a los subagentes evitando leer o redactar código extenso en su contexto principal; **Terri** y **Codie** escriben directamente en disco y devuelven únicamente rutas modificadas, resumen breve y matriz `R-XX`.
4. Registrar explícitamente en el acta de orquestación qué modelo ejecutó **Cibie**, qué modelo ejecutó **Revie** y los dictámenes post-tarea de **Impro**.

---

## 2. Flujo de Orquestación de Archie

Toda la documentación de contexto, arquitectura, estándares y **requisitos del proyecto** reside en la carpeta **`docs/`** (Base de Conocimiento del Proyecto). Ante cualquier solicitud de creación o modificación de infraestructura, **Archie** y sus subagentes leen primero la información relevante en `docs/` y ejecutan secuencialmente estas etapas (intercalando la revisión post-tarea de **Impro** tras cada subagente):

1. **Lectura de Base de Conocimiento (`docs/`) y Selección de Skills**: Consultar los documentos y requisitos del proyecto en `docs/`, identificar la plataforma destino (**AWS**, **Azure** o híbrida) y seleccionar las **Skills afirmativas** aplicables ubicadas en `skills/`.
2. **Generación IaC (`Terri`) y Análisis Técnico (`Cibie`) + Cierre de Fase (`Impro`)**: Delegar en **Terri** la escritura directa en disco de los manifiestos Terraform (retornando solo rutas, resumen y matriz `R-XX`) y en **Cibie** la inspección de seguridad, redes, permisos IAM/RBAC, optimización y alineación con `docs/`. Si **Cibie** detecta hallazgos pendientes, **Archie** solicita a **Terri** (en perfil ligero) aplicar los bloques correctivos y repite la validación hasta obtener `APROBADO_IA_ANALISIS`. Al cerrar la fase `Terri -> Cibie` (o inmediatamente ante un fallo/fricción relevante), invocar a **Impro** (`flash_lite`) para evaluar el desempeño conjunto y sus Skills.
3. **Auditoría de Procedimientos (`Revie` con modelo distinto) + Cierre (`Impro`)**: Una vez validado el código por **Cibie**, delegar en **Revie** (usando un modelo ligero diferente al de **Cibie**) la verificación procedimental de extremo a extremo contrastando `skills/` y `docs/`, e invocar a **Impro** al término de **Revie** para evaluar `revie.md` y `execution-procedure-audit`.
4. **Ejecución y Entrega (`Archie`)**: Con el dictamen favorable de **Cibie** y **Revie** y las optimizaciones consolidadas por **Impro**, **Archie** ejecuta las acciones finales deterministas (`terraform fmt`, `git`, consolidación de artefactos) y presenta el resumen ejecutivo al usuario.

### Flujo de Revisión y Ejecución de Código General (`Codie`)
Ante solicitudes centradas en **código de aplicación, scripts, herramientas, linters o suites de pruebas** (fuera de infraestructura Terraform), **Archie** delega en **Codie** aplicando [`code-review-and-execution`](skills/code-review-and-execution/SKILL.md) e invoca a **Impro** al concluir para evaluar `codie.md` y la Skill aplicada antes de entregar el resultado final.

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
- [`code-review-and-execution`](skills/code-review-and-execution/SKILL.md): Reglas de revisión de código, edición quirúrgica y ejecución verificada de linters y pruebas para **Codie**.
