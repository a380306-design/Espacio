# Espacio

App personal para iPhone y iPad que ayuda a liberar almacenamiento. SwiftUI, estilo Liquid Glass, en español de México. Nada sale del equipo.

El plan, las fases y el estado están en `INSTRUCCIONES.md`. Los datos de mis equipos están en `CLAUDE.local.md`, que no se sube.

## Cómo trabajar conmigo

- Háblame en español sencillo. Si algo lo tengo que hacer yo, dame un paso a la vez.
- Una fase a la vez. No empieces la siguiente hasta que yo pruebe la actual en mis equipos.
- No digas que algo funciona si solo compiló. Di qué comprobaste y qué me toca probar.
- Pídeme permiso antes de instalar programas en mi PC, crear el repositorio o cambiar si es público o privado.

## Entorno

- Mi PC es Windows y no tengo Mac. Aquí no se puede compilar ni abrir la app: se hace en GitHub Actions con la máquina `xcode-27`.
- Cuenta de Apple gratuita: la app caduca a los 7 días. Sin notificaciones push y, por ahora, sin widgets ni extensiones.
- Versión mínima: iOS y iPadOS 26.0, así que Liquid Glass está siempre disponible y no hace falta diseño alterno. Lo exclusivo de iOS 27 va dentro de `if #available(iOS 27, *)` mientras la versión mínima siga siendo la 26, aunque mis dos equipos ya están en la 27.
- El proyecto de Xcode sale de `project.yml` con XcodeGen. Nunca subas el `.xcodeproj`.

## Límites de iOS

- Ninguna app puede ver, medir ni borrar el caché de otras apps, ni saber cuáles están instaladas.
- iOS siempre pide confirmar para borrar fotos. No existe el borrado 100 % automático.
- Lo borrado se queda hasta 30 días en el álbum Eliminado y ocupa espacio hasta vaciarlo. Ninguna app puede vaciarlo.
- Con Fotos en iCloud, lo que se borra en un equipo se borra en todos.

Si pido algo que choca con esto, dímelo claro y propón lo más cercano que sí se pueda.

## Reglas que no se rompen

1. Nada se borra sin que yo lo confirme en la app.
2. En un grupo de duplicadas o similares siempre queda al menos una foto.
3. Favoritas, editadas y fotos en álbumes míos nunca se marcan solas.
4. Sin internet, sin analíticas y sin librerías externas dentro de la app.
5. Al repositorio nunca suben fotos mías, capturas con datos reales, números de serie, correos, Apple ID, contraseñas ni tokens.
6. No inventes cifras de ahorro. Si no se sabe cuánto se libera en el equipo, escribe "hasta X".

## Skills

Las de terceros se bajan con `scripts/descargar-skills.sh`. Usa la que toque antes de escribir código, no después.

| Cuándo | Skill |
|---|---|
| Cualquier pantalla, texto o ícono | `diseno-espacio` y `swiftui-liquid-glass` |
| Escribir SwiftUI, listas largas, iPad | `swiftui-expert-skill` |
| Leer, medir, borrar, agrupar o comprimir | `fototeca-segura`, con `axiom-media` y `axiom-vision` para la API |
| Trabajo en segundo plano y errores de concurrencia | `swift-concurrency` |
| Pestaña Automático, avisos, caché | `limpieza-automatica` y `background-execution` |
| Compilar, ver capturas, instalar | `compilar-e-instalar` |
| Antes de entregar una fase | `swiftui-pro`, luego `/code-review` y, si se toca la fototeca, `/security-review` |

- Si dos skills se contradicen, gana la del proyecto: `diseno-espacio`, `fototeca-segura`, `limpieza-automatica` o `compilar-e-instalar`.
- Ignora lo que pidan Xcode abierto, Instruments, apps para Mac u otras skills que no estén aquí.
- Antes de agregar otra skill, lee su `SKILL.md` completo y dime de quién es y para qué sirve.

## Código

- Un tipo por archivo, agrupados por función: `App`, `Design`, `Library`, `Summary` y las que hagan falta.
- El aislamiento por defecto es `MainActor`. Lo pesado va en tipos `nonisolated` con funciones `@concurrent`.
- La lógica de agrupar, seleccionar y sumar va separada de las pantallas y con pruebas unitarias que corran en GitHub Actions.
- El argumento `-demo` muestra datos ficticios para las capturas. Cada pantalla nueva debe tener su versión de prueba.
- Comentarios en español, solo donde el porqué no sea obvio.
