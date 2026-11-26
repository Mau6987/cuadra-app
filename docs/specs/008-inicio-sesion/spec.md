# Spec 008 — Inicio de sesión, desbloqueo biométrico y sesión (app)

## Contexto y objetivo
Quien ya tiene cuenta tiene que poder volver a MoneyMap en segundos: con correo y contraseña, con Google o Apple, o, en un teléfono donde ya inició sesión, con el rostro o la huella. La sesión se mantiene sola (el token se renueva sin que el usuario lo note) y, si se pierde, la app vuelve al inicio de sesión sin dejar datos a la vista. Esta spec cubre la pantalla de inicio de sesión (que hace también de bienvenida), el desbloqueo biométrico, el inicio de sesión con Google y Apple, la renovación del token y el cierre de sesión forzado. Detalla RF-1, RF-7 a RF-9 y RF-18 de la spec 001 y sigue el mockup `referencias/login.png` (pantallas 1 y 3). La API está en la spec 001 del backend. Está numerada 008 y no 003 porque las specs 003 a 007 están pareadas con el backend —el mismo número significa la misma funcionalidad en la app y en la API— y esta no tiene una propia en la API.

## Usuarios / actores
- Usuario registrado sin sesión en este dispositivo (iOS, Android o web).
- Usuario con sesión guardada que vuelve a abrir la app.
- Google y Apple como proveedores de inicio de sesión.
- El sistema operativo, que valida el rostro o la huella (la app nunca ve datos biométricos).

## Historias de usuario
- H1: Como usuario quiero entrar con mi correo y contraseña.
- H2: Como usuario quiero entrar con Google o Apple sin escribir nada.
- H3: Como usuario que vuelve a abrir la app quiero desbloquearla con mi rostro o mi huella.
- H4: Como usuario quiero que mi sesión no se corte mientras uso la app y que, si se pierde, la app me lleve a iniciar sesión.

## Requisitos funcionales (criterios de aceptación en EARS)

### Inicio de sesión con correo
- ✅ RF-1: CUANDO alguien abre la app sin sesión, EL SISTEMA muestra la pantalla de inicio de sesión con el logo, "MoneyMap", "Your money. Mapped.", los campos correo y contraseña, el botón "Entrar", "o continúa con" con Google y Apple, y "¿Nuevo aquí? Crear cuenta". Esta pantalla reemplaza la bienvenida de RF-1 de la spec 001.
- ✅ RF-2: CUANDO la pantalla se abre con un correo (desde `email_taken` del registro), EL SISTEMA lo muestra ya escrito y pone el foco en la contraseña.
- ✅ RF-3: MIENTRAS el correo no tenga formato válido o la contraseña esté vacía, EL SISTEMA mantiene deshabilitado "Entrar".
- ✅ RF-4: CUANDO el inicio de sesión responde 200, EL SISTEMA guarda los tokens en flutter_secure_storage, aplica las preferencias recibidas (spec 001, RF-17) y abre la pantalla de inicio.
- ✅ RF-5: SI la API responde `invalid_credentials`, ENTONCES EL SISTEMA muestra "Correo o contraseña incorrectos", vacía la contraseña y conserva el correo.
- ✅ RF-6: SI la API responde `too_many_requests`, ENTONCES EL SISTEMA muestra "Demasiados intentos. Espera un momento e intenta de nuevo".
- ✅ RF-7: CUANDO el usuario toca "Crear cuenta", EL SISTEMA abre el registro (spec 001, RF-2).

### Google y Apple
- ✅ RF-8 (Google): CUANDO el usuario toca Google o Apple, EL SISTEMA abre el inicio de sesión del proveedor y envía su token a la API.
- ✅ RF-9: CUANDO la API responde con una sesión, EL SISTEMA sigue RF-4.
- ✅ RF-10: CUANDO la API responde `registration_required`, EL SISTEMA abre "Completa tu perfil" (spec 001, RF-7 y RF-8).
- ✅ RF-11: CUANDO el usuario cancela el inicio de sesión del proveedor, EL SISTEMA vuelve a la pantalla de inicio de sesión sin mostrar un error (spec 001, RF-9).
- RF-12: Las pestañas Google y Apple de "Crear cuenta" usan el mismo flujo de RF-8 a RF-11.

### Desbloqueo biométrico
- ✅ RF-13: CUANDO el usuario inicia sesión con contraseña, Google o Apple en un dispositivo con rostro o huella configurados y el desbloqueo no está activo, EL SISTEMA pregunta "¿La próxima vez entras con tu rostro o tu huella?" con "Tu teléfono verifica que eres tú. MoneyMap nunca ve ni guarda tu biometría." y los botones "Activar rostro" (o "Activar huella", según el dispositivo) y "Ahora no".
- ✅ RF-14: CUANDO el usuario abre la app con sesión guardada y el desbloqueo biométrico activo, EL SISTEMA muestra "Hola, {nombre}" con su inicial, pide la validación del sistema y muestra "Validado por tu teléfono · no guardamos biometría".
- ✅ RF-15: CUANDO la validación del sistema es correcta, EL SISTEMA abre la pantalla de inicio.
- ✅ RF-16: SI la validación falla o el usuario la cancela, ENTONCES EL SISTEMA se queda en "Hola, {nombre}" con "Usar huella" (o "Usar rostro") para reintentar y "Contraseña" para entrar con contraseña.
- ✅ RF-17: CUANDO el usuario elige "Contraseña" en el desbloqueo, EL SISTEMA abre el inicio de sesión con su correo ya escrito (RF-2).
- ✅ RF-18: EL SISTEMA muestra el botón "Rostro o huella" en la pantalla de inicio de sesión solo si hay una sesión guardada con el desbloqueo biométrico activo.

- ✅ BUG-001 (2026-10-31): al enviar el link de verificación se guarda en el teléfono; si Android cierra la app mientras la persona abre el correo, al volver sigue en "Revisa tu correo" (o en "Tus datos" si ya verificó) en vez del inicio de sesión. Que el correo llegue a spam no es de la app: el dominio que envía necesita SPF, DKIM y DMARC.
### Sesión
- ✅ BUG-053 (2026-10-31): CUANDO el usuario abre la app con sesión guardada y nunca activó el desbloqueo biométrico, EL SISTEMA entra directo (la sesión se renueva sola) en vez de mostrar el inicio de sesión. Con el desbloqueo activo pide el rostro o la huella; si se quitó del teléfono, muestra el inicio de sesión: la protección elegida no se salta. Los tokens se guardan en una sola clave (una escritura), y los de las dos claves viejas se pasan a la nueva sin perder la sesión.
- RF-19: CUANDO una llamada responde 401 por token vencido, EL SISTEMA pide un token nuevo con el refresh token una sola vez (aunque haya varias llamadas esperando), guarda el par nuevo y repite las llamadas sin interrumpir al usuario. SI la renovación falla por falta de red, timeout o un 5xx, ENTONCES conserva los tokens y muestra un error de conexión; la próxima llamada vuelve a intentar.
- RF-20: SI la renovación falla porque el refresh token es inválido, venció o fue reusado (401/403), ENTONCES EL SISTEMA borra los tokens, desactiva el desbloqueo biométrico de este dispositivo y abre el inicio de sesión con "Tu sesión terminó. Inicia sesión de nuevo".

## Requisitos no funcionales
- Velocidad: con desbloqueo biométrico, de abrir la app a la pantalla de inicio en menos de 3 s.
- Autocompletado del sistema: `AutofillHints` de correo y contraseña; teclado de correo.
- Accesibilidad: etiquetas para lector de pantalla en campos, botones e íconos (logo, Google, Apple, rostro o huella), texto escalable hasta 200 % y contraste AA en claro y oscuro.
- Seguridad: tokens solo en flutter_secure_storage; la contraseña nunca se registra en logs ni en analítica; la app no guarda datos biométricos. Para "Hola, {nombre}" solo se guarda localmente el nombre y el correo.
- Idioma: todos los textos en español (es-BO) desde los ARB.

## Modo demo
- Con `--dart-define=DEMO=true` la app usa repositorios falsos en lugar de la API para revisar el diseño sin backend. Correos de prueba: `nuevo@demo.com` entra, `ocupado@demo.com` da `email_taken`, `sinred@demo.com` da "Sin conexión"; la contraseña `incorrecta` da `invalid_credentials`. El modo demo no se publica en las tiendas.

## Casos límite
- Doble toque en "Entrar": el botón se deshabilita mientras espera la respuesta.
- Sin conexión: "Sin conexión" y los datos escritos se conservan.
- El usuario quita su huella del teléfono después de activar el desbloqueo: la app lo detecta y muestra el inicio de sesión.
- La app pasa a segundo plano durante la validación biométrica: al volver, se puede reintentar.
- Varias llamadas vencen a la vez: una sola renovación (RF-19).
- El teléfono se queda sin red justo cuando toca renovar: la app conserva la sesión y muestra "Sin conexión"; al volver la red, la próxima llamada renueva.
- El refresh token venció o se reusó: la sesión se cierra y se pide entrar de nuevo (RF-20).
- Web: no hay desbloqueo biométrico; RF-13 a RF-18 no aplican.

## Fuera de alcance
- Recuperar la contraseña: spec 009.
- Bloqueo por inactividad mientras la app está abierta.
- Activar o desactivar el desbloqueo desde Ajustes (va con la spec de Ajustes).
- La pantalla de inicio: aquí solo se llega a ella.

## Criterios de finalización
- Cada RF con al menos un test de widget, de unidad o de integración en verde.
- Flujo de Maestro "inicio de sesión con correo" en verde en iOS y Android.
- Demostración manual: entrar con correo, con Google, con Apple, desbloqueo con huella y sesión vencida que vuelve al inicio de sesión.

## Estado de implementación (rama feat/login)
- ✅ Modo demo con `--dart-define=DEMO=true` y cinta "DEMO".
- ✅ RF-1 a RF-7: pantalla de inicio de sesión con el estilo del mockup "01 · Login" (canvas enlazado en AGENTS.md); es la pantalla de entrada sin sesión. Apple muestra "Disponible pronto" y aparece solo en iOS (la regla 4.8 del App Store lo exige si se ofrece Google; Android no lo necesita).
- La pantalla de inicio es provisional (tiene su propia spec).
- Flujo de Maestro `.maestro/login_email.yaml` escrito para el modo demo; todavía no se corrió (Maestro no está instalado en esta máquina).
- ✅ RF-19 con `RefreshInterceptor` (`lib/core/api/api_client.dart`). RF-20 a medias: borra los tokens y vuelve al inicio de sesión con el aviso; desactivar el desbloqueo biométrico llega con RF-13 a RF-18.
- ✅ RF-8 a RF-11 con Google (rama `feat/MM-17-ingreso-con-google`): `google_sign_in` da el `id_token`, va a `POST /v1/auth/oauth/google` y, si la persona es nueva, "Completa tu perfil" cierra con `POST /v1/auth/oauth/complete`. En modo demo Google se simula: la primera vez pide completar el perfil y después entra.
- Configuración de Google: el Client ID de tipo **Android** (paquete `com.moneymap.moneymap_app` + SHA-1) vive solo en Google Cloud; el de tipo **Web** va en `GOOGLE_SERVER_CLIENT_ID` (`env/dev.json`, ver `env/dev.json.example`) y es el mismo `GOOGLE_CLIENT_ID` del backend. Sin él, Google responde "No se pudo abrir Google en este teléfono".
- ✅ RF-8 a RF-11 con Apple (MM-150), solo en iOS (regla 4.8 del App Store): `sign_in_with_apple` da el `identityToken`, va a `POST /v1/auth/oauth/apple` y, si la persona es nueva, "Completa tu perfil" cierra con `POST /v1/auth/oauth/complete`. Apple da el nombre solo la primera vez y fuera del token: la app lo pasa a "Completa tu perfil" cuando la API no lo tiene. "Eliminar cuenta" también se confirma con Apple. En modo demo Apple se simula.
- Configuración de Apple: en Xcode, Runner → Signing & Capabilities → "+ Capability" → **Sign in with Apple** (agrega el entitlement y lo habilita en el App ID), y el bundle id en `APPLE_CLIENT_IDS` del backend. Sin la capability, Apple responde "No se pudo abrir Apple en este teléfono".
- Pendiente: RF-12 (no hay pestañas Google y Apple en "Crear cuenta").

## Estado de implementación (MM-25 · desbloqueo biométrico)
- ✅ RF-13: después de entrar con contraseña o Google, si el teléfono tiene rostro o huella y el usuario no decidió, la app pregunta "¿La próxima vez entras con tu rostro o tu huella?" con "Tu teléfono verifica que eres tú. MoneyMap nunca ve ni guarda tu biometría." y "Activar rostro" (o "Activar huella") y "Ahora no". La respuesta se guarda y no se pregunta de nuevo. Con "Activar rostro/huella" se guardan el nombre y el correo de `GET /v1/me`. Si el llavero o el servicio fallan, el ingreso sigue sin el desbloqueo.
- ✅ RF-14, RF-15: con sesión guardada y el desbloqueo activo, la app abre "Hola, {nombre}" con su inicial, pide la validación del sistema (`local_auth`, solo biometría) y muestra "Validado por tu teléfono · no guardamos biometría"; si pasa, entra por la puerta del onboarding (Map o el paso pendiente).
- ✅ RF-16, RF-17: si falla o se cancela, se queda con "Usar huella" o "Usar rostro" y "Contraseña", que abre el inicio de sesión con el correo escrito. Esa vuelta no reabre el desbloqueo sola.
- ✅ RF-18: "Rostro o huella" aparece en el inicio de sesión solo con sesión guardada, el desbloqueo activo y la biometría todavía configurada (si se quitó la huella, se muestra el inicio de sesión).
- ✅ RF-20: si la renovación falla de forma definitiva (401/403), además de borrar los tokens se apaga el desbloqueo de este teléfono. Una falla de red, timeout o 5xx no borra la sesión: se muestra el error de conexión (BUG-053).
- En el teléfono solo se guardan, en flutter_secure_storage, si el desbloqueo está activo, si ya se decidió, el nombre y el correo. Nunca datos biométricos.
- iOS: `NSFaceIDUsageDescription` en `Info.plist`. Android: `MainActivity` pasa a `FlutterFragmentActivity` (lo pide `local_auth`); el permiso `USE_BIOMETRIC` lo trae el plugin.
- Probado con `flutter test` (RF-13 a RF-18, RF-20, huella quitada y texto al 200 %), con la biometría simulada. No se probó en un iPhone ni en un Android reales.
- [NECESITA ACLARACIÓN] Sigue abierta la duda de cuánto tiempo en segundo plano vuelve a pedir el desbloqueo: hoy se pide al abrir la app en frío.

## Estado de implementación (MM-143 · cerrar sesión e ícono)
- "Cerrar sesión" (en Ajustes, que por ahora solo tiene eso; el resto llega con MM-112) pide confirmar, llama a `POST /v1/auth/logout` con el refresh token guardado (spec 001 del backend, RF-32) y, responda lo que responda (sin conexión también), borra los tokens del teléfono, apaga el desbloqueo biométrico y abre el inicio de sesión. La decisión del desbloqueo se conserva: no se vuelve a ofrecer en el siguiente ingreso.
- El ícono de la app es el logo de MoneyMap en Android (también el adaptativo, dentro de la zona segura) y en iOS, y el nombre bajo el ícono es "MoneyMap".
- Probado con `flutter test` (cuerpo del POST, cierre con y sin conexión, y cancelar). El ícono se revisó a mano en la imagen generada.
- Decisión del dueño del producto (2026-10-19): el desbloqueo se vuelve a ofrecer en cada ingreso mientras esté apagado y el teléfono tenga rostro o huella, también después de "Ahora no", de "Cerrar sesión" o de una sesión vencida. Antes se preguntaba una sola vez y, al cerrar sesión, quedaba apagado para siempre.
- [NECESITA ACLARACIÓN] Cerrar sesión no tiene RF en esta spec ni en la 001 de la app: conviene sumarlo.

## Dudas abiertas
- Contrato de la API alineado con el backend (`docs/api.md`): `POST /v1/auth/register` manda `terms_version` y devuelve los tokens con `profile`; `POST /v1/auth/login` y `POST /v1/auth/refresh` devuelven solo el par de tokens. El límite de intentos es `too_many_requests`.
- Resuelto: el backend tiene `POST /v1/auth/oauth/{provider}` (hoy solo `google`) y `POST /v1/auth/oauth/complete` (`docs/api.md`). [NECESITA ACLARACIÓN] Falta `apple` en el backend.
- [NECESITA ACLARACIÓN] Falta el Client ID de Google de tipo **Web** (el de Android ya existe) y, para iOS, el de iOS y los datos de Apple (Services ID, Team ID, Key ID).
- Resuelto (2026-10-16): se agregó "¿Olvidaste tu contraseña?" debajo de la contraseña, aunque el mockup no lo tiene; abre la spec 009.
- [NECESITA ACLARACIÓN] El mockup une la bienvenida y el inicio de sesión en una sola pantalla; la spec 001 (RF-1) los separaba. Se sigue el mockup.
- [NECESITA ACLARACIÓN] El canvas de mockups todavía muestra "Meta" en "01 · Login" y "02 · Registro"; la app ya usa Apple. ¿Se actualiza el canvas? El botón "Rostro o huella" del login llega con el desbloqueo biométrico de esta spec.
- [NECESITA ACLARACIÓN] ¿Cuánto tiempo en segundo plano debe pasar para volver a pedir el desbloqueo biométrico? Se propone pedirlo en cada apertura en frío y tras 5 minutos en segundo plano.
