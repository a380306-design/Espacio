---
name: fototeca-segura
description: Reglas para leer, medir, agrupar, borrar y comprimir fotos y videos sin perder nada en la app Espacio. Cubre PhotoKit con Fotos en iCloud, tamaños reales, duplicadas, similares, borrosas y compresión de video. Úsala antes de escribir o revisar cualquier código que toque la fototeca.
---

# Fototeca segura

Es la fototeca real de una persona, con más de 20,000 elementos y sincronizada por iCloud. Un error aquí borra recuerdos en todos sus equipos. Ante la duda, no borres.

Para detalles de API: `axiom-media` (`skills/photo-library-ref.md`, `skills/avfoundation-video-ref.md`) y `axiom-vision` (`skills/vision-ref.md`). Ninguna skill pública cubría el borrado ni los grupos de similares; por eso existe esta.

## Leer

- Maneja los tres casos: acceso total, limitado y negado. Con acceso limitado, di que los números están incompletos.
- Nunca cargues los 20,000 elementos en memoria. `PHFetchResult` es perezoso: recórrelo por lotes y pide miniaturas con `PHCachingImageManager` al tamaño de la celda.
- El manejador de `requestImage` puede llamarse varias veces. No lo envuelvas en una continuación sin controlar eso, o la app se cierra.
- Todo análisis corre fuera del hilo principal, muestra avance, se puede cancelar y guarda lo ya hecho por `localIdentifier` y `modificationDate`, para no empezar de cero.
- No incluyas ocultas, compartidas ni sincronizadas desde una computadora. Antes de ofrecer borrar, revisa `asset.canPerform(.delete)`.

## Medir

- iOS 27 o posterior: `PHAssetResource.dataSize`, que es público y puede ser `nil`.
- iOS 26: no hay API pública. Se puede leer `value(forKey: "fileSize")`, que no está documentado; comprueba antes con `responds(to:)`, porque una clave inexistente cierra la app. Sirve para una app personal, no para la App Store.
- Suma todos los recursos del elemento: una Live Photo son foto y video; una editada guarda original y resultado.
- Ese tamaño es el del **original**. Con "Optimizar almacenamiento" el original puede estar solo en iCloud: borrarlo libera ese tamaño en iCloud, pero en el equipo mucho menos. Escribe "hasta X" y explícalo una vez, en palabras sencillas.
- La cifra honesta de lo liberado en el equipo es comparar el espacio libre antes y después de vaciar Eliminado.

## Borrar

1. Muestra siempre qué se va a borrar: miniaturas, cantidad y tamaño.
2. La primera vez, avisa: "También se borrará de iCloud y de tus otros equipos."
3. Junta todo en **una sola** llamada a `performChanges` con `PHAssetChangeRequest.deleteAssets`. iOS muestra su propia confirmación; no se puede evitar ni hay que intentarlo.
4. Si la persona cancela (`PHPhotosError.userCancelled`), no es un error: regresa como estaba.
5. Vuelve a leer la fototeca y confirma que ya no están antes de decir que se borraron.
6. Explica que siguen en el álbum Eliminado hasta 30 días y que el espacio se libera al vaciarlo. No hay API para vaciarlo: enseña los pasos.

Preselección:

| Caso | ¿Se marca solo? |
|---|---|
| Copia exacta comprobada | Sí, y siempre queda una |
| Similar, borrosa, captura, video grande | No; solo se sugiere |
| Favorita, editada o en un álbum creado por la persona | Nunca, y se ve una marca que lo dice |

En un grupo, el código impide seleccionar todos los elementos. Prueba esta regla con pruebas unitarias.

## Duplicadas y similares

- **Exactas:** agrupa por tipo, dimensiones, duración y tamaño. Confirma con SHA-256 del original solo si está en el equipo. Si está en iCloud, llámala "probable" y no la preselecciones.
- **Similares:** genera huellas con `GenerateImageFeaturePrintRequest` sobre miniaturas de unos 300 px. Compara solo fotos tomadas cerca en el tiempo; comparar todas contra todas serían más de 200 millones de pares.
- El umbral de distancia no es universal y cambia con la revisión del modelo. Guárdalo en una constante, guarda la revisión junto con cada huella y ajústalo con grupos reales que la persona revise.
- **Mejor foto:** `CalculateImageAestheticsScoresRequest` y calidad de rostro. Es una sugerencia y se puede cambiar con un toque.
- **Borrosas:** mide nitidez en miniaturas del mismo tamaño. El modo retrato y las fotos de noche dan falsos positivos.
- Vision puede fallar en el simulador. Que las capturas usen datos ficticios y la prueba real sea en el equipo.

## Comprimir videos

- Antes de empezar: comprueba que caben el original y la copia. Si el original está en iCloud, pide permiso para descargarlo y hazlo solo con Wi-Fi.
- Conviene hacerlo en el iPhone, que tiene espacio de sobra; iCloud lleva el cambio al iPad.
- No ofrezcas comprimir cámara lenta, cinematográficos, espaciales ni HDR: perderían lo que los hace especiales.
- Exporta a HEVC con `AVAssetExportSession`. Guarda la copia como elemento nuevo con la misma fecha, ubicación, favorito y álbumes.
- Verifica duración, audio y que se reproduzca. Si no ahorra al menos 20 %, descarta la copia y dilo.
- Solo entonces ofrece borrar el original, en un paso aparte. Hasta vaciar Eliminado, el espacio usado **sube**: avísalo.
- Borra los archivos temporales siempre, también si falla o se cancela.
