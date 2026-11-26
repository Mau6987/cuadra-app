# AGENTS.md — MoneyMap App

## Proyecto
App de MoneyMap para iOS y Android: registrar gastos e ingresos en segundos y ver hacia dónde va el dinero (Map, Safe to Spend, Money Flow, metas, Can I Afford It? y Money Story). Flutter 3 (Dart 3) con Riverpod para el estado, go_router para la navegación, dio con un cliente generado desde el OpenAPI del backend, freezed y json_serializable para los modelos, fl_chart y CustomPainter para los gráficos, flutter_secure_storage y local_auth para la sesión y la biometría, google_sign_in (Google) y Sign in with Apple (Apple) para el inicio de sesión social, record para el audio, firebase_messaging para las notificaciones y Sentry y PostHog para errores y analítica.

La app solo habla con la API de MoneyMap; nunca con la base de datos ni con proveedores de IA.

Mockups de la app: https://claude.ai/artifact/UtfFjNskwYip8tCijgSztR (es un artifact de claude.ai: léelo con la herramienta Artifact, acción `read`, no con WebFetch ni curl).

```
lib/
  app/                     MaterialApp, router (go_router), tema claro/oscuro con color de acento
  core/
    api/                   configuración de dio, interceptores (token, refresh, request_id), mapeo de errores por code
    money/                 Money (Decimal + moneda), formato según minor_units y es-BO
    storage/               tokens en flutter_secure_storage
    l10n/                  textos en ARB (es)
  features/<funcionalidad>/
    data/                  repositorios sobre el cliente generado
    domain/                modelos freezed y reglas de presentación
    presentation/          pantallas, widgets y providers
  api/                     cliente generado desde openapi.json (no se edita a mano)
test/  integration_test/  .maestro/
docs/constitution.md, docs/specs/NNN-nombre/spec.md
```

## Comandos
- Ejecutar: `flutter run --dart-define-from-file=env/dev.json`
- Tests: `flutter test` · integración: `flutter test integration_test` · flujos de punta a punta: `maestro test .maestro`
- Lint/formato: `dart format --output=none --set-exit-if-changed . && flutter analyze`
- Código generado: `dart run build_runner build --delete-conflicting-outputs && flutter gen-l10n`
- Cliente de la API: `./tool/generate_api.sh ../moneymap-back/openapi.json`
- Hooks locales (una sola vez por clon): `git config core.hooksPath .githooks`

## Estilo y convenciones
- Dart 3 con null safety; lints de `very_good_analysis`.
- Código e identificadores en inglés; todo texto visible en español (es-BO) desde los ARB, nunca escrito en el widget.
- Archivos en `snake_case`, clases en `PascalCase`, providers terminados en `Provider`.
- Una funcionalidad por carpeta en `features/`; widgets pequeños y sin lógica de negocio.
- Dinero siempre con `Money` (`Decimal` del paquete `decimal` + código de moneda). Nunca `double`. Los montos llegan de la API como texto.
- Formato de montos con `intl` en es-BO (coma decimal, punto de miles) y los decimales de la moneda; junto a cada monto, su símbolo, o su código si dos monedas del usuario comparten símbolo ($ de USD y de ARS).
- Errores de la API se muestran según su `code` (`currency_mismatch`, `plan_limit`, `email_taken`…), con textos de los ARB.
- Commits con Conventional Commits y scope del módulo (`feat(finance): …`), según `docs/engineering.md` §1.2.

## Reglas
- Lee docs/constitution.md, docs/engineering.md y la spec activa antes de tocar código; si la tarea toca una pantalla, revisa también su mockup y respétalo.
- Nunca: convertir monedas, mostrar un total que sume monedas distintas, ofrecer un tipo de cambio, usar `double` para dinero ni calcular saldos en la app (los da la API).
- La moneda de un movimiento es la de su cuenta: Quick Add y la voz no muestran selector de moneda; las transferencias solo ofrecen cuentas de la misma moneda.
- Tokens solo en flutter_secure_storage; nada de datos financieros en logs, analítica ni capturas de error.
- Modo privado: si está activo, la app abre con todos los montos ocultos.
- No edites a mano el código generado (`lib/api/`, `*.g.dart`, `*.freezed.dart`): regenéralo.
- No agregues paquetes ni cambies la navegación de 5 pestañas sin preguntar.
- Lo que está fuera de la V1 (escenarios guardados de What If?, QR, cuentas compartidas, temas personalizados) no se programa.
- Accesibilidad en cada pantalla: `Semantics` en íconos y montos ("veinte dólares"), texto escalable hasta 200 % y contraste AA en claro y oscuro.

## Al terminar cualquier tarea
- Corre `dart format --output=none --set-exit-if-changed . && flutter analyze && flutter test` y deja todo en verde.
- Si tocaste un flujo principal (registro, Quick Add, transferencias, Map), corre su flujo de Maestro.
- Si cambió el contrato de la API, regenera el cliente y corre los tests de `data/`.
- Revisa la pantalla en tema claro y oscuro, con texto grande y en un teléfono pequeño.
- Verifica que los espejos sigan sincronizados con los otros dos repos: `tool/check-mirrors.sh`.
- Marca en la spec los requisitos cumplidos, anota las dudas nuevas como `[NECESITA ACLARACIÓN]` y resume qué cambió y cómo lo probaste.
