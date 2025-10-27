# Finance Tracker - Diagrama de Flujo

## Flujo de Navegación

```
┌─────────────────────────────────────┐
│                                     │
│      PANTALLA DE BIENVENIDA        │
│      (Welcome Screen)               │
│                                     │
│  • Logo de billetera                │
│  • Título: Finance Tracker          │
│  • Subtítulo informativo            │
│  • Botón: "Comenzar" ────────────┐  │
│                                  │  │
└──────────────────────────────────┼──┘
                                   │
                                   │ Click "Comenzar"
                                   ▼
┌─────────────────────────────────────┐
│                                     │
│   FORMULARIO DE INSCRIPCIÓN         │
│   (Registration Screen)             │
│                                     │
│  📝 Campos del Formulario:          │
│  ┌─────────────────────────────┐   │
│  │ Nombre Completo            │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ Correo Electrónico         │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ Teléfono                   │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ Ingreso Mensual            │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ Categoría [Dropdown]       │   │
│  └─────────────────────────────┘   │
│  ┌─────────────────────────────┐   │
│  │ ☑️ Notificaciones           │   │
│  └─────────────────────────────┘   │
│                                     │
│  [  Registrarse  ] ──────────────┐  │
│                                  │  │
└──────────────────────────────────┼──┘
                                   │
                                   │ Validación OK
                                   │ Datos pasados via UserData
                                   ▼
┌─────────────────────────────────────┐
│                                     │
│   PANTALLA DE CONFIRMACIÓN          │
│   (Confirmation Screen)             │
│                                     │
│  ✅ ¡Registro Exitoso!              │
│                                     │
│  ┌─────────────────────────────┐   │
│  │     TUS DATOS               │   │
│  │ ─────────────────────────── │   │
│  │ 👤 Nombre: [valor]          │   │
│  │ 📧 Email: [valor]           │   │
│  │ 📱 Teléfono: [valor]        │   │
│  │ 💰 Ingreso: $[valor]        │   │
│  │ 📂 Categoría: [valor]       │   │
│  │ 🔔 Notificaciones: [estado] │   │
│  └─────────────────────────────┘   │
│                                     │
│  ℹ️  Los datos NO se guardan en BD  │
│                                     │
│  [  Volver al Inicio  ] ──────┐    │
│  [  Comenzar a usar App  ]    │    │
│                               │    │
└───────────────────────────────┼────┘
                                │
                                │ PopUntil
                                │ (Volver al principio)
                                ▼
                    (Regresa a Welcome Screen)
```

## Componentes Utilizados

### Welcome Screen
- `Container` con gradiente
- `Icon` (account_balance_wallet)
- `Text` widgets
- `ElevatedButton` con navegación

### Registration Screen
- `Form` con `GlobalKey<FormState>`
- `TextFormField` (4 campos con validación)
- `DropdownButtonFormField` (categorías)
- `SwitchListTile` (notificaciones)
- `ElevatedButton` (submit)
- Controllers: TextEditingController

### Confirmation Screen
- `Card` para mostrar datos
- Custom widget `_buildInfoRow`
- `ElevatedButton` y `OutlinedButton`
- Navegación con `Navigator.popUntil`

## Modelo de Datos

```dart
class UserData {
  String name
  String email
  String phoneNumber
  double monthlyIncome
  String spendingCategory
  bool notificationsEnabled
}
```

## Validaciones Implementadas

| Campo | Validación |
|-------|------------|
| Nombre | No vacío |
| Email | No vacío + contiene @ |
| Teléfono | No vacío |
| Ingreso | No vacío + es número válido |
| Categoría | Selección de dropdown |
| Notificaciones | Switch (true/false) |

## Categorías Disponibles

1. 🍔 Alimentación
2. 🚗 Transporte
3. 🎮 Entretenimiento
4. 💡 Servicios
5. 🏥 Salud
6. 📚 Educación
7. 📦 Otros

## Tema de Colores

- **Color Principal**: Verde (Green.shade700)
- **Color Secundario**: Verde claro (Green.shade400)
- **Tema**: Material Design 3
- **Modo**: Light Mode
