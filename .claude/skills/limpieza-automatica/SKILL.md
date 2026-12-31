---
name: limpieza-automatica
description: Qué se puede automatizar en Espacio y qué no permite iOS. Cubre la búsqueda en segundo plano, los avisos, los Atajos y la guía para activar la limpieza automática de caché en iOS, WhatsApp, Telegram y otras apps. Úsala al trabajar en la pestaña Automático, notificaciones, tareas en segundo plano o cualquier cosa sobre caché.
---

# Limpieza automática

La persona quiere que lo del caché sea automático. iOS no deja que una app toque a las demás, así que lo automático se logra por tres caminos: iOS, los ajustes de cada app y la búsqueda de Espacio.

## Lo que no se puede (no lo prometas ni lo intentes)

- Ver, medir o borrar el caché de otras apps, o saber qué apps hay instaladas.
- Borrar fotos sin la confirmación de iOS, o vaciar el álbum Eliminado.
- Abrir una pantalla concreta de Configuración. Las direcciones `App-prefs:` son privadas y se rompen; solo se puede abrir la página de la propia app.
- Llenar el almacenamiento a propósito para obligar a iOS a purgar. Puede dañar datos de otras apps.

Dilo en la app con una frase tranquila: "iOS limpia los archivos temporales cuando necesita espacio. Aquí te ayudamos con lo demás."

## 1. Búsqueda en segundo plano

- `BGProcessingTask` semanal para analizar y `BGAppRefreshTask` para lo ligero. Usa la skill `background-execution` para registrar, reprogramar y manejar la expiración.
- Analiza solo lo nuevo desde la última vez, con el historial de cambios de PhotoKit.
- iOS decide cuándo corre. No prometas día ni hora, y al abrir la app completa lo que falte.
- Solo busca. Nunca borra ni comprime en segundo plano.

## 2. Avisos

- Notificación **local**: la cuenta gratuita de Apple no permite notificaciones push.
- Pide permiso cuando la persona active la búsqueda automática, no al abrir la app por primera vez.
- Con datos reales: "Puedes liberar hasta 3.2 GB: 14 videos y 120 capturas". Al tocarla, abre esa lista.
- Máximo una por semana, y ninguna si hay menos de 500 MB por liberar.

## 3. Lista "Actívalo una vez"

Son ajustes que, ya activados, limpian solos. La app no puede saber si están activos: la persona los marca como hechos. Cada elemento dice qué hace, qué se pierde y los pasos.

| Ajuste | Qué logra | ¿Borra algo? |
|---|---|---|
| Fotos en iCloud > Optimizar almacenamiento | Deja versiones ligeras en el equipo | No |
| App Store > quitar apps sin usar | Quita apps que no usas y conserva sus datos | No |
| Telegram > límite de caché y tiempo de conservación | Telegram borra solo su caché | Solo copias locales |
| WhatsApp > no guardar en Fotos | Evita duplicar cada foto recibida | No |
| WhatsApp > descarga automática | Evita bajar videos que no pediste | No |
| Safari > cerrar pestañas automáticamente | Menos datos de sitios | Cierra pestañas viejas |
| Mensajes > conservar por un tiempo | Borra chats y adjuntos viejos | **Sí, mensajes.** Adviértelo claro |
| Podcasts, música y video > quitar descargas vistas | Recupera descargas viejas | Solo descargas |

- Antes de escribir los pasos, búscalos en el soporte oficial de Apple y de cada app, para iOS 27 y iPadOS 26, en español de México. Los nombres cambian entre versiones: no los escribas de memoria.
- Ordena por beneficio según el equipo. En un iPad casi lleno, lo primero es Optimizar almacenamiento y quitar apps sin usar.
- Para apps que no tienen botón de limpiar, la única salida es borrarlas e instalarlas de nuevo. Explica que se puede perder lo que no esté en su nube.

## 4. Atajos (al final, si vale la pena)

Un `AppIntent` "Buscar espacio" que devuelva cuánto se puede liberar, para que la persona lo ponga en una automatización de la app Atajos. No necesita cuenta de pago.
