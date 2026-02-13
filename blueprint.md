
# Blueprint: Computrabajo App

## Descripción General

Esta es una aplicación móvil de Flutter diseñada para mostrar un catálogo de productos y servicios de tecnología de "Computrabajo". La interfaz principal presenta una cuadrícula de categorías para una fácil navegación.

## Estilo, Diseño y Características (Versión Inicial)

*   **Diseño:** La aplicación utiliza una estructura de `Column` y `Row` para crear una cuadrícula de 3x2.
*   **Componentes:**
    *   Una `AppBar` personalizada con el título "Computrabajo" y dos iconos.
    *   Seis contenedores (`Container`) que actúan como botones de categoría, cada uno con un color de fondo y un título.
*   **Estilo:** Los colores y estilos de texto estaban definidos directamente en el código del widget (hardcodeados), lo que dificultaba su mantenimiento.

## Plan de Mejoras

### Refactorización Inicial (Completada)

El objetivo era modernizar y reestructurar el código para seguir las mejores prácticas de Flutter.

1.  **Nombres de Clases Corregidos:**
    *   `Appcomputrabajo` -> `ComputrabajoApp`.
    *   `computrabajoFilaColumnas` -> `ComputrabajoHomePage`.
2.  **Implementación de Material 3:**
    *   Se definió un `ThemeData` centralizado con `ColorScheme.fromSeed`.
3.  **Widget Reutilizable (`CategoryCard`):**
    *   Se creó `CategoryCard` para las tarjetas de categoría, recibiendo un título, un color y un icono.

### Modificaciones Actuales (En Proceso)

Basado en los nuevos requerimientos, se realizarán los siguientes ajustes:

1.  **Eliminar Iconos:** Se quitarán los iconos de las `CategoryCard` para un diseño más limpio y centrado en el texto.
2.  **Mejorar Contraste del Texto:**
    *   Se añadirá una lógica al widget `CategoryCard` para calcular la luminosidad del color de fondo.
    *   El color del texto se cambiará dinámicamente a negro (`Colors.black`) para los colores de fondo claros (como el amarillo) y se mantendrá en blanco (`Colors.white`) para los oscuros, garantizando una legibilidad óptima.
