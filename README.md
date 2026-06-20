# Pulperia

Aplicación Flutter mobile-first para delivery, pedidos y gestión por roles.

## Estado actual

- Base del proyecto preparada en Flutter.
- Autenticación real implementada con Supabase Auth.
- Sesión persistente y logout funcional.
- Estructura por `features/` y `core/` creada.
- Tabla `users_profiles` preparada para Supabase.

## Configuración requerida

Define las credenciales de Supabase al ejecutar la app:

```bash
flutter run --dart-define=SUPABASE_URL=https://tu-proyecto.supabase.co --dart-define=SUPABASE_ANON_KEY=tu_anon_key
```

## Migración SQL

Aplica esta migración en Supabase:

- `supabase/migrations/202606190001_create_users_profiles.sql`

## Siguiente fase

- Comercios reales desde Supabase.
- Productos reales.
- Carrito funcional.
- Flujo de pedidos.
