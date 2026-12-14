# Clase 9 · Guía del estudiante y ejercicios

Auditoría, reproducibilidad y portafolio · Nube Intermedio · Semana 5. Hoy no aprendes una herramienta nueva: revisas que lo que ya construiste lo pueda arrancar y entender **otra persona**, y ensayas la defensa del miércoles. Todo corre en tu computador con **Docker Compose** y no necesitas cuenta de nube.

## Antes de empezar

### El problema de hoy

Llevas ocho clases construyendo: un contenedor, un pipeline, un despliegue con reversión, infraestructura como código, una red con borde y alertas. Todo funciona **en tu computador**. Ahora piensa en esto:

- Tu compañera descarga tu repositorio mañana a las 7 a. m. ¿Lo arranca siguiendo tu README, sin escribirte?
- Tu README dice «las pruebas pasan». ¿Con qué versión? ¿Con qué configuración? ¿Pasan siempre o pasaron una vez?
- El miércoles tienes 5 minutos para defender tu proyecto frente a 35 personas. ¿Qué muestras, y qué evidencia tienes de cada cosa que dices?

Hoy respondemos tres preguntas:

1. **¿Otra persona puede reconstruirlo?** Una **entrada limpia**: descargar el proyecto en una carpeta nueva y seguir el README al pie de la letra.
2. **¿Lo que dice el README está probado?** Seguir una afirmación hasta su prueba y revisar **versión, entrada y salida**.
3. **¿Qué defiendo el miércoles?** Una versión candidata, una corrección crítica incorporada y una defensa ensayada.

### La idea central: de la afirmación a la prueba

Cada frase de tu README o de tu defensa es una **afirmación**. Para que otra persona confíe en ella, tiene que poder seguirla hasta una **prueba** que pueda repetir:

```text
«Rechaza pedidos pequeños»  →  prueba M3 de verificar.sh  →  versión 0.4.0, PEDIDO_MINIMO=20000  →  422 «Pedido mínimo: 20000 pesos»
     afirmación                    la prueba                       versión y entrada                     salida
```

Si falta alguna de las piezas, la afirmación queda **sin prueba**. Y si la prueba corrió con otra versión u otra configuración, prueba otra cosa. Esto no es desconfianza: es lo que hace cualquier equipo antes de poner algo en producción o de recibir un sistema de otro equipo.

### Te llevas

- La experiencia de seguir dos README del mismo proyecto: uno que se detiene en el segundo paso y otro que llega a «5 de 5».
- Un defecto real encontrado al **repetir** una prueba, corregido y comprobado.
- Tu proyecto **auditado por otra persona** desde una entrada limpia, con un acta.
- Una **corrección crítica** incorporada, tu **versión candidata** marcada y tu **defensa ensayada** con preguntas.

**Cómo vamos a trabajar.** Primero lo hace el profesor, luego lo haces con él y después en tu proyecto, con otra persona revisándolo. Hoy no agregues funciones nuevas: la revisión prioriza defectos de **validación, acceso, reversión o documentación**. Si algo falla, copia en el chat el comando que escribiste y la primera línea que dice `Error`.

### Alistamiento (antes de la clase)

- [ ] Tienes la carpeta del curso actualizada: en `estudia-nube`, `git pull`. Debe aparecer `clases/clase-09`.
- [ ] Docker Desktop está abierto y `bash scripts/verificar-instalacion.sh` (desde `clases/clase-09`) termina con `Todo listo para la Clase 9.`
- [ ] Construiste la imagen del caso (tarda unos minutos la primera vez; mejor en casa):

```bash
cd estudia-nube/clases/clase-09/caso-mercado
cp .env.ejemplo .env
docker compose build
```

- [ ] Apagaste los laboratorios de clases anteriores: `docker ps` no debe mostrar nada usando el puerto 9000.
- [ ] Tu proyecto está **subido a GitHub**, con lo de la Clase 8 incluido (evidencia, runbook, `ADR-004`). Hoy otra persona lo va a descargar desde ahí: lo que no está en GitHub no existe para ella.
- [ ] Escribiste en un papel o en una nota **la afirmación de confiabilidad** que otra persona debería poder seguir hasta su prueba (la parte 6 de tu evidencia de la Clase 8).
- [ ] Si tu proyecto usa la nube o claves que no puedes compartir: guarda **muestras locales o registros** (salidas, capturas con fecha) para que quien te revise tenga algo que comprobar.
- [ ] Leíste **«Reproducibilidad en 10 minutos»** (justo abajo) y respondiste sus cuatro preguntas.
- [ ] Opcional: Platzi M1 a M5, solo lo que necesites retomar para tu proyecto, y M6 para consolidar tu runbook.

**No puedo usar Docker.** Usa **Codespaces** (la guía está en `docs/guia-codespaces.md`). Si tampoco funciona, haz la clase con las **salidas guardadas** en `ejercicios/salidas/`: son lo que mostró la terminal en un ensayo real de toda la clase. Cada ejercicio te dice cuál leer. Los ejercicios 3, 6 y 7 no necesitan Docker, y en el 4 puedes revisar un proyecto leyendo y declarando el alcance.

### Reproducibilidad en 10 minutos (léelo antes de la clase)

Seis ideas. Al final hay cuatro preguntas.

**1 · «En mi computador funciona» no es una prueba**

Tu computador tiene cosas que el repositorio no tiene: tu `.env`, imágenes que ya construiste, una base de datos con datos de prueba, una variable que exportaste hace dos semanas y olvidaste. Una **entrada limpia** es una carpeta nueva donde solo llega lo que está en Git. Si el proyecto arranca ahí siguiendo el README, es **reproducible**.

**2 · El README es una receta, y se prueba cocinándola**

Un README útil responde, en orden: qué necesito instalar (con versión), qué comandos escribo (copiables, desde qué carpeta), qué debo ver si salió bien, y qué hago si algo falla. Las rutas personales (`/Users/laura/...`, `C:\Users\...`) y los pasos que «todo el mundo sabe» son las fallas más comunes.

**3 · Versión, entrada y salida**

Una prueba solo dice algo si sabes **qué versión** corrió (commit, etiqueta o imagen), **qué le diste** (configuración, datos) y **qué devolvió**. «Las pruebas pasan (ver captura)» no tiene ninguna de las tres.

**4 · Una prueba que pasa una vez no prueba mucho**

Algunos defectos aparecen a veces: cuando la petición cae en otro proceso, cuando hay dos usuarios al tiempo, cuando el contenedor se reinicia. Repetir la prueba diez veces es barato y encuentra cosas.

**5 · Declarar el alcance es parte de la evidencia**

No siempre puedes comprobarlo todo: no tienes acceso a la nube de tu compañero, o una prueba tarda una hora. Eso está bien si lo **escribes**: «revisé los registros guardados del 8 de diciembre, no ejecuté el despliegue». Una limitación dicha por ti es una decisión. Descubierta por otro, es un problema.

**6 · Defender es mostrar evidencia, no enumerar herramientas**

«Usamos Docker, GitHub Actions, Terraform y Prometheus» no le dice nada a nadie. «Cuando una copia se cae, los ciudadanos no ven errores: aquí está el tráfico de ese momento, 162 radicaciones bien y ningún 5xx» sí. Una defensa breve tiene cinco partes: **necesidad, flujo, falla y recuperación, una limitación y una decisión sobre recursos**.

**Comprueba que entendiste** (las respuestas están al final de la guía)

1. Tu README dice `docker compose up` y tu compañero recibe `env file .env not found`. En tu computador funciona. ¿Qué pasó?
2. «Probamos la reversión y funciona», dice un equipo. ¿Qué tres datos le pedirías?
3. Una prueba pasó 7 de 10 veces. ¿El proyecto está bien, mal o no se sabe? ¿Qué harías?
4. No puedes ejecutar el proyecto de tu compañera porque usa su cuenta de AWS. ¿Tu auditoría queda vacía?

### Las 9 palabras de hoy

| Palabra | Qué significa | En el caso de hoy |
| --- | --- | --- |
| Reproducible | Otra persona obtiene el mismo resultado siguiendo los mismos pasos | Arrancar Mercado Raíces con el README B y llegar a «5 de 5» |
| Entrada limpia | Una copia recién descargada, sin nada de tu computador | `bash scripts/entrada-limpia.sh` |
| Auditoría | Revisar un sistema contra una lista acordada y dejar evidencia de lo revisado | `lista-de-chequeo.md` y el acta |
| Afirmación de confiabilidad | Una frase sobre cómo se comporta el sistema, sobre todo ante fallas | «Rechaza pedidos pequeños», «vuelve sola si se cae» |
| Evidencia | Lo que muestra que una afirmación es cierta: un comando que se repite o una salida con fecha | `ejercicios/salidas/04-version-b.txt` |
| Alcance | Lo que la revisión cubre y lo que no, dicho de antemano | «Sin acceso a la nube: se revisan las salidas guardadas» |
| Versión candidata | La versión exacta que vas a defender: un commit marcado con una etiqueta y su imagen | `v0.4.0-candidata` + `mercado-raices:0.4.0` |
| Prueba intermitente | Una prueba que a veces pasa y a veces no, con el mismo código | M5 con dos procesos: 7 de 10 |
| Portafolio | El documento que cuenta tu proyecto con evidencia; el guion de tu defensa | `docs/portafolio.md` |

### Los comandos de hoy

Todos se escriben desde `clases/clase-09` (los de `docker compose`, `verificar.sh` y `repetir.sh`, desde `clases/clase-09/caso-mercado`).

| Comando | Qué hace | ¿Cambia algo? |
| --- | --- | --- |
| `bash scripts/entrada-limpia.sh` | Descarga el curso en una carpeta nueva y dice qué versión es y qué no llegó | Crea `entrada-limpia/` |
| `bash scripts/entrada-limpia.sh URL [RAMA]` | Lo mismo con el repositorio de otra persona | Crea `entrada-limpia/` |
| `bash scripts/auditar.sh CARPETA [README]` | Revisa los archivos contra la lista de chequeo. **No arranca nada** | No |
| `cp .env.ejemplo .env` | Crea la configuración local (no se sube a Git) | **Sí** |
| `docker compose up -d --build --wait` | Construye y enciende el caso, y espera a que esté sano | **Sí** |
| `bash verificar.sh` | Las cinco pruebas de aceptación de Mercado Raíces | Crea pedidos de prueba |
| `bash repetir.sh 10` | Repite `verificar.sh` diez veces y cuenta cuántas pasan completas | Crea pedidos de prueba |
| `docker compose exec mercado printenv PEDIDO_MINIMO` | Muestra la configuración que **de verdad** está corriendo | No |
| `git tag -a v0.4.0-candidata -m "..."` | Marca la versión que vas a defender | **Sí** (en tu repositorio) |
| `docker compose down` | Apaga el caso | **Sí** |

### El laboratorio

Está en `clases/clase-09` del repositorio del curso, github.com/dlemusg/Estud-IA-Nube-Int. Es un caso inventado: no uses datos personales reales.

| Carpeta | Qué tiene |
| --- | --- |
| `lista-de-chequeo.md` | Los nueve puntos de la auditoría: arranque, imagen, CI, IaC, configuración, secretos, pruebas, reversión y telemetría |
| `caso-mercado/` | Mercado Raíces (el proyecto de práctica de la Clase 1) empaquetado con Compose y **dos README**: la versión A y la versión B |
| `scripts/` | Entrada limpia, revisión estática (`auditar.sh`) y el ensayo completo |
| `ejercicios/` | Las afirmaciones de Villa Nube, la propuesta de la IA y las **salidas guardadas** |
| `plantillas/` | El acta de auditoría, el portafolio y la pauta del ensayo de defensa |
| `ejemplos/` | Un portafolio resuelto de Mercado Raíces |

## Ejercicio 1 · ¿Lo podría arrancar otra persona?

*En parejas · apertura · 10 minutos.*

**Qué vas a aprender:** a notar todo lo que tu proyecto necesita y que no está escrito en ningún lado.

**Paso 1.** Abre el README de tu proyecto en GitHub (no en tu computador). Léelo como si nunca hubieras visto el proyecto. ¿Cuál es el primer paso donde tendrías que adivinar algo? ______________________

**Paso 2.** Escribe tres cosas que tu computador tiene y que alguien que descarga tu repositorio **no** tendría. Piensa en archivos, variables, imágenes, cuentas y datos. ______________________

**Paso 3.** Cuéntale a tu pareja la afirmación de confiabilidad que trajiste. Tu pareja pregunta: «¿cómo lo compruebo yo, sin ti?». ¿Tienes respuesta? ______________________

**Para entender.** Casi todos los proyectos tienen algo en el paso 2: el `.env`, una imagen construida a mano, una variable exportada, un dato cargado. No es un error grave tenerlo; el error es que **no esté escrito**. Hoy lo vas a encontrar en el caso de la clase y en tu proyecto.

## Ejercicio 2 · Sigue conmigo: una entrada limpia

*Individual, al mismo tiempo que el profesor · 25 minutos.* Marca la casilla cuando veas el resultado.

**Qué vas a aprender:** a descargar un proyecto como lo haría otra persona, a seguir un README al pie de la letra y a distinguir lo que **comprobaste** de lo que solo **leíste**.

**Paso 1 · La entrada limpia**

```bash
cd estudia-nube/clases/clase-09
bash scripts/entrada-limpia.sh
```

```text
== Entrada limpia de (curso) ==
  Carpeta:  (curso)/clases/clase-09/entrada-limpia/curso
  Versión:  720ea60 · 2026-12-13 15:04 · Clase 9: laboratorio de auditoría
  Rama:     clase-09
  Etiqueta: (ninguna: anota el commit de arriba como la versión revisada)
  Revisado: 2026-12-13 15:08 UTC

== Lo que NO llegó (porque no está en Git) ==
  ✘ clases/clase-09/caso-mercado/compose.yaml pide .env y no existe en la copia limpia
```

(Verás también avisos de laboratorios de clases anteriores que piden un `.env`. Hoy solo nos importa el de `clase-09`.)

- [ ] Anotaste el **commit**: es la versión que estás revisando.
- [ ] Ves que el `.env` del caso **no llegó**. En tu carpeta de trabajo sí existe (lo creaste en el alistamiento). Esa es la diferencia entre tu computador y el de otra persona.

**Predice antes de ver.** El README versión A dice `docker compose up -d --build`. ¿Qué va a pasar en la copia limpia? ______________________

**Paso 2 · Sigue el README versión A al pie de la letra**

```bash
cd entrada-limpia/curso/clases/clase-09/caso-mercado
cat README-version-a.md
cd /Users/laura/Documents/nube/mercado
docker compose up -d --build
```

```text
bash: cd: /Users/laura/Documents/nube/mercado: No such file or directory

env file (copia limpia)/clases/clase-09/caso-mercado/.env not found: stat ...: no such file or directory
```

- [ ] La ruta es del computador de quien escribió el README: en el tuyo no existe.
- [ ] Compose se detiene antes de construir nada, porque falta el `.env`.

**Para entender.** El autor de la versión A no mintió: en **su** computador funciona, porque tiene la carpeta `/Users/laura/...` y un `.env` que creó hace semanas. El README describe su computador, no el proyecto. Fíjate que el error dice exactamente qué falta; un buen auditor anota ese mensaje en el acta tal como salió.

**Paso 3 · La revisión estática**

```bash
cd ../../../..          # vuelves a clases/clase-09
bash scripts/auditar.sh caso-mercado caso-mercado/README-version-a.md
```

```text
== 1 · Arranque ==
  ✘ el README usa rutas de un computador personal:
      línea 12:cd /Users/laura/Documents/nube/mercado
  ✘ el README no dice qué versión describe
== 5 · Configuración y secretos ==
  ✔ hay un .env de ejemplo
  ✘ Compose necesita .env y el README no dice cómo crearlo
== 6 · Pruebas ==
  ✘ el README cita una captura en vez de un comando que otra persona pueda repetir
== 7 · Reversión ==
  ✘ el README no dice cómo volver atrás
== Afirmaciones para seguir hasta su prueba ==
  ? línea 6:... Está lista para producción, es confiable y
  ? línea 24:Volvemos a la versión anterior en menos de un minuto, sin perder ningún pedido.
  ? línea 28:La API está monitoreada 24/7.
== Resumen ==
  ✔ 12   ✘ 5   ? 4
```

- [ ] Cuentas cinco ✘ y tres afirmaciones para seguir.

**Para entender · lo que `auditar.sh` no hace.** Solo **lee archivos**. Un ✔ suyo dice que algo está escrito, no que funciona: «hay un Dockerfile» no prueba que la imagen se construya. Por eso la lista de chequeo tiene dos columnas distintas, **comprobado** y **solo leído**.

**Paso 4 · Sigue el README versión B al pie de la letra**

```bash
cd entrada-limpia/curso/clases/clase-09/caso-mercado
cat README-version-b.md
cp .env.ejemplo .env
docker compose up -d --build --wait
docker compose ps
bash verificar.sh
```

```text
SERVICE   IMAGE                  STATUS                   PORTS
mercado   mercado-raices:0.4.0   Up 5 seconds (healthy)   0.0.0.0:9000->8080/tcp

Probando http://localhost:9000
  ✔ M1 · /salud responde (200)
  ✔ M2 · el catálogo trae Papa criolla (sí)
  ✔ M3 · un pedido pequeño se rechaza (422)
      mensaje: Pedido mínimo: 20000 pesos
  ✔ M4 · un pedido válido se crea (201)
  ✔ M5 · el pedido creado se puede consultar (200)
Resultado: 5 de 5 pruebas pasan.
```

- [ ] Llegaste a «5 de 5» sin preguntarle nada a nadie.
- [ ] La salida es **igual** a la que el README B dice que debes ver.

**Paso 5 · Compara los dos README**

Abre los dos lado a lado. El código es el mismo. Anota tres diferencias que hacen que B se pueda reconstruir: ______________________

**Piensa como arquitecto.** El README B tiene una tabla «Lo que está comprobado y lo que no», y en ella dice que los pedidos **se pierden** al reiniciar y que la reversión **no está comprobada**. ¿Eso lo hace peor o mejor que el A, que dice «sin perder ningún pedido»? ¿A cuál le confiarías la cooperativa?

> **Sin Docker:** lee `01-entrada-limpia.txt`, `02-version-a-falla.txt`, `03-auditar-version-a.txt`, `03-auditar-version-b.txt` y `04-version-b.txt`.

Cuando termines: `docker compose down` y vuelve a `clases/clase-09`.

## Ejercicio 3 · De la afirmación a la prueba

*Primero el profesor (microtaller, 8 minutos), después en parejas (12 minutos).*

**Qué vas a aprender:** a seguir una afirmación hasta su prueba revisando versión, entrada y salida, y a reconocer cuando una prueba describe una configuración distinta de la que se ejecutó.

**Paso 1 · Lo que muestra el profesor: la misma versión, dos configuraciones**

Con el mismo commit y la misma imagen, el profesor cambia solo el `.env` (`PEDIDO_MINIMO=0`, como lo tenía alguien en su computador para probar rápido) y repite las pruebas:

```text
$ docker compose exec -T mercado printenv PEDIDO_MINIMO
0
$ bash verificar.sh
  ✔ M1 · /salud responde (200)
  ✔ M2 · el catálogo trae Papa criolla (sí)
  ✘ M3 · un pedido pequeño se rechaza: esperaba 422 y llegó 201
  ✔ M4 · un pedido válido se crea (201)
  ✔ M5 · el pedido creado se puede consultar (200)
Resultado: 1 prueba(s) fallan.
```

**Para entender.** Si esa persona hubiera escrito en su README «los pedidos pequeños se rechazan» habría estado describiendo una configuración **distinta** de la que ejecutó. ¿Cómo lo reconoces? Preguntándole al sistema que corre, no al README: `printenv`, la versión que responde `/salud`, el modo que imprime el script del WAF. Si la evidencia no dice con qué configuración corrió, anótalo como duda.

> **Sin Docker:** lee `05-configuracion-distinta.txt`.

**Paso 2 · En parejas: cuatro afirmaciones de Villa Nube**

Abre `ejercicios/afirmaciones/README.md`. Tiene cuatro frases que podrían estar en la defensa de Villa Nube y el archivo donde buscar cada una, todos de clases anteriores. Para cada una llena:

| | Prueba | Versión, entrada y salida | ¿Misma configuración? | Veredicto | Frase honesta |
|---|---|---|---|---|---|
| A · copia caída sin errores | | | | | |
| B · reversión en menos de un minuto sin perder datos | | | | | |
| C · el WAF bloquea inyección SQL | | | | | |
| D · monitoreada 24/7 con trazas | | | | | |

Los veredictos posibles son: **respaldada**, **respaldada con un alcance menor**, **sin prueba** y **contradicha**.

**Predice antes de ver.** ¿Cuál crees que sale peor librada? ______________________

**Piensa como arquitecto.** La frase B tiene dos partes, «menos de un minuto» y «sin perder datos». Una evidencia puede respaldar una parte y contradecir otra. ¿Cómo escribirías el veredicto para que nadie lo lea como «todo mal»?

Las respuestas están al final del archivo de afirmaciones, dentro de un bloque plegado.

## Ejercicio 4 · Auditoría cruzada desde una entrada limpia

*En parejas, cada quien revisa el proyecto del otro · 45 minutos.*

**Qué vas a aprender:** a revisar un proyecto ajeno con una lista acordada, a respetar su alcance y a escribir lo que comprobaste sin ayuda.

**Antes de empezar (5 minutos).** Acuerden el **alcance**: qué se va a revisar, qué necesita acceso que no se puede compartir (una cuenta de nube, una clave) y qué muestra o registro se revisa en su lugar. Escríbanlo arriba del acta. **El autor no toca el teclado del revisor.**

**Paso 1 · Entrada limpia del proyecto de tu pareja (10 minutos)**

```bash
cd estudia-nube/clases/clase-09
bash scripts/entrada-limpia.sh https://github.com/USUARIO/REPOSITORIO
```

Si el proyecto está dentro de una carpeta del repositorio, agrega `SOLO=` con esa carpeta para que el aviso de `.env` se limite a ella:

```bash
SOLO=proyectos/mi-proyecto bash scripts/entrada-limpia.sh https://github.com/USUARIO/REPOSITORIO
```

Copia la plantilla del acta y empieza a llenarla:

```bash
cp plantillas/acta-de-auditoria.md entrada-limpia/acta-PARA-NOMBRE.md
```

Anota la versión y sigue el README **al pie de la letra**. Cada vez que tengas que adivinar o preguntar, anótalo en la tabla de la sección 1 del acta: eso es un hallazgo.

**Paso 2 · Lista de chequeo (15 minutos)**

Recorre los nueve puntos de `lista-de-chequeo.md`. Puedes apoyarte en la revisión estática:

```bash
bash scripts/auditar.sh entrada-limpia/REPOSITORIO
```

Pero recuerda: lo que `auditar.sh` marca con ✔ va en **solo leído**, a menos que tú lo hayas visto funcionar. En cada punto marca una sola casilla y escribe la evidencia.

**Paso 3 · Una afirmación hasta su prueba (10 minutos)**

Pídele a tu pareja su afirmación de confiabilidad (la que trajo escrita). Síguela hasta su prueba como en el ejercicio 3 y llena la sección 3 del acta con su veredicto.

**Paso 4 · Hallazgos y devolución (5 minutos)**

Ordena los hallazgos: primero los de **validación, acceso, reversión o documentación**; las funciones que faltan, al final. Marca uno como **crítico**: el que más le impediría a otra persona usar o confiar en el proyecto. Entrégale el acta a tu pareja (por el chat o como archivo); ella la sube a su repositorio como `docs/auditoria-clase-09.md`.

**Para entender · la mentoría de hoy.** Los problemas que más aparecen y qué hacer con cada uno:

| Encuentras | Qué sugerir |
|---|---|
| Rutas personales (`/Users/...`, `C:\Users\...`) | Rutas relativas a la carpeta del repositorio, o decir desde qué carpeta se escribe cada comando |
| Falta el `.env`, una imagen o un dato | Un `.env.ejemplo` y el paso que lo copia; si no se puede reconstruir algo, decir qué **sí** se reconstruye |
| La reversión omite los datos o la configuración | Volver a su prueba y **delimitar el alcance**: «revierte el código; los datos no» |
| El README describe algo que no se probó | Que la documentación diga solo el comportamiento comprobado, y lo demás como pendiente o limitación |
| No puedes ejecutar (nube, claves) | Revisar las salidas guardadas o los registros con fecha, y escribir en el acta que el alcance fue ese |

**Piensa como arquitecto.** Tu pareja te dice: «eso funciona, solo que hay que hacer un paso que no escribí». ¿Lo marcas como comprobado? ¿Por qué el acta distingue lo que pudiste comprobar **sin ayuda**?

> **Sin Docker:** haz los pasos 1, 3 y 4 leyendo, y marca todo en **solo leído** o **fuera de alcance**. Es una auditoría válida si el acta lo dice.

## Ejercicio 5 · Corrección crítica

*Primero el caso con el profesor (8 minutos), después en tu proyecto (12 minutos).*

**Qué vas a aprender:** que repetir una prueba encuentra defectos, que la corrección se comprueba repitiendo la misma prueba, y a decidir qué propuestas de última hora aceptar.

**Paso 1 · El caso: una prueba que pasa a veces**

Al preparar esta clase, el ensayo encontró algo: la prueba M5 («el pedido creado se puede consultar») a veces fallaba. El Dockerfile de Mercado Raíces arranca **dos procesos** de gunicorn y cada uno guarda sus pedidos en su propia memoria: si el pedido se crea en uno y la consulta cae en el otro, responde 404.

```bash
cd caso-mercado
docker compose -f compose.yaml -f fallas/dos-procesos.yaml up -d --wait
bash repetir.sh 10
```

```text
  vuelta  1: 5 de 5
  vuelta  2: falla → M5 · el pedido creado se puede consultar: esperaba 200 y llegó 404
  vuelta  3: 5 de 5
  vuelta  4: falla → M5 · el pedido creado se puede consultar: esperaba 200 y llegó 404
  vuelta  5: falla → M5 · el pedido creado se puede consultar: esperaba 200 y llegó 404
  vuelta  6: 5 de 5
  ...
Resultado: 7 de 10 vueltas pasan completas.
```

La corrección está en `compose.yaml` (`--workers 1`, con un comentario que explica por qué). Repite la **misma** prueba:

```bash
docker compose up -d --wait
bash repetir.sh 10
```

```text
Resultado: 10 de 10 vueltas pasan completas.
```

- [ ] Viste fallar M5 con dos procesos (tu número puede ser distinto de 7: es al azar).
- [ ] Con un proceso, 10 de 10.

**Para entender.** Fíjate en tres cosas. La prueba no estaba mal: **encontró** el defecto; borrarla habría escondido el problema. La corrección no agrega nada nuevo: quita una causa. Y el efecto se comprueba con la misma prueba de antes, no con una nueva. Ojo: un solo proceso arregla la consulta, pero los pedidos siguen en memoria. Eso se declara como limitación (ejercicio 6).

> **Sin Docker:** lee `08-repetir-prueba.txt`.

**Paso 2 · La propuesta de la IA**

Abre `ejercicios/ia/propuesta-de-la-ia.md`: un asistente propuso seis «mejoras de última hora» para la defensa. Decide **aceptar**, **ajustar** o **rechazar** cada una y escribe cómo comprobarías su efecto.

**Paso 3 · Tu corrección crítica**

Toma el hallazgo crítico de tu acta. Corrígelo, **repite la prueba que lo mostró** y anota el resultado en la sección 6 del acta. Si la corrección no cabe hoy, escribe el alcance: qué sí funciona y qué queda como limitación. Si usaste una herramienta de IA para la corrección, anota en tu portafolio qué sugerencia incorporaste y cómo comprobaste su efecto.

**Piensa como arquitecto.** Un compañero te dice: «la prueba falla 1 de cada 20 veces, eso es casi nada». ¿Para Mercado Raíces es casi nada? ¿Qué le dirías a la tienda cuyo pedido «desapareció»?

## Ejercicio 6 · Ensayo de defensa

*Grupos de tres · 30 minutos (10 por persona).*

**Qué vas a aprender:** a contar tu proyecto en cinco minutos con evidencia, y a responder una pregunta técnica y una de uso mostrando, no prometiendo.

**Paso 1 · Mira el ejemplo (antes de empezar).** Abre `ejemplos/portafolio-mercado-raices.md`. Fíjate en cómo cuenta la falla y su recuperación, y en que la limitación la dice el propio equipo con su evidencia:

```text
$ curl -s localhost:9000/pedidos/48866b18      (antes del reinicio: 200)
$ docker compose restart mercado
$ curl -s localhost:9000/pedidos/48866b18
{"error":"Pedido no encontrado"}
$ curl -s -o /dev/null -w '%{http_code}\n' localhost:9000/salud
200
```

> **Sin Docker:** esa salida es `06-reinicio-pierde-pedidos.txt`.

**Paso 2 · Ensaya.** Abre `plantillas/ensayo-de-defensa.md`. Rotan los papeles: **autor**, **revisor** (hace una pregunta técnica y una de uso) y **observador** (llena la tabla y cuida el tiempo).

Tu defensa tiene cinco partes: **necesidad, flujo, falla y recuperación, una limitación y una decisión sobre recursos**. Cinco minutos. Responde las preguntas mostrando un archivo, una salida o un comando.

**Paso 3 · Mejora una cosa.** Con la devolución del observador, cambia **una** cosa de tu defensa o de tu README, y si tocaste el proyecto, repite la prueba afectada.

**Para entender.** El miércoles las preguntas van a ser sobre un **cambio defectuoso**, la **reversión** y la **observación**. Si hoy te preguntan «¿cómo vuelves atrás?» y la respuesta es «no lo he probado», esa es tu limitación: dila tú primero, con lo que sí probaste.

## Ejercicio 7 · Portafolio y plan para el miércoles

*Individual o en equipo · 10 minutos.*

**Qué vas a aprender:** a identificar la versión exacta que vas a defender y a cerrar con un plan realista.

**Paso 1 · Marca tu versión candidata.** Es la que incluye la corrección de hoy:

```bash
git add -A
git commit -m "Versión candidata para la defensa"
git tag -a v1.0.0-candidata -m "Versión para la defensa"
git push --follow-tags
```

En el caso de la clase se ve así (`09-version-candidata.txt`):

```text
$ git log -1 --format='commit %h · %ad · %s'
commit 720ea60 · 2026-12-13 15:04 · Clase 9: laboratorio de auditoría
$ docker image inspect mercado-raices:0.4.0 --format 'imagen {{slice .Id 7 19}} · creada {{slice .Created 0 16}}'
imagen 1504d714f585 · creada 2026-12-13T15:05
```

**Paso 2 · Llena tu portafolio.** Copia `plantillas/portafolio.md` en tu proyecto como `docs/portafolio.md` y llénalo. Lo más importante hoy es la parte 9:

- **Pendiente final viable:** uno solo y pequeño. No agregues entregas extensas.
- **Plan B técnico:** si el miércoles algo no arranca en vivo, ¿qué muestras? (salidas guardadas, un video corto, capturas con fecha). Tiene que conservar **tu** evidencia, aunque trabajes en equipo.
- **Quién muestra qué:** en equipos, cada persona explica una parte y recibe preguntas.

## Ejercicio 8 · Exit ticket y preparación para la Clase 10

*Individual · 5 minutos.*

Responde en el chat o en el formulario:

1. La versión que vas a defender (etiqueta o commit): ______________________
2. La corrección crítica que incorporaste hoy y la prueba que repetiste: ______________________
3. Una cosa que tu revisor **no** pudo comprobar sin ayuda: ______________________
4. Tu plan B si algo no arranca el miércoles: ______________________

**Antes de la Clase 10 (miércoles):**

- [ ] `docs/auditoria-clase-09.md` (el acta que te dio tu revisor) está en tu repositorio.
- [ ] `docs/portafolio.md` lleno, con evidencias que dicen versión y fecha.
- [ ] La versión candidata marcada con una etiqueta y subida a GitHub.
- [ ] Ensayaste la defensa una vez más, con reloj: 5 minutos.
- [ ] Tu plan B está listo y lo probaste (abre las salidas guardadas o el video desde otro computador).
- [ ] Opcional: Platzi M6, para consolidar tu runbook.

## Comandos, problemas frecuentes y retos

### Problemas frecuentes

| Síntoma | Causa probable | Qué hacer |
| --- | --- | --- |
| `env file ... .env not found` | No copiaste el `.env` en esa carpeta | `cp .env.ejemplo .env` (en la copia limpia también) |
| `port is already allocated` | Otro laboratorio usa el 9000 | `docker ps` y apágalo, o cambia `PUERTO_PUBLICO` en `.env` |
| `entrada-limpia.sh` dice `Repository not found` | El repositorio es privado o la dirección está mal | Pídele a tu pareja que lo haga público por hoy, o que te agregue como colaborador; si no se puede, declara el alcance |
| `auditar.sh` marca ✘ en algo que sí existe | Busca nombres comunes; tu proyecto usa otros | Revísalo a mano y anota en el acta por qué es ✔ |
| `repetir.sh` da 10 de 10 con `dos-procesos.yaml` | Mala suerte (o buena): es al azar | Repite con `bash repetir.sh 20` |
| El proyecto de tu pareja necesita su cuenta de nube | El acceso no se comparte | Revisa sus salidas o registros con fecha y escribe ese alcance |

### Retos (si terminas antes)

1. **Haz fallar la versión B.** Busca un computador o una configuración donde el README B no funcione (otro puerto ocupado, Windows sin Git Bash, otra versión de Docker). Agrega la fila a su tabla de «Si algo falla».
2. **Agrega una prueba de reversión al caso.** Construye una imagen `mercado-raices:0.5.0` con un cambio (por ejemplo, otro pedido mínimo en el código), despliégala, vuelve a `0.4.0` y escribe qué se revirtió y qué no.
3. **Un punto más para `auditar.sh`.** Agrega una revisión que te habría servido hoy en tu proyecto. Pruébala con las dos versiones del README.

### Respuestas de «Reproducibilidad en 10 minutos»

1. En tu computador existe un `.env` que creaste hace tiempo y que Git ignora. En la copia de tu compañero no llegó. Falta un `.env.ejemplo` y el paso `cp .env.ejemplo .env` en el README.
2. Qué **versión** se desplegó y a cuál se volvió, con qué **configuración y datos** (¿la versión nueva cambió la base de datos?) y qué **salida** mostró que funcionó (y cuánto tardó, si lo afirman).
3. No se sabe hasta encontrar la causa, pero **no** está bien: con el mismo código, 3 de cada 10 veces algo falla. Mira qué prueba falla y por qué, corrige la causa y repite la misma prueba.
4. No. Revisas lo que sí puedes: el README, el código, las salidas guardadas o los registros con fecha. Y escribes el alcance: «sin acceso a la cuenta; revisé los registros del día X». Eso también es evidencia.

> Material de apoyo generado con asistencia de IA y revisado por el profesor del curso.
