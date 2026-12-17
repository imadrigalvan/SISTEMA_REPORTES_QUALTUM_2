# Sistema de Reportes QUALTUM

Sistema web desarrollado en PHP y MySQL/MariaDB para el registro, control, firma y descarga en PDF de reportes de inspección.

Funcionalidades principales
- Inicio de sesión con roles (**inspector** y **supervisor**).
- Registro de usuarios e inspectores.
- Gestión de áreas, líneas y partes inspeccionadas.
- Registro y actualización de reportes (piezas OK, scrap, horarios, condiciones).
- Firma de reportes por parte del supervisor.
- Descarga de reportes en formato PDF (`descargar_pdf.php`).
- Control de sesiones y cierre de sesión (`logout.php`).

Tecnologías utilizadas
- **Backend:** PHP 8
- **Base de datos:** MySQL / MariaDB (`qualtum`)
- **Frontend:** HTML, CSS, JavaScript
- **Generación de PDF:** FPDF / PHP

Estructura del proyecto
```text
SISTEMA_REPORTES_QUALTUM_2/
├── assets/               # Recursos estáticos (CSS, JS, imágenes, firmas)
├── controllers/          # Lógica de controladores
├── database/
│   └── qualtum.sql       # Script de estructura y datos de la base de datos
├── includes/             # Conexión a BD y funciones comunes
├── views/                # Vistas del sistema
├── descargar_pdf.php     # Generación/descarga de reportes en PDF
├── index.php             # Página principal / login
├── logout.php            # Cierre de sesión
└── registro.php          # Registro de usuarios
