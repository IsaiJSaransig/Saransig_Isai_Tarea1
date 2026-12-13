# S1 - Tarea: Incorporación de mecanismos de recuperación de archivos en Azure Blob Storage mediante Bicep

## Descripción de la implementación

A partir del proyecto de infraestructura como código desarrollado previamente en Azure Bicep, se incorporaron nuevas configuraciones para atender el requerimiento de **Comercial Andina**, relacionado con la recuperación de documentos eliminados accidentalmente en Azure Blob Storage.

La solución amplía la estructura existente mediante la configuración de un contenedor privado y la habilitación de *Blob Soft Delete*, permitiendo establecer períodos de retención independientes para los ambientes de desarrollo y pruebas.

Los principales cambios realizados fueron:

- **Contenedor privado:** incorporación de un contenedor Blob Storage con acceso público deshabilitado (`publicAccess: 'None'`).
- **Eliminación temporal de blobs:** habilitación de `deleteRetentionPolicy` para conservar temporalmente los archivos eliminados y permitir su recuperación.
- **Retención parametrizada:** incorporación del parámetro `blobRetentionDays`, evitando definir directamente el período de retención dentro del módulo de almacenamiento.
- **Seguridad del almacenamiento:** conservación de las configuraciones existentes, incluyendo conexiones HTTPS obligatorias, TLS 1.2 como versión mínima y acceso público a blobs deshabilitado.
- **Reutilización de infraestructura:** mantenimiento de una plantilla común para ambos ambientes, utilizando archivos de parámetros independientes.

## Configuración por ambiente

Se establecieron inicialmente los siguientes períodos de retención, de acuerdo con el requerimiento:

| Ambiente | Archivo de parámetros | Retención inicial | Retención final |
|---|---|---:|---:|
| Desarrollo (DEV) | `params/dev.bicepparam` | 7 días | **7 días** |
| Pruebas (TEST) | `params/test.bicepparam` | 14 días | **30 días** |

La configuración inicial permitió mantener períodos diferenciados entre ambientes. Posteriormente, se atendió la solicitud de Comercial Andina de ampliar la retención de TEST a 30 días, sin modificar los parámetros de DEV.

## Validación y control de cambios

Para verificar la implementación y asegurar que las modificaciones no afectaran configuraciones ajenas al requerimiento, se realizaron las siguientes actividades:

- **Verificación de plantillas:** ejecución de `bicep build` y `bicep lint` para comprobar la estructura y consistencia de los archivos Bicep.
- **Validación de parámetros:** compilación de los archivos correspondientes a DEV y TEST mediante `bicep build-params`.
- **Snapshots iniciales:** generación de una referencia del estado de infraestructura esperado para cada ambiente, permitiendo comprobar los valores de retención solicitados.
- **Evaluación del cambio:** comparación de los Snapshots antes y después de modificar el período de retención de TEST.
- **Comprobación de DEV:** verificación de que el ambiente de desarrollo conservara los 7 días de retención y no presentara modificaciones inesperadas.
- **Actualización de referencias:** modificación exclusiva de `params/test.snapshot.json` para reflejar la nueva configuración de 30 días, manteniendo intacto el Snapshot de DEV.

## Resultados obtenidos

- Se incorporó un mecanismo de recuperación de archivos eliminados mediante Blob Soft Delete.
- Se mantuvo el contenedor privado y las medidas de seguridad existentes en la Storage Account.
- Se reutilizó la infraestructura modular para administrar ambos ambientes sin duplicar plantillas.
- Se comprobó mediante Bicep Snapshot que el cambio solicitado afectara únicamente al entorno TEST.
- Se conservaron los 7 días de retención de DEV y se establecieron 30 días para TEST.
- Se registraron los cambios mediante Git, conservando una versión inicial y una versión final de la solución.

## Video demostración
https://udlaec-my.sharepoint.com/personal/isai_saransig_udla_edu_ec/_layouts/15/stream.aspx?id=%2Fpersonal%2Fisai%5Fsaransig%5Fudla%5Fedu%5Fec%2FDocuments%2FTareas%2FSaransig%5FIsai%5FTarea1%2Emp4&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&ga=1&referrer=StreamWebApp%2EWeb&referrerScenario=AddressBarCopied%2Eview%2E8c0f41cf%2D3dc8%2D4a4b%2D93cf%2D72f99a3e4717