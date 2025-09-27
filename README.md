# TP Integrador - Paradigma Orientado a Objetos 2025

## Integrantes

- Victoria Bello (Vibello)
- Bruno Morra Diaz (BrunoMorraDiaz)
- Lucas Gallard (LucasGallard)
- Ariel Slonimsqui (AriSlon)
- Valentino Lorenzo (valenlorenzo)
  
... etc

## Consignas

Este trabajo, a diferencia de los anteriores, tiene consignas abiertas con la intención de que tomen decisiones respecto a los predicados a desarrollar.

Pueden encontrar el enunciado del trabajo práctico para la entrega 1 [acá](https://docs.google.com/document/d/1c3WTDycU_fbHm5gJOCzUsR81yPqIqPHqh_y5DXFWNtc/edit?usp=sharing). Las siguientes entregas se linkearán desde ese mismo documento cuando avance la cursada, y avisaremos cuando estén disponibles por Discord.

Se espera que **desarrollen** la funcionalidad pedida en el archivo `tp.wlk`. También se espera que desarrollen **las pruebas** que permitan validar el comportamiento del programa para la primer entrega en `testsEntrega1.wtest`.

> Para las siguientes entregas, se espera que creen un nuevo archivo siguiendo la misma convención de nombres.

Y no olviden editar este `README` con los nombres de cada integrante :smile:

## Modalidad de trabajo 🥼

Para arrancar, cada integrante debería clonarse el repositorio ejecutando el comando `git clone urlParaClonarElRepo`, de modo que puedan trabajar tanto de forma sincrónica como asincrónica (ver más abajo).

Al igual que para los trabajos prácticos anteriores, se recomienda dar pasos chicos: implementar lo que se pide para un punto, y a la par probar lo desarrollado para validar que funciona correctamente.

Si tienen dudas, la idea es usar el canal privado de Discord que fue creado para su grupo. También pueden usar ese mismo canal para cualquier comunicación entre ustedes.

> 🔈 Para sesiones de trabajo sincrónicas, también encontraran en el server de Discord un canal de voz para su grupo, para facilitarles un punto de encuentro.


### Testeo ✔️

Para este trabajo **no se proveen pruebas automáticas** que verifiquen los resultados de los predicados a desarrollar en cada punto, para no comprometer la libertad para diseñar la solución. Como parte del trabajo, se espera que desarrollen las pruebas automáticas necesarias para cubrir los distintos escenarios pedidos.

> :warning: Recuerden no dejar las pruebas para el final! Lo mejor es implementarlas a la par del desarrollo de la funcionalidad.

Para correr los tests alcanza con ejecutar `wollok test` en la raíz del proyecto. Para más información ver: https://www.wollok.org/tour/tests/

Para probar el trabajo manualmente desde la consola (REPL), lo más fácil es hacerlo con la opción **Run in REPL** que aparece embebida en el editor de VSCode al abrir el archivo `tp.wlk`. Para más información ver: https://www.wollok.org/tour/console/

### Recomendaciones para trabajo grupal 👥

Si bien no hay una única forma para trabajar en grupo sobre una misma base de código, la recomendación es que se coordinen para arrancar trabajando de forma **sincrónica** y aprovechen la extensión **Live Share** del VSCode, de forma que puedan tomar decisiones conjuntas y avanzar a la par.

Para trabajo **asincrónico**, alcanza con que cada integrante tenga clonado el repositorio y **antes** de trabajar sobre un cambio, se asegure de tener su repo local con el **código actualizado** corriendo el comando `git pull` sobre la raíz del proyecto.

En la medida en la que avancen sobre el ejercicio, recuerden subir su solución a GitHub con los comandos:

```
git add .
git commit -m "Mensaje que explica los cambios"
git push
```

> :warning: Si falla `git push` por no tener algún cambio realizado por alguien más, ejecutar `git pull` para incorporar los cambios que falten, y luego volver a pushear para subir sus cambios.
>
> En el mejor de los escenarios (si no hay conflictos entre los cambios entrantes y los realizados localmente), git podrá integrar automáticamente los cambios sin requerir mergeos manuales.

Eviten empezar un cambio y dejarlo sin subir, de lo contrario es muy probable que se produzcan [**conflictos**](https://www.youtube.com/watch?v=sKcN7cWFniw&list=PL2xYJ49ov_ddydw7wvncxMBzB3wpqPV0u&index=7) con lo que haga la otra persona.

Siempre es mejor hacer commits chicos para cambios puntuales y pushear seguido, y más aún trabajando en equipo. Si necesitan ayuda con el uso de git, no duden en pedirla!

### Uso de LiveShare 🚀

Para trabajar con Live Share, una persona del equipo deberá:

- abrir el VSCode sobre la carpeta del proyecto
- crear una sesión compartida usando la extensión Live Share y compartirle el link para sumarse a esa sesión al resto (les va a pedir loguearse, para eso usan su id de GitHub y listo).

Esta extensión permite que todas las personas que se sumen a la sesión puedan editar al mismo tiempo el código del proyecto, como si fuera un google doc pero con todos los features del entorno de desarrollo que se armaron para Prolog.

> Una vez iniciada la sesión, aparecerá el menú Live Share a la izquierda del VSCode. Allí pueden encontrar opciones útiles, incluyendo compartir la terminal en modo editable para el resto del equipo en vez de ser sólo lectura.
>
> Para más información ver: https://code.visualstudio.com/learn/collaboration/live-share