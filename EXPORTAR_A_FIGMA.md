# 📤 Cómo Exportar este Proyecto a Figma

## Paso 1: Preparar las Imágenes

Todas las imágenes necesarias están en la carpeta `/img`:

```bash
img/
  ├── banner.jpg         # Header background (todas las páginas)
  ├── blog1.jpg          # Entrada: Tipos de Grano
  ├── blog2.jpg          # Entrada: Recetas
  ├── blog3.jpg          # Entrada: Beneficios
  ├── nosotros.jpg       # Página Nosotros
  ├── contacto.jpg       # Formulario contacto
  ├── curso1.jpg         # Curso: Extracción
  ├── curso2.jpg         # Curso: Tostar y Moler
  └── curso3.jpg         # Curso: Recetas Principiantes
```

**Acción:** Importa todas estas imágenes a Figma antes de empezar a diseñar.

---

## Paso 2: Configurar Estilos de Color

En Figma, crea estos Color Styles:

1. **Primary/Brown** → `#784D3C`
2. **Neutral/Black** → `#000000`
3. **Neutral/White** → `#FFFFFF`
4. **Neutral/Gray** → `#E1E1E1`

**Ruta en Figma:** Clic derecho en un color → Create Style

---

## Paso 3: Configurar Estilos de Texto

### Importar Fuentes
1. Ve a `Text` → `Font` en Figma
2. Busca e instala:
   - **PT Sans** (Regular 400 y Bold 700)
   - **Open Sans** (Regular 400)

### Crear Text Styles

| Nombre del Style | Fuente | Tamaño | Peso | Line Height |
|------------------|--------|--------|------|-------------|
| Heading/H1 | PT Sans | 48px | 400 | 120% |
| Heading/H2 | PT Sans | 40px | 400 | 120% |
| Heading/H3 | PT Sans | 32px | 400 | 120% |
| Heading/H4 | PT Sans | 28px | 400 | 120% |
| Body/Regular | Open Sans | 16px | 400 | 200% |
| Navigation/Link | PT Sans | 18px | 400 | Normal |
| Button/Text | PT Sans | 18px | 700 | Normal |

**Ruta en Figma:** Selecciona texto → Clic en los 4 puntos → Create Style

---

## Paso 4: Crear Componentes Base

### Componente 1: Botón Primario
```
Nombre: Button/Primary
Tipo: Component
```
- Rectángulo: 
  - Fill: `#000000`
  - Padding: 10px arriba/abajo, 30px izq/der
  - Auto Layout: Horizontal, Hug contents
- Texto: 
  - "LEER ENTRADA" (ejemplo)
  - Color: `#FFFFFF`
  - Style: Button/Text

**Propiedades:**
- Agregar propiedad Text para cambiar el label
- Agregar variante Hover (opcional)

### Componente 2: Botón Secundario
```
Nombre: Button/Secondary
Tipo: Component
```
- Igual que primario pero:
  - Fill: `#784D3C`

**Tip:** Puedes crear Button/Primary y luego hacer una variante para Secondary

### Componente 3: Logo
```
Nombre: Logo
Tipo: Component
```
- Texto compuesto:
  - "Blog" (PT Sans Regular 48px)
  - "DeCafé" (PT Sans Bold 48px)
- Color: Variable (blanco en header/footer)

### Componente 4: Tarjeta de Entrada de Blog
```
Nombre: Card/BlogEntry
Tipo: Component
Auto Layout: Vertical, Space Between
Gap: 16px
```
- Frame contenedor
  - Imagen placeholder (16:9 ratio recomendado)
  - Frame de contenido:
    - H4: Título
    - P: Descripción
    - Button/Primary
  - Border Bottom: 1px solid `#E1E1E1`

### Componente 5: Widget de Curso
```
Nombre: Card/CourseWidget
Tipo: Component
Auto Layout: Vertical
Gap: 12px
```
- H4: Título del curso
- Text Label "Precio: " + Text "Gratis"
- Text Label "Cupo: " + Text "20"
- Button/Secondary
- Border Bottom: 1px `#E1E1E1`

---

## Paso 5: Crear Frames para las Páginas

### Configuración de Frames

**Desktop:**
- Nombre: "Desktop/[NombrePágina]"
- Width: 1440px
- Height: Auto

**Mobile:**
- Nombre: "Mobile/[NombrePágina]"
- Width: 375px
- Height: Auto

### Layout Grid (para Desktop)
1. Selecciona el frame
2. Clic derecho → Layout Grid → Agregar
3. Configurar:
   - Type: Columns
   - Count: 12
   - Margin: 120px (deja 1200px en el centro)
   - Gutter: 20px

---

## Paso 6: Construir el Header

```
┌─────────────────────────────────────────┐
│ [Imagen: banner.jpg como background]   │
│                                         │
│  ┌──────────────────────────────────┐   │
│  │ [Logo]        [Nav: 3 links]    │   │ ← Barra
│  └──────────────────────────────────┘   │
│                                         │
│         [H2: Blog de café...]           │ ← Header Texto
│         [P: Aprende de expertos]        │
│                                         │
└─────────────────────────────────────────┘
```

**Estructura:**
1. Frame principal (600px altura)
2. Imagen de fondo: banner.jpg (Fill → Image)
3. Barra (Auto Layout horizontal, Space Between):
   - Logo (izquierda)
   - Navegación (derecha, 3 links con gap 20px)
   - Padding top: 40px
4. Header Texto (centrado, margin-top 150px desktop):
   - H2
   - P

**Colores:** Todo texto en blanco

---

## Paso 7: Construir las Páginas

### Página 1: Index

**Estructura:**
```
Frame "Desktop/Index"
├── Header Component
├── Contenedor Principal (Auto Layout Horizontal)
│   ├── Blog Section (2fr)
│   │   ├── H3: "Nuestro Blog"
│   │   ├── Card/BlogEntry (x3)
│   ├── Sidebar (1fr)
│   │   ├── H3: "Nuestros Cursos"
│   │   └── Card/CourseWidget (x2)
└── Footer Component
```

**Grid:** Usar Auto Layout con distribution `Space Between` o Grid de 2 columnas

### Página 2: Nosotros

```
Frame "Desktop/Nosotros"
├── Header Component
├── Contenedor
│   ├── H3: "Sobre Nosotros" (centrado)
│   └── Grid 2 columnas
│       ├── Imagen nosotros.jpg
│       └── Texto (2 párrafos)
└── Footer Component
```

### Página 3: Cursos

```
Frame "Desktop/Cursos"
├── Header Component
├── Contenedor
│   ├── H3: "Nuestros Próximos Cursos"
│   └── Lista de cursos
│       ├── Card/CourseComplete (x3)
│       │   ├── Imagen (1fr)
│       │   └── Info (2fr)
└── Footer Component
```

**Card/CourseComplete:** Similar a BlogEntry pero con layout horizontal

### Página 4: Contacto

```
Frame "Desktop/Contacto"
├── Header Component
├── Contenedor
│   ├── H3: "Contacto" (centrado)
│   ├── Background Image (contacto.jpg, 400px altura)
│   └── Formulario (overlap -50px sobre imagen)
│       ├── Frame blanco con padding 50px
│       ├── Campo: Nombre
│       ├── Campo: Email
│       ├── Campo: Mensaje (textarea)
│       └── Button/Primary: "ENVIAR"
└── Footer Component
```

**Tip para overlap:** Usa posición absoluta o negative margin en Auto Layout

---

## Paso 8: Footer

Similar a Header Barra pero:
- Background: `#000000`
- Altura: Auto
- Padding: 40px arriba, 30px abajo

```
┌─────────────────────────────────────────┐
│ Background: Black                       │
│  ┌──────────────────────────────────┐   │
│  │ [Logo]        [Nav: 3 links]    │   │
│  └──────────────────────────────────┘   │
└─────────────────────────────────────────┘
```

---

## Paso 9: Hacer Responsive (Mobile)

Para cada página Desktop, crea versión Mobile:

**Cambios principales:**
1. Width: 375px
2. Stack vertical (cambiar Auto Layout a Vertical)
3. Barra: Logo arriba, Nav abajo (vertical)
4. Blog + Sidebar: Stack vertical
5. Grids de 2 columnas → 1 columna

**Tip:** Usa Constraints y Auto Layout para facilitar el proceso

---

## Paso 10: Prototipar Navegación

1. Cambia a modo Prototype (esquina superior derecha)
2. Conecta los enlaces:
   - "Nosotros" → Frame Nosotros
   - "Cursos" → Frame Cursos
   - "Contacto" → Frame Contacto
   - Logo → Frame Index
3. Animation: Instant o Dissolve
4. Haz lo mismo para todas las páginas

**Probar:** Clic en Play (▶️) para ver el prototipo interactivo

---

## Paso 11: Exportar Assets

Si necesitas exportar imágenes desde Figma:

1. Selecciona el frame/componente
2. Panel derecho → Export
3. Configurar:
   - Format: JPG (para fotos) o PNG (para UI)
   - Size: 1x, 2x (retina)
4. Export

---

## Checklist Final

### Colores
- [ ] #784D3C (Primary Brown)
- [ ] #000000 (Black)
- [ ] #FFFFFF (White)
- [ ] #E1E1E1 (Gray)

### Fuentes
- [ ] PT Sans (400, 700)
- [ ] Open Sans (400)

### Text Styles
- [ ] H1, H2, H3, H4
- [ ] Body, Navigation, Button

### Componentes
- [ ] Button/Primary
- [ ] Button/Secondary
- [ ] Logo
- [ ] Card/BlogEntry
- [ ] Card/CourseWidget
- [ ] Card/CourseComplete
- [ ] Header
- [ ] Footer

### Páginas Desktop
- [ ] Desktop/Index
- [ ] Desktop/Nosotros
- [ ] Desktop/Cursos
- [ ] Desktop/Contacto

### Páginas Mobile
- [ ] Mobile/Index
- [ ] Mobile/Nosotros
- [ ] Mobile/Cursos
- [ ] Mobile/Contacto

### Prototipo
- [ ] Navegación entre páginas
- [ ] Hover states en botones (opcional)

---

## 🎯 Tips Profesionales

1. **Nombrado consistente:** Usa "/" para jerarquías (ej: "Button/Primary")
2. **Auto Layout everywhere:** Facilita ajustes y responsive
3. **Constraints:** Configura left/right constraints en contenedores
4. **Reusabilidad:** Usa componentes e instancias, no copies/pegues
5. **Organización:** Agrupa frames en páginas diferentes
6. **Comentarios:** Usa notas en Figma para especificaciones

---

## 📚 Recursos Útiles

- [Auto Layout en Figma](https://www.figma.com/best-practices/creating-dynamic-designs-with-auto-layout/)
- [Componentes y Variantes](https://help.figma.com/hc/en-us/articles/360038662654-Guide-to-components-in-Figma)
- [Grids y Layout](https://help.figma.com/hc/en-us/articles/360040450513-Create-layout-grids-with-grids-columns-and-rows)

---

¡Ahora tienes todo lo necesario para recrear este proyecto en Figma! 🎨
