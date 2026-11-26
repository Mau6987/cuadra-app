# MoneyMap App

App de MoneyMap para iOS, Android y web: registrar gastos e ingresos en segundos y ver hacia dónde va el dinero. Flutter 3 con Riverpod y go_router.

Antes de programar, lee `AGENTS.md`, `docs/constitution.md` y la spec activa en `docs/specs/`.

## Comandos

- Ejecutar contra la API: `flutter run --dart-define-from-file=env/dev.json` (copia `env/dev.json.example` a `env/dev.json`). En el emulador de Android `localhost` es el propio emulador: usa `"API_BASE_URL": "http://10.0.2.2:8000"`, y levanta la API con `--host 0.0.0.0`. En un teléfono físico, la IP de tu PC en la red local.
- Registrarse contra la API local: en dev el correo no sale. El link de verificación se escribe en el log de la API (`[correo de dev] Link para verificar …`); ábrelo en el navegador del emulador (o con `adb shell am start -a android.intent.action.VIEW -d "<link>"`), vuelve a la app y toca "Ya verifiqué · Continuar".
- Tests: `flutter test`
- Lint y formato: `dart format --output=none --set-exit-if-changed . && flutter analyze`
- Código generado: `dart run build_runner build --delete-conflicting-outputs && flutter gen-l10n`

## Modo demo (ver el diseño sin backend)

La app corre con datos falsos y muestra una cinta "DEMO" en la esquina. Cada ejecución empieza sin sesión.

- En Chrome: `flutter run -d chrome --dart-define=DEMO=true`
- En el teléfono o emulador: `flutter run --dart-define=DEMO=true`
- Como sitio estático: `flutter build web --dart-define=DEMO=true` y luego sirve la carpeta `build/web` (por ejemplo `python -m http.server 8080 --directory build/web` y abre http://localhost:8080).

Correos de prueba para ver cada estado:

| Correo | Resultado |
| --- | --- |
| cualquier otro (p. ej. `nuevo@demo.com`) | el link cuenta como abierto al tocar "Ya verifiqué"; crea la cuenta / entra |
| `ocupado@demo.com` | "Este correo ya tiene una cuenta" |
| `sinred@demo.com` | "Sin conexión" |
| `pendiente@demo.com` | el link nunca se abre: "Aún no lo vemos" |
| `expirado@demo.com` | "El link expiró" hasta que se reenvía |
| contraseña `incorrecta` al entrar | "Correo o contraseña incorrectos" |

Los mismos correos sirven en "¿Olvidaste tu contraseña?" (spec 009): cualquiera recibe el link y lo da por abierto; `pendiente@demo.com`, `expirado@demo.com` y `sinred@demo.com` muestran cada estado.

Los flujos de Maestro `.maestro/login_email.yaml`, `.maestro/register_email.yaml`, `.maestro/onboarding.yaml`, `.maestro/password_reset.yaml`, `.maestro/map.yaml` y `.maestro/sign_up_to_map.yaml` (registro → verificación → onboarding → Map) usan el modo demo.

El modo demo no se publica en las tiendas.
