# Spec 001 — Registro, perfil y personalización (app)

## Contexto y objetivo
La primera experiencia de MoneyMap tiene que ser corta y confiable: crear la cuenta en menos de un minuto, con nombre y apellido, o con Google o Apple sin reescribir datos. Después el usuario completa su perfil cuando quiera y personaliza la app (tema, color de acento, modo privado e inicio de semana), y esa personalización lo acompaña en cualquier dispositivo. Esta spec cubre las pantallas de bienvenida, registro, completar perfil, perfil y personalización. Corresponde a FTR-001, FTR-024 y FTR-025 y a la sección 6.1 del PRD 1.4; la API está en la spec 001 del backend.

## Usuarios / actores
- Persona nueva, en iOS, Android o web.
- Usuario registrado que edita su perfil o su personalización.
- Google y Apple como proveedores de inicio de sesión.

## Historias de usuario
- H1: Como persona nueva quiero crear mi cuenta con correo y contraseña dando mi nombre y apellido para empezar a usar MoneyMap.
- H1b: Como persona nueva quiero confirmar que el correo es mío con un link, para no crear la cuenta con un correo mal escrito.
- H2: Como persona nueva quiero registrarme con Google o Apple y solo confirmar mis datos.
- H3: Como usuario quiero que la app me salude por el nombre que yo elija y poder completar mi perfil más tarde.
- H4: Como usuario quiero elegir tema claro u oscuro, un color de acento y el día en que empieza mi semana.
- H5: Como usuario quiero un modo privado para que nadie vea mis montos cuando abro la app en público.

## Requisitos funcionales (criterios de aceptación en EARS)
- RF-1: CUANDO alguien abre la app sin sesión, EL SISTEMA muestra la bienvenida con "Continuar con Google", "Continuar con Apple", "Crear cuenta con correo" e "Iniciar sesión".
- ✅ RF-2: CUANDO el usuario elige "Crear cuenta", EL SISTEMA pide solo el correo ("Tu correo", mockup 02) y, al tocar "Enviar link", pide a la API que envíe el link de verificación.
- ✅ RF-2a: SI el correo está incompleto, ENTONCES EL SISTEMA muestra "Revisa el correo, falta algo" junto al campo y mantiene deshabilitado "Enviar link" (mockup 02b).
- ✅ RF-2b: CUANDO la API envía el link, EL SISTEMA muestra "Revisa tu correo" con el correo, cuántos minutos le quedan al link, "Ya verifiqué · Continuar", "Reenviar link" y "Cambiar correo" (mockup 03).
- ✅ RF-2c: CUANDO el usuario toca "Reenviar link", EL SISTEMA pide un link nuevo, avisa "Link reenviado" y deshabilita el botón con la cuenta regresiva ("Reenviar en 0:59") hasta que la API lo permita (mockup 03b).
- ✅ RF-2d: CUANDO el usuario toca "Ya verifiqué · Continuar" y la API responde `pending`, EL SISTEMA muestra "Aún no lo vemos" (03c); SI responde `expired`, ENTONCES muestra "El link expiró" con "Enviar nuevo link" (03d). Al volver a la app desde el correo, pregunta sola, sin mostrar "Aún no lo vemos".
- ✅ RF-2e: CUANDO la API responde `verified`, EL SISTEMA muestra "Correo verificado" con "Continuar" (03e).
- ✅ RF-2f: CUANDO el usuario continúa, EL SISTEMA muestra "Tus datos" con el correo verificado, nombre, apellido, contraseña con su fuerza en cuatro niveles, confirmar contraseña y la casilla "Acepto los Términos y la Privacidad" con enlace a ambos (mockup 04).
- ✅ RF-3: MIENTRAS falte un campo obligatorio, las contraseñas no coincidan o la casilla de términos no esté marcada, EL SISTEMA mantiene deshabilitado el botón "Crear cuenta" e indica qué falta junto al campo.
- ~~RF-4: SI la fecha de nacimiento da menos de 18 años, ENTONCES EL SISTEMA muestra "MoneyMap es solo para mayores de 18 años" y no envía el registro.~~ Quitado (2026-10-16): ya no se pide la fecha de nacimiento ni hay regla de 18 años.
- ✅ RF-5: CUANDO el registro responde 201, EL SISTEMA guarda los tokens en flutter_secure_storage, aplica las preferencias recibidas y abre el onboarding en el paso de moneda principal.
- ✅ RF-6: SI la API responde `email_taken` al pedir el link o al registrarse, ENTONCES EL SISTEMA muestra "Este correo ya tiene una cuenta" con "Entrar", que abre el inicio de sesión con ese correo (mockup 02c, sin el nombre de la cuenta).
- RF-7: CUANDO el inicio de sesión con Google o Apple devuelve `registration_required`, EL SISTEMA muestra "Completa tu perfil" con el nombre, el apellido y el correo del proveedor ya escritos y editables, más la casilla de términos, y aplica RF-3.
- RF-8: SI el proveedor no entregó el correo, ENTONCES EL SISTEMA lo pide en "Completa tu perfil".
- RF-9: CUANDO el usuario cancela el inicio de sesión del proveedor, EL SISTEMA vuelve a la bienvenida sin mostrar un error.
- RF-10: EL SISTEMA saluda al usuario con su `display_name` ("Hola, Majo") en la pantalla de inicio.
- RF-11: CUANDO el usuario abre Ajustes → Perfil, EL SISTEMA muestra foto, nombre, apellido, cómo quiere que lo llame la app, correo (solo lectura), teléfono con selector de país, país, ciudad y ocupación (estudiante, empleado, independiente, emprendedor, sin empleo, jubilado u otra), y guarda solo lo que cambió.
- RF-12: CUANDO el usuario elige una foto, EL SISTEMA la recorta en cuadrado, la reduce a 512 × 512 px, la sube con la URL firmada que da la API y luego guarda su ruta en el perfil; MIENTRAS sube, muestra el progreso y deja cancelar.
- RF-13: CUANDO el usuario cambia el tema (del teléfono, claro u oscuro) o el color de acento en Ajustes → Personalización, EL SISTEMA lo aplica al instante y lo guarda en la API.
- RF-14: SI guardar una preferencia falla, ENTONCES EL SISTEMA vuelve al valor anterior y muestra "No pudimos guardar el cambio. Intenta de nuevo".
- RF-15: MIENTRAS el modo privado está activo, EL SISTEMA abre la app con todos los montos reemplazados por "•••" en Map, cuentas, historial y metas, hasta que el usuario toca el ícono del ojo; al volver a abrir la app, los oculta otra vez.
- RF-16: CUANDO el usuario elige el día de inicio de semana, EL SISTEMA lo usa en los calendarios y en los resúmenes semanales.
- RF-17: CUANDO el usuario inicia sesión en otro dispositivo, EL SISTEMA descarga y aplica su tema, color de acento, modo privado e inicio de semana antes de mostrar la pantalla de inicio.
- RF-18: CUANDO el token de acceso vence, EL SISTEMA lo renueva con el refresh token sin interrumpir al usuario; SI la renovación falla por red, timeout o un 5xx, conserva la sesión y muestra un error de conexión; SI el refresh token es inválido, venció o fue reusado, ENTONCES cierra la sesión y vuelve a la bienvenida.
- RF-19: CUANDO el usuario elige el idioma de la app (Sistema, Español, English o Português) en Ajustes → Personalización, EL SISTEMA lo aplica al instante y lo guarda en el teléfono; con "Sistema" sigue el idioma del dispositivo y, si el dispositivo no habla ninguno de los disponibles, usa español.

## Requisitos no funcionales
- Plataformas: iOS, Android y web responsive con la misma cuenta (Android 8.0 o superior e iOS 15 o superior).
- Velocidad: el formulario de registro abre en menos de 1 s y el registro completo, desde la bienvenida, toma menos de 1 minuto.
- Autocompletado del sistema: `AutofillHints` de nombre, apellido, correo y contraseña nueva; teclado de correo y de teléfono donde corresponde.
- Accesibilidad: etiquetas para lector de pantalla en todos los campos y botones, texto escalable hasta 200 % sin cortes y contraste AA con cualquier color de acento (si el color elegido no llega, la app usa una variante más oscura o más clara).
- Seguridad: tokens solo en flutter_secure_storage; la contraseña nunca se registra en logs ni en analítica.
- Idioma: español (es-BO) como idioma base de los ARB; la app se ofrece también en English y Português, y la opción "Sistema" sigue el idioma del teléfono.

## Casos límite
- Doble toque en "Crear cuenta": el botón se deshabilita mientras espera la respuesta.
- El link se abre en el navegador del teléfono, no en la app: la app pregunta el estado al tocar "Ya verifiqué" y al volver a primer plano.
- La verificación vence mientras llena "Tus datos" (30 minutos): vuelve a "El link expiró".
- La API ya no tiene la verificación: vuelve al correo con "Vuelve a verificar tu correo".
- Sin conexión al enviar: se muestra "Sin conexión" y los datos escritos se conservan.
- Nombres compuestos, con tildes, ñ o apóstrofo; espacios de más se limpian al guardar.
- El tema "del teléfono" cambia mientras la app está abierta: la app cambia con él.
- Un color de acento claro en tema claro: se ajusta para mantener el contraste.
- El usuario sale de la app en mitad de la subida de la foto: al volver, la foto anterior sigue en su lugar.

## Fuera de alcance
- Verificación del teléfono y segundo factor.
- Temas personalizados (FTR-027).
- Recuperar la contraseña y cambiar el correo: van en su propia spec.
- El onboarding después del registro: tiene su propia spec.

## Criterios de finalización
- Cada RF con al menos un test de widget o de integración en verde.
- Flujo de Maestro "registro con correo → onboarding" en verde en iOS y Android.
- Capturas de referencia (golden) de registro, perfil y personalización en tema claro y oscuro.
- Demostración manual: registro con correo, registro con Google, cambio de tema y color reflejado en un segundo dispositivo y modo privado al reabrir la app.

## Estado de implementación (rama feat/MM-17-registro-del-mockup)
- ✅ RF-2 a RF-2f: el registro sigue los mockups 02 a 04 (canvas enlazado en AGENTS.md): primero el correo, después el link y al final "Tus datos". La API es la de la spec 001 del backend, RF-22 a RF-26.
- ✅ RF-3, RF-4 y RF-6 en "Tus datos" y en el paso del correo.
- ✅ RF-5: guarda los tokens en flutter_secure_storage, aplica las preferencias y abre el onboarding de la spec 007, que empieza en el país y sigue con la moneda principal (MM-81).
- Recorrido completo registro → verificación → "Tus datos" → onboarding → Map: `test/app/sign_up_journey_test.dart` (con los fakes y en modo demo) y el flujo de Maestro `.maestro/sign_up_to_map.yaml` (MM-81).
- Casos límite cubiertos: doble toque, sin conexión (conserva los datos), nombres con tildes y espacios de más, link no abierto, link vencido, verificación vencida al registrarse y verificación que ya no existe.
- Pendiente: RF-1 y RF-7 a RF-17 (Google y Apple, perfil y personalización) y capturas golden.

## Estado de implementación (MM-112 · Ajustes y perfil)
- ✅ RF-10 y RF-11: "Ajustes" muestra el perfil de `GET /v1/me` (iniciales, nombre y correo) y "Perfil" edita nombre, apellido, cómo llamarlo, teléfono, país, ciudad y ocupación; el correo es de solo lectura. `PATCH /v1/me` lleva solo lo que cambió, y un campo vaciado se borra.
- ✅ RF-13 y RF-14: "Personalización" cambia el tema y el color de acento al instante y los guarda con `PATCH /v1/me/preferences`; si falla, vuelve al valor anterior y muestra "No pudimos guardar el cambio. Intenta de nuevo".
- ✅ RF-15: "Abrir con los montos ocultos" se guarda como `hide_amounts`; mientras esté activo, la app abre con los montos ocultos y el ojo del Map los revela y los vuelve a ocultar en la sesión.
- ✅ RF-16: el día de inicio de semana se guarda (lunes o domingo) y el control en Personalización lo explica con etiqueta y detalle; los calendarios y el resumen semanal lo usarán cuando existan.
- ✅ RF-17: después de cada inicio de sesión la app descarga `GET /v1/me/preferences` y los aplica. Las preferencias ahora se leen con los nombres de la API (`hide_amounts`, `week_starts_on`).
- ✅ RF-19: el idioma se elige en Personalización (Sistema, Español, English o Português), se aplica al instante y se guarda en el teléfono con flutter_secure_storage; "Sistema" sigue el dispositivo con fallback a español.
- "Contraseña" abre la recuperación con código (spec 009) con el correo ya escrito; "Rostro o huella" prende o apaga el desbloqueo de este teléfono después de validarlo.
- Fuera: la foto (RF-12), que necesita la URL firmada de subida en la API.
- ✅ El plan (MM-119, spec 011 del backend): Ajustes → "Plan" abre "Planes" con `GET /v1/plans` y `GET /v1/me/plan`: tu plan y cuánto llevas usado, y los planes lado a lado, por mes o por año. Nombres, precios y límites vienen de la API. Nadie puede comprar todavía (`purchasable: false` y sin endpoint de compra): "Elegir" queda deshabilitado y lo explica.

## Tickets

| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-9, RF-18 | MM-32 · FTR-001 Autenticación y plataforma SaaS | En curso (correo en MM-78, Google en MM-97, Apple en MM-150) |
| RF-10 a RF-17 | MM-33 · FTR-024 Ajustes de cuenta, moneda y preferencias (app en MM-112) | En revisión (RF-12 pendiente) |
| RF-19 | MM-159 · app: idioma de la app (Sistema, Español, English, Português) | En curso |

## Bugs de QA (2026-10-31)
- ✅ BUG-013: sin un idioma elegido la app queda en español aunque el teléfono esté en inglés; "Sistema" (seguir al teléfono), English y Português se eligen en Personalización.
- ✅ BUG-015: el perfil ya no muestra "Teléfono": la API dejó de guardarlo (migración 0013 del backend) y lo escrito se perdía.

## Dudas abiertas
- [NECESITA ACLARACIÓN] Reglas de la contraseña: se usa un mínimo de 8 caracteres y la barra de fuerza mide largo y variedad. ¿Qué exige la API?
- [NECESITA ACLARACIÓN] URLs de los términos y de la política de privacidad, y cómo abrirlas (hoy muestran "Disponible pronto"; abrir un enlace externo necesita un paquete como url_launcher).
- Decisión (2026-10-15): el registro sigue los mockups 02 a 04: correo, link y "Tus datos". Las pestañas Google · Correo de la versión anterior ya no están; Google y Apple quedan en el inicio de sesión.
- Decisión (2026-10-15): "Tus datos" agrega el apellido, que el mockup no tiene: la API lo exige. Hay que sumarlo al mockup.
- Decisión (2026-10-16): el registro ya no pide la fecha de nacimiento y no hay regla de 18 años, como en el mockup 04. Va junto con el backend (migración `0004_drop_birth_date`, MM-94; la app en MM-101) y la constitución (§5, PR #4).
- Decisión (2026-10-15): "Correo ya registrado" no muestra el nombre de la cuenta ("¿Eres tú, Ana?" en el mockup): cualquiera puede escribir un correo ajeno.
- Resuelto (2026-10-16): "¿Olvidaste tu contraseña?" (mockup 02c) abre la recuperación de la spec 009.
- Decisión (2026-10-15): los proveedores son Google, correo y Apple; Meta (Facebook) sale de la V1.
- [NECESITA ACLARACIÓN] Iniciar sesión con Apple en Android y web: necesita un Services ID y una URL de retorno en el backend. ¿Se ofrece en las tres plataformas o solo en iOS?
- [NECESITA ACLARACIÓN] ¿Paleta cerrada de colores de acento o cualquier color?
- Decisión (2026-10-15): Android 8.0 (API 26) o superior, lo que pide sentry_flutter 10; iOS 15 o superior, para incluir el iPhone X, el 8 y anteriores (el iPhone X llega hasta iOS 16) y porque Firebase pide iOS 15.
- [NECESITA ACLARACIÓN] ¿Borrar la cuenta desde Ajustes entra en esta spec? Las tiendas lo exigen a las apps con registro.
- [NECESITA ACLARACIÓN] En modo privado, ¿también se ocultan los montos en las notificaciones push?
