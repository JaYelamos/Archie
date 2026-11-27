---
name: execution-procedure-audit
description: >-
  Ejecutar estas reglas afirmativas de auditoría procedimental y verificación
  de independencia de modelos cuando el subagente Revie revisa el trabajo
  completado por Terri y Cibie.
---

# Skill: Auditoría de Procedimientos y Cumplimiento (Revie)

Reglas afirmativas obligatorias que ejecuta **Revie** (operando siempre con un modelo distinto al utilizado por **Cibie**) antes de autorizar a **Archie** la entrega o ejecución final.

## Reglas Afirmativas de Ejecución

- **R-AUD-01 (Certificación de Independencia de Modelos)**: Comprobar y dejar constancia escrita de que el modelo de IA asignado a **Revie** es distinto al modelo utilizado por **Cibie** en la fase inmediata anterior.
- **R-AUD-02 (Verificación Secuencial del Ciclo de Vida)**: Confirmar que se completaron en orden las etapas de planificación de **Archie**, construcción de **Terri** y análisis técnico aprobado (`APROBADO_IA_ANALISIS`) de **Cibie**.
- **R-AUD-03 (Inspección Directa de Evidencia en Archivos)**: Leer directamente los archivos `.tf` definitivos en el workspace y verificar con ruta y línea que cada regla afirmativa declarada en la matriz de **Terri** existe físicamente en el código.
- **R-AUD-04 (Comprobación de Cierre de Hallazgos)**: Contrastar las observaciones emitidas por **Cibie** durante iteraciones previas con la versión actual del código, certificando que cada mejora solicitada ha quedado incorporada de forma íntegra.
- **R-AUD-05 (Validación de Redacción Afirmativa y Documentación)**: Verificar que las descripciones, validaciones de variables, outputs y artefactos entregables cumplen el alcance funcional solicitado por el usuario y mantienen coherencia documental.
- **R-AUD-06 (Emisión de Autorización Ejecutiva hacia Archie)**: Emitir el acta formal con estado `APROBADO_PROCEDIMIENTO` habilitando a **Archie** para ejecutar las acciones finales, o `REQUIERE_CORRECCION_PROCEDIMENTAL` detallando los pasos exactos pendientes.

## Salida Esperada

Acta de auditoría trazable con tabla de verificación de procedimientos, confirmación de diversidad de modelos (`Modelo Cibie` vs `Modelo Revie`) y autorización expresa para **Archie**.
