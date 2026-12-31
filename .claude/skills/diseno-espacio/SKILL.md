---
name: diseno-espacio
description: Dirección visual de la app Espacio. Define el concepto, los colores, la tipografía, las medidas, dónde va el Liquid Glass y cómo se acomoda en iPhone y iPad. Úsala siempre que crees, cambies o revises una pantalla, un botón, un ícono o un texto de la interfaz.
---

# Diseño de Espacio

La app debe sentirse hecha por Apple: componentes del sistema, Liquid Glass bien puesto y una sola idea propia, "el nivel". Para la API de Liquid Glass usa la skill `swiftui-liquid-glass`; aquí está lo que es de esta app.

## La idea propia: el nivel

El almacenamiento se ve como un líquido dentro del equipo. En Resumen, el fondo es ese líquido y su altura es el espacio usado. Encima, una franja ámbar marca lo que se puede liberar. Al borrar, el nivel baja.

- El nivel muestra datos reales. La franja ámbar aparece solo cuando ya hubo un análisis.
- Los controles de vidrio flotan sobre el líquido y lo refractan. Por eso el Liquid Glass aquí tiene sentido y no es adorno.
- La onda es lenta y suave, y solo existe en Resumen. Con Reducir movimiento, el nivel queda quieto.
- El texto se lee igual por encima y por debajo del nivel. Compruébalo en claro y en oscuro.

## Vidrio: dónde sí y dónde no

| Sí | No |
|---|---|
| Barra de pestañas y barra lateral | Filas de listas |
| Botones y barra de herramientas | Miniaturas y cuadrículas |
| Barra de selección que flota abajo | Tarjetas con datos |
| Hojas y diálogos | Texto suelto o fondos |

- Primero usa componentes del sistema (`TabView`, `NavigationSplitView`, `toolbar`, `sheet`, `confirmationDialog`): ya traen el vidrio. `glassEffect` es para lo que el sistema no cubre.
- Un solo botón `.glassProminent` por pantalla, para la acción principal. Los demás, `.glass`.
- La barra de selección va con `safeAreaBar(edge: .bottom)`. Si hay varios vidrios juntos, agrúpalos en `GlassEffectContainer`.
- Nunca vidrio sobre vidrio, ni fondos propios detrás de barras u hojas.
- No imites el vidrio con desenfoques, bordes y sombras.

## Color

Están en `Assets.xcassets`, con versión clara y oscura:

| Color | Claro | Oscuro | Uso |
|---|---|---|---|
| `AccentColor` | #0B7285 | #4CC9DC | El líquido, los botones y la selección |
| `Liberable` | #E08A00 | #FFC454 | Solo lo que se puede liberar |

- `Liberable` en modo claro no tiene contraste para texto: úsalo en rellenos e íconos grandes, junto a texto en color primario.
- Para borrar, `role: .destructive`; el sistema pone el rojo.
- Lo demás son colores semánticos del sistema (`.primary`, `.secondary`, `.fill.tertiary`).

## Tipografía y medidas

- San Francisco con estilos dinámicos. El diseño `.rounded` es solo para cifras, siempre con `monospacedDigit()`.
- Todas las medidas salen de `Sources/Design/Metrics.swift`. Si falta una, agrégala ahí con múltiplos de 4.
- Todo lo que se toca mide al menos 44 × 44 pt.

## Estructura

Tres pestañas: **Resumen**, **Limpiar** y **Automático**. Agrega cada una cuando tenga contenido real; nada de "Próximamente".

- `TabView` con `.tabViewStyle(.sidebarAdaptable)`: barra abajo en iPhone, barra lateral en iPad.
- En iPhone, `.tabBarMinimizeBehavior(.onScrollDown)` para que las fotos ocupen la pantalla.
- En iPad, Limpiar usa `NavigationSplitView`: categorías, cuadrícula y vista previa a la vez. No es el iPhone estirado.
- Debe funcionar en cualquier tamaño de ventana del iPad. Decide con clases de tamaño, no con el modelo del equipo.

## Textos

- El botón dice lo que pasa: "Borrar 12 videos", no "Aceptar".
- Siempre cantidad y tamaño juntos: "12 videos · 4.2 GB". Si el ahorro es aproximado, "hasta 4.2 GB".
- Los errores dicen qué pasó y qué hacer. Las pantallas vacías usan `ContentUnavailableView` con el siguiente paso.
- Español de México, de tú, mayúscula solo al inicio. La app de ajustes se llama **Configuración** y el álbum de lo borrado se llama **Eliminado**.

## Antes de dar por buena una pantalla

Descarga las capturas de iPhone y iPad (skill `compilar-e-instalar`) y míralas de verdad, en claro y en oscuro:

- ¿Se entiende en dos segundos cuánto espacio hay y qué toca hacer?
- ¿Hay vidrio encima de contenido que se desplaza o de otro vidrio?
- ¿Algo se corta, se encima o queda pegado a la orilla?
- ¿El iPad aprovecha el ancho?
- Con texto muy grande, Reducir transparencia y Reducir movimiento, ¿sigue funcionando?
