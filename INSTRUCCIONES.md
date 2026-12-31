# Instrucciones para Claude Code

Quiero que construyas **Espacio**, una app para mi iPhone y mi iPad que me ayude a liberar almacenamiento. Lee primero `CLAUDE.md` y `CLAUDE.local.md`.

## Qué quiero

- Encontrar y borrar fotos y videos que ocupan mucho y ya no sirven: videos grandes, capturas, duplicadas, similares y borrosas.
- Revisar rápido deslizando: a la izquierda se borra, a la derecha se conserva.
- Comprimir videos sin perderlos.
- Que busque sola y me avise cuánto puedo liberar, y que me ayude a dejar automática la limpieza de caché hasta donde iOS lo permita.
- Que se vea como una app de Apple, con Liquid Glass, y que aproveche bien tanto el iPhone como el iPad.

## Antes de programar

1. **Descarga las skills.** Ejecuta `bash scripts/descargar-skills.sh`. En Windows necesita Git; si falta, sigue la preparación de `compilar-e-instalar`. Si `bash` no se reconoce, usa `& "C:\Program Files\Git\bin\bash.exe" scripts/descargar-skills.sh`.
   Deben quedar 11 carpetas en `.claude/skills/`: 4 del proyecto y 7 descargadas. Si no aparecen, usa `/reload-skills`.

   | Skill | Autor | Licencia | Por qué esta |
   |---|---|---|---|
   | `swiftui-expert-skill` | Antoine van der Lee | MIT | Pantallas, listas largas e iPad; al día con iOS 27 |
   | `swiftui-liquid-glass` | Florian Schweizer | MIT | Dónde y cómo poner Liquid Glass |
   | `swift-concurrency` | Antoine van der Lee | MIT | Analizar más de 20,000 elementos sin trabar la app |
   | `axiom-media` | Charles Wiltgen | MIT | La referencia más completa de fototeca y video |
   | `axiom-vision` | Charles Wiltgen | MIT | Análisis de imágenes |
   | `background-execution` | Anton Novoselov | MIT | Búsqueda automática en segundo plano |
   | `swiftui-pro` | Paul Hudson | MIT | Revisión antes de entregar cada fase |

   Cada una queda fija en una versión. No las actualices ni agregues otras sin decirme.

2. **Prepara GitHub** con la skill `compilar-e-instalar`: revisa `git` y `gh`, pídeme iniciar sesión, pregúntame si el repositorio será público o privado y créalo.

3. **Haz la primera compilación** con el código que ya está en `Sources/`. Está escrito, pero nunca se ha compilado: corrige lo que falle antes de agregar nada.

## Fases

Trabaja una a la vez. Al terminar cada una: revisa con `swiftui-pro` y `/code-review`, actualiza la sección Estado, dame el `.ipa` y dime qué probar. Espera mi respuesta antes de seguir.

### Fase 1 · Base instalada
Espacio libre y usado, permiso de Fotos y conteo de la fototeca. Aplica `diseno-espacio` a Resumen, con el nivel de fondo.
**Lista cuando** compila, revisaste las capturas de los dos equipos en claro y oscuro, y yo la abrí en el iPhone y en el iPad.

### Fase 2 · Videos grandes y capturas
Pestaña Limpiar. Videos ordenados por tamaño y capturas agrupadas por mes, con vista previa, selección múltiple, total en la barra de abajo y borrado seguro. La primera búsqueda de tamaños puede tardar: muestra avance y guarda el resultado.
**Lista cuando** borré un video y una captura de prueba, los vi en Eliminado y los recuperé.

### Fase 3 · Automático
Búsqueda en segundo plano, aviso con lo que se puede liberar y la lista "Actívalo una vez" para que iOS y las demás apps limpien solas.
**Lista cuando** completé la lista en el iPad y me llegó un aviso real.

### Fase 4 · Deslizar para decidir
Una foto a la vez, por mes. Izquierda borra, derecha conserva, con botones equivalentes y deshacer. Nada se borra hasta confirmar todo junto al final. Recuerda lo ya revisado.
**Lista cuando** revisé un mes completo sin trabas y cerrar la app a la mitad no perdió mi avance.

### Fase 5 · Duplicadas, similares y borrosas
Grupos con la mejor foto sugerida. Solo las copias exactas vienen marcadas.
**Lista cuando** revisé 20 grupos reales, ajustaste el umbral con lo que te dije y hay pruebas de que nunca se puede borrar un grupo entero.

### Fase 6 · Comprimir videos
Copia más ligera, comparación antes y después, y el original solo se borra si yo lo confirmo aparte.
**Lista cuando** comprimí un video real y conservó fecha, lugar y sonido.

## Estado

- [x] Skills descargadas
- [x] Repositorio creado
- [x] Primera compilación en verde
- [ ] Fase 1
- [ ] Fase 2
- [ ] Fase 3
- [ ] Fase 4
- [ ] Fase 5
- [ ] Fase 6
