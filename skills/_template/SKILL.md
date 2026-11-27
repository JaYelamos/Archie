---
name: plantilla-nueva-skill
description: >-
  Describir en tercera persona e imperativo afirmativo cuándo y para qué se activa esta Skill.
  Ejemplo: "Ejecutar reglas afirmativas de seguridad para clústeres Kubernetes EKS y AKS en Terraform."
---

# Skill: [Título Descriptivo de la Skill]

Esta Skill define las **reglas afirmativas obligatorias** que ejecutan los agentes (`Terri`, `Cibie`, `Revie` y `Archie`) al implementar soluciones relacionadas con **[dominio técnico]**.

## Reglas Afirmativas de Ejecución Obligatoria

> Guía de autoría: Redactar cada regla comenzando con un **verbo en infinitivo afirmativo** (Configurar, Habilitar, Asignar, Cifrar, Aislar, Declarar, Exigir) que describa exactamente el estado deseado y verificable en la solución.

### 1. [Categoría 1: ej. Identidad y Acceso del Servicio]
- **R-DOM-01**: [Verbo afirmativo] + [configuración exacta en AWS y/o Azure] + [parámetro de Terraform verificable].
- **R-DOM-02**: [Verbo afirmativo] + [alcance específico] + [condición de seguridad requerida].

### 2. [Categoría 2: ej. Red, Cifrado y Resiliencia]
- **R-DOM-03**: [Verbo afirmativo] + [elemento de red o protección criptográfica] + [valor esperado].
- **R-DOM-04**: [Verbo afirmativo] + [configuración de alta disponibilidad u optimización de recursos].

## Procedimiento de Verificación al Implementar
1. Confirmar en los archivos `.tf` la presencia explícita de los atributos exigidos en `R-DOM-01` a `R-DOM-04`.
2. Validar sintaxis y tipos de datos en las variables expuestas del módulo.
3. Registrar la evidencia de cumplimiento en el informe hacia `Archie`.
