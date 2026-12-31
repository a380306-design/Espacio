---
name: compilar-e-instalar
description: Cómo compilar, ver e instalar la app Espacio desde Windows y sin Mac, con GitHub Actions y un Apple ID gratuito. Úsala para la primera configuración, cada vez que haya que comprobar un cambio, cuando falle la compilación y cuando toque pasar la app al iPhone o al iPad.
---

# Compilar e instalar sin Mac

En esta PC no hay Xcode ni simulador. La única comprobación real del código es GitHub Actions. No uses `/run` ni `/verify`: aquí no pueden abrir la app.

## Preparación (una sola vez)

1. Comprueba `git --version` y `gh --version`. Si falta algo en Windows, explica qué es, pide permiso e instala con `winget install --id Git.Git -e` o `winget install --id GitHub.cli -e`. Después hay que abrir una sesión nueva.
2. La persona inicia sesión con `gh auth login`, en su navegador. Nunca pidas ni escribas su contraseña o un token.
3. Pregunta si el repositorio será público o privado:
   - **Público:** compilar es gratis. Cualquiera ve el código, nunca las fotos.
   - **Privado:** el plan gratuito incluye pocos minutos de Mac al mes. Revisa el límite actual en la documentación de GitHub antes de dar una cifra.
4. Antes del primer `push`, revisa con `git status` que no se suba `CLAUDE.local.md` ni nada personal. Los commits de un repositorio público muestran el nombre y el correo configurados en git: ofrece usar el correo privado que da GitHub (`noreply`).

## Ciclo de cada cambio

1. Relee tu cambio completo antes de subirlo. Cada vuelta tarda minutos, así que corrige todos los errores juntos.
2. Haz commit y `push` a `main`.
3. Busca la ejecución y espérala:
   ```bash
   gh run list --workflow compilar.yml --limit 1
   gh run watch <id> --exit-status
   ```
   Las pruebas unitarias corren aparte, en `pruebas.yml`: también deben quedar en verde.
4. Si falla, lee `gh run view <id> --log-failed` y busca las líneas con `error:`. Corrige la causa, no el síntoma. Si el mismo error vuelve dos veces, detente y replantea.
5. Descarga y mira las capturas, que usan datos ficticios:
   ```bash
   gh run list --workflow capturas.yml --limit 1
   gh run download <id> -n capturas -D dist/capturas
   ```
   Abre cada imagen y revísala con la lista de `diseno-espacio`.
6. Descarga la app: `gh run download <id> -n Espacio-ipa -D dist`. Queda en `dist/Espacio.ipa`.

En una sesión en la nube, `gh run` funciona, pero `gh pr` y `gh issue` no.

## Instalar en iPhone y iPad

Usa Sideloadly (sideloadly.io). Consulta su guía vigente antes de dar los pasos: pide iTunes e iCloud descargados de la web de Apple, no de Microsoft Store.

1. Conecta el equipo por USB y toca "Confiar".
2. Arrastra `Espacio.ipa` a Sideloadly, escribe el Apple ID y pulsa Start. Recomienda usar un Apple ID aparte, solo para esto.
3. En el equipo, activa el Modo de desarrollador en Configuración > Privacidad y seguridad, y reinicia.
4. Confía en el Apple ID en Configuración > General > VPN y administración de dispositivos.
5. Repite con el otro equipo.

Con cuenta gratuita, la app deja de abrir a los 7 días y hay que renovarla; Sideloadly puede hacerlo solo si la PC está encendida. Solo caben 3 apps instaladas así por equipo. Si Sideloadly falla, la alternativa es AltStore Classic.

## Entregar una fase

Da una lista corta de qué probar en cada equipo y qué debería pasar. Separa con claridad lo que tú comprobaste (compiló, se ve bien en las capturas) de lo que solo se sabe en el equipo real (permisos, fotos reales, velocidad, avisos).
