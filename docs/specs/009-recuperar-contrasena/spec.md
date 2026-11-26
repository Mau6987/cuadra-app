# Spec 009 — Recuperar la contraseña con un código al correo (app)

## Contexto y objetivo
Quien olvidó su contraseña tiene que poder crear una nueva sin ayuda: escribe su correo, abre el código de 6 dígitos que le llega y elige otra contraseña. Esta spec cubre las pantallas "¿Olvidaste tu contraseña?", "Revisa tu correo" (con el campo del código), "Crea tu nueva contraseña" y "Contraseña actualizada". Cierra la duda de la spec 001 ("¿Olvidaste tu contraseña?" mostraba "Disponible pronto") y la de la spec 008 (el enlace en el inicio de sesión).

Se decidió **código**, no link (la duda que abría esta spec), y el backend ya lo implementó igual: la spec 008 del backend (`docs/specs/008-restablecer-contrasena`, en su `develop`) es la que manda para la API, y esta app la sigue tal cual. La spec 008 comparte el número con la spec 008 de la app (inicio de sesión) porque la numeración de specs de la app y del backend es propia de cada repo.

## Usuarios / actores
- Usuario registrado que no recuerda su contraseña, en iOS, Android o web.
- El correo del usuario, que recibe el código.

## Historias de usuario
- H1: Como usuario que olvidó su contraseña quiero recibir un código en mi correo para crear una nueva.
- H2: Como usuario quiero que, si el código venció o me equivoqué, pueda pedir otro.
- H3: Como usuario quiero entrar con mi nueva contraseña apenas la guardo.

## Requisitos funcionales (criterios de aceptación en EARS)
- ✅ RF-1: CUANDO el usuario toca "¿Olvidaste tu contraseña?" en el inicio de sesión (debajo de la contraseña) o en "Este correo ya tiene una cuenta" del registro, EL SISTEMA abre "¿Olvidaste tu contraseña?" con el correo que ya había escrito.
- ✅ RF-2: MIENTRAS el correo no tenga formato válido, EL SISTEMA mantiene deshabilitado "Enviar código"; CUANDO lo toca, EL SISTEMA pide el código a la API y abre "Revisa tu correo" con el correo, "Si tu correo tiene una cuenta, te enviaremos un código de 6 dígitos. Vence en 30 min" y la cuenta regresiva de vigencia. Nunca dice si el correo tiene cuenta. El dígito de la vigencia lo muestra la app porque la API responde sin cuerpo.
- ✅ RF-3: CUANDO el usuario toca "Verificar código" o guarda la contraseña y el código no coincide, venció o ya se usó (la API responde `invalid_reset_code` con lo mismo para los tres), EL SISTEMA vuelve a "Revisa tu correo" con "El código no coincide o ya venció. Pídelo de nuevo" debajo del campo, el campo vacío y "Verificar código" deshabilitado.
- ✅ RF-4: "Reenviar código" se habilita un minuto después de cada envío y muestra la cuenta regresiva ("Reenviar en 0:59"); pedir otro código genera uno nuevo y deja sin efecto al anterior. El reenvío avisa "Código reenviado".
- ✅ RF-5: CUANDO el usuario escribe los 6 dígitos y toca "Verificar código", EL SISTEMA abre "Crea tu nueva contraseña" con "Nueva contraseña" (al menos 8 caracteres, con la barra de fuerza de "Tus datos") y "Confirmar contraseña"; "Guardar contraseña" se habilita solo si las dos coinciden. "Verificar código" solo se habilita con 6 dígitos y **pregunta a la API** (`POST /v1/auth/password-reset/verify`) si el código sirve: solo con `204` abre la pantalla de la contraseña. `verify` no gasta el código: "Guardar contraseña" lo vuelve a mandar en `/confirm`.
- ✅ RF-6: CUANDO la contraseña se guarda (una sola llamada con correo, código y contraseña), EL SISTEMA muestra "Contraseña actualizada" con "Iniciar sesión", que abre el inicio de sesión con el correo ya escrito (spec 008, RF-2). La pantalla de la contraseña avisa "Al guardarla, se cerrará tu sesión en los otros dispositivos", que es lo que hace la API. La contraseña no queda guardada en la app.
- ✅ RF-7: SI no hay conexión, ENTONCES EL SISTEMA muestra "Sin conexión" y conserva lo escrito.
- ✅ RF-8: SI la API responde `too_many_requests` (5 pedidos de código por hora y 5 intentos fallidos por 15 minutos), ENTONCES EL SISTEMA muestra "Demasiados intentos. Espera un momento e intenta de nuevo" y espera lo que diga `Retry-After` antes de volver a intentar.

## Requisitos no funcionales
- Seguridad: la app no revela si un correo tiene cuenta; el código y la contraseña nueva nunca van a logs ni a analítica y se descartan del estado al guardarla.
- Autocompletado del sistema: `AutofillHints` de correo y de `oneTimeCode` en el campo del código; el campo acepta solo números y máximo 6 dígitos.
- Accesibilidad: etiquetas en campos y botones, texto escalable hasta 200 % y contraste AA en claro y oscuro.
- iOS y Android: solo widgets de Flutter, sin código de una plataforma.
- Idioma: todos los textos en español (es-BO) desde los ARB.

## Modo demo
- Con `--dart-define=DEMO=true` funciona sin la API (`DemoPasswordResetRepository`), con los mismos correos de prueba del registro: cualquier correo → el código `123456` sirve a la primera y la pantalla lo avisa con "Modo demo: el código es 123456"; `pendiente@demo.com` → ningún código coincide; `expirado@demo.com` → el código no sirve hasta pedir otro; `sinred@demo.com` → "Sin conexión". Pedir un código antes de un minuto responde `too_many_requests`, como la API.

## Contrato con la API (spec 008 del backend, en su `develop`)
Ya implementado y testeado en el backend; la app lo consume con `DioPasswordResetRepository` (a mano, sin el cliente generado):

| Método | Ruta | Cuerpo | Respuesta |
|---|---|---|---|
| POST | `/v1/auth/password-reset` | `{ "email" }` | `202` siempre, tenga o no cuenta, sin cuerpo. Un código nuevo deja sin efecto al anterior. |
| POST | `/v1/auth/password-reset/verify` | `{ "email", "code" }` | `204` si el código sirve, sin gastarlo; `401 invalid_reset_code`, `422 validation_error`, `429 too_many_requests` (comparte los 5 intentos con `/confirm`) |
| POST | `/v1/auth/password-reset/confirm` | `{ "email", "code", "new_password" }` | `204` con la contraseña cambiada y **todas** las sesiones cerradas; `401 invalid_reset_code` (equivocado, vencido o usado), `422 validation_error`, `429 too_many_requests` con `Retry-After` |

- El código tiene 6 dígitos, vive **30 minutos**, sirve una sola vez y se guarda solo su hash en el backend.
- Límites: 5 pedidos de código por correo por hora y 5 intentos fallidos de confirmación por correo cada 15 minutos.
- Una cuenta que entra con Google y no tiene contraseña recibe un correo de aviso y nunca un código; la app no puede distinguir ese 202 del normal.

## Casos límite
- Doble toque en "Enviar código", "Verificar código" o "Guardar contraseña": el botón queda ocupado mientras espera.
- Se escribe menos de 6 dígitos o letras: "Verificar código" sigue deshabilitado y el campo solo admite números.
- El usuario cambia el correo desde "Revisa tu correo": vuelve al correo con lo escrito ("Cambiar correo").
- Se abre una pantalla del flujo sin haber pedido el código (un enlace profundo, una sesión nueva): vuelve a "¿Olvidaste tu contraseña?".
- El código vence con la pantalla de la contraseña abierta: al guardar, la API responde `invalid_reset_code` y el usuario vuelve al campo vacío con el mensaje de RF-3.

## Fuera de alcance
- Cambiar la contraseña desde Ajustes con la sesión iniciada.
- Reenviar el código por SMS o notificación.

## Criterios de finalización
- Cada RF con al menos un test en verde: `test/features/auth/presentation/password_reset_flow_test.dart` y `test/features/auth/data/demo_password_reset_repository_test.dart`.
- Flujo de Maestro `.maestro/password_reset.yaml` en verde en iOS y Android (modo demo).

## Estado de implementación (rama fix/MM-17-recupera-la-contrasena-con-codigo)
- ✅ RF-1 a RF-8 en modo demo, sobre el contrato real del backend.
- El aviso del modo demo se cubre con un test de widget (`demoModeProvider`).
- Sin mockup propio: las pantallas siguen el estilo de la verificación del correo (mockups 03 a 03e) y de "Tus datos" (04).

## Dudas abiertas
- Resuelta (2026-10-16): **link o código.** La app y el backend eligieron lo mismo: código de 6 dígitos. El contrato de la tabla de arriba es el del backend, ya implementado.
- Resuelta (2026-10-16): **¿cuántos códigos incorrectos se toleran?** Lo define el backend: 5 intentos fallidos por correo cada 15 minutos y 5 pedidos de código por hora; la app refleja el `429` (RF-8).
- Resuelta (2026-10-16): el backend sí existe para este flujo (spec 008, en su `develop`).
- [NECESITA ACLARACIÓN] Faltan los mockups de estas cuatro pantallas en el canvas.
- [NECESITA ACLARACIÓN] Una cuenta que entra con Google no recibe código: recibe otro correo y la app no lo puede saber. ¿Debe la app ofrecer algo tras esperar, o el aviso del backend basta?
- Decisión (2026-10-16, MM-89): "Verificar código" comprueba el código con la API antes de pedir la contraseña nueva. Antes cualquier código de 6 dígitos abría esa pantalla y el error recién llegaba al guardar. Depende del PR #16 del backend (`/verify`).
