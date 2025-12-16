# Especificaciones de Diseño - Blog de Café para Figma

## 📋 Información General

**Nombre del Proyecto:** BlogDeCafé  
**Tipo:** Blog de café con cursos y talleres  
**Páginas:** 5 (Inicio, Nosotros, Cursos, Contacto, Entrada)

---

## 🎨 Paleta de Colores

```
Primary Color:    #784D3C (Marrón café)
Background Gray:  #E1E1E1
White:            #FFFFFF
Black:            #000000
```

**Uso de colores:**
- **#784D3C**: Botones secundarios, elementos de acento
- **#000000**: Botones primarios, footer, textos principales
- **#FFFFFF**: Textos en header/footer, fondos de tarjetas
- **#E1E1E1**: Bordes, separadores

---

## 🔤 Tipografía

### Fuentes
- **Headings (H1-H4):** PT Sans (Google Fonts)
  - Regular (400)
  - Bold (700)
  
- **Párrafos y cuerpo:** Open Sans (Google Fonts)
  - Regular

### Tamaños de Fuente (Base: 10px)

| Elemento | Tamaño | Weight | Familia |
|----------|--------|--------|---------|
| H1 | 48px | 400/700 | PT Sans |
| H2 | 40px | 400 | PT Sans |
| H3 | 32px | 400 | PT Sans |
| H4 | 28px | 400 | PT Sans |
| Body Text | 16px | 400 | Open Sans |
| Nav Links | 18px | 400 | PT Sans |
| Button Text | 18px | 700 | PT Sans |

**Line Height:** 
- Headings: 1.2
- Body: 2.0

---

## 📐 Layout y Espaciado

### Contenedor Principal
- **Max-width:** 1200px
- **Width:** 90%
- **Margin:** 0 auto (centrado)

### Breakpoints Responsive
- **Mobile:** < 768px
- **Desktop:** ≥ 768px

### Grid Systems

**Página Principal (Desktop):**
- 2 columnas: Blog (2fr) + Sidebar (1fr)
- Column gap: 40px

**Sobre Nosotros (Desktop):**
- 2 columnas iguales
- Column gap: 20px

**Cursos (Desktop):**
- 2 columnas: Imagen (1fr) + Info (2fr)
- Column gap: 20px

---

## 🧩 Componentes Principales

### 1. HEADER

**Dimensiones:**
- Altura: 600px
- Background: Imagen banner.jpg/banner.webp (cover, center center)

**Estructura:**
```
┌─────────────────────────────────────────────┐
│  Barra de navegación (padding-top: 40px)   │
│  ┌──────────────────────────────────────┐   │
│  │ Logo: Blog[DeCafé]    Nav Links      │   │
│  └──────────────────────────────────────┘   │
│                                              │
│         Header Texto (margin-top:           │
│              50px mobile / 150px desktop)   │
│    H2: "Blog de café con consejos y cursos" │
│    P: "Aprende de los expertos..."          │
└─────────────────────────────────────────────┘
```

**Estilos:**
- Texto del header: Color blanco, centrado
- Logo: 
  - "Blog" en weight 400
  - "DeCafé" en weight 700
- Nav links: Horizontal en desktop, vertical en mobile
- Gap entre links: 20px (desktop)

---

### 2. LOGO

**Texto:** Blog**DeCafé**
- "Blog": PT Sans Regular (400)
- "DeCafé": PT Sans Bold (700)
- Color: Blanco (#FFFFFF)

---

### 3. NAVEGACIÓN

**Links:** Nosotros | Cursos | Contacto

**Estilos:**
- Font: PT Sans, 18px
- Color: Blanco
- Display: Flex en desktop con gap de 20px
- Display: Block centrado en mobile

---

### 4. TARJETA DE ENTRADA DE BLOG

**Estructura:**
```
┌─────────────────────────────────────────┐
│  [Imagen del blog]                      │
│  (blog1.jpg/webp, blog2, blog3)         │
├─────────────────────────────────────────┤
│  H4: Título de la entrada               │
│  P: Descripción (Lorem ipsum...)        │
│  [Botón: "Leer Entrada"]                │
└─────────────────────────────────────────┘
```

**Estilos:**
- Border-bottom: 1px solid #E1E1E1
- Margin-bottom: 20px
- Última entrada sin borde
- Imagen: max-width 100%
- Lazy loading en imágenes

---

### 5. BOTONES

**Tipos:**

**Botón Primario:**
- Background: #000000
- Color: #FFFFFF
- Padding: 10px 30px
- Font: PT Sans Bold 18px
- Text-transform: Uppercase
- Margin-bottom: 20px

**Botón Secundario:**
- Background: #784D3C
- Color: #FFFFFF
- Padding: 10px 30px
- Font: PT Sans Bold 18px
- Text-transform: Uppercase
- Margin-bottom: 20px

**Estados:**
- Hover: cursor pointer
- Display: Block en mobile, inline-block en desktop

---

### 6. WIDGET DE CURSO (SIDEBAR)

**Estructura:**
```
┌─────────────────────────────────────┐
│  H4: Título del curso               │
│  Precio: [Gratis]                   │
│  Cupo: [20]                         │
│  [Botón Secundario: Más Info]      │
├─────────────────────────────────────┤
│  (siguiente curso)                  │
└─────────────────────────────────────┘
```

**Estilos:**
- List-style: none
- Border-bottom: 1px solid #E1E1E1
- Margin-bottom: 20px
- Labels (Precio, Cupo): PT Sans Bold, 20px
- Info: PT Sans Regular, 20px

---

### 7. TARJETA DE CURSO COMPLETA

**Estructura (Desktop):**
```
┌─────────────────────────────────────────────┐
│  [Imagen]  │  H4: Título                    │
│  (curso    │  Precio: [Gratis]              │
│   1/2/3    │  Cupo: [20]                    │
│   .jpg)    │  Descripción completa          │
└─────────────────────────────────────────────┘
```

**Estilos:**
- Grid: 1fr (imagen) + 2fr (info)
- Column gap: 20px
- Padding: 30px 0
- Border-bottom: 1px solid #E1E1E1
- Última sin borde

---

### 8. FOOTER

**Estructura:**
```
┌─────────────────────────────────────────┐
│  Background: #000000                    │
│  ┌──────────────────────────────────┐   │
│  │ Logo: Blog[DeCafé]    Nav Links  │   │
│  └──────────────────────────────────┘   │
│  Padding-bottom: 30px                   │
│  Margin-top: 40px                       │
└─────────────────────────────────────────┘
```

**Estilos:**
- Misma estructura que header (barra)
- Todos los textos en blanco

---

### 9. FORMULARIO DE CONTACTO

**Background Section:**
- Imagen: contacto.jpg
- Altura: 400px
- Background-size: cover

**Formulario:**
- Background: #FFFFFF
- Margin: -50px auto 0 auto (overlap con imagen)
- Width: 95%
- Padding: 50px

**Campos:**
```
┌─────────────────────────────────────┐
│  [Label]     [Input Field]          │
└─────────────────────────────────────┘
```

**Estilos de Campo:**
- Display: Flex
- Margin-bottom: 20px
- Label: 
  - Flex: 0 0 90px
  - Text-align: right
  - Padding-right: 20px
- Input/Textarea:
  - Flex: 1
  - Border: 1px solid #E1E1E1
- Textarea height: 200px

---

## 📄 Estructura de Páginas

### PÁGINA 1: INDEX (Inicio)

```
┌─────────────────────────────────────────┐
│           HEADER                        │
│  (Logo + Nav + Banner + Texto)          │
├─────────────────────────────────────────┤
│  ┌──────────────────┐  ┌──────────────┐│
│  │   BLOG           │  │  SIDEBAR     ││
│  │                  │  │              ││
│  │  H3: Nuestro Blog│  │ H3: Cursos   ││
│  │                  │  │              ││
│  │  - Entrada 1     │  │ Widget 1     ││
│  │  - Entrada 2     │  │ Widget 2     ││
│  │  - Entrada 3     │  │              ││
│  └──────────────────┘  └──────────────┘│
├─────────────────────────────────────────┤
│           FOOTER                        │
└─────────────────────────────────────────┘
```

---

### PÁGINA 2: NOSOTROS

```
┌─────────────────────────────────────────┐
│           HEADER                        │
├─────────────────────────────────────────┤
│  H3: Sobre Nosotros (centrado)          │
│                                         │
│  ┌──────────────┐  ┌──────────────┐    │
│  │  [Imagen     │  │  Texto       │    │
│  │   nosotros   │  │  descriptivo │    │
│  │   .jpg]      │  │  (2 párrafos)│    │
│  └──────────────┘  └──────────────┘    │
├─────────────────────────────────────────┤
│           FOOTER                        │
└─────────────────────────────────────────┘
```

---

### PÁGINA 3: CURSOS

```
┌─────────────────────────────────────────┐
│           HEADER                        │
├─────────────────────────────────────────┤
│  H3: Nuestros Próximos Cursos           │
│                                         │
│  ┌──────────────────────────────────┐   │
│  │ [Img] │ Curso 1 Info            │   │
│  ├──────────────────────────────────┤   │
│  │ [Img] │ Curso 2 Info            │   │
│  ├──────────────────────────────────┤   │
│  │ [Img] │ Curso 3 Info            │   │
│  └──────────────────────────────────┘   │
├─────────────────────────────────────────┤
│           FOOTER                        │
└─────────────────────────────────────────┘
```

**Cursos disponibles:**
1. Técnicas de extracción de café
2. Taller para Tostar y Moler Granos
3. 4 Recetas de Café para Principiantes

---

### PÁGINA 4: CONTACTO

```
┌─────────────────────────────────────────┐
│           HEADER                        │
├─────────────────────────────────────────┤
│  H3: Contacto (centrado)                │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │  Background Image (contacto.jpg)│    │
│  │         (400px altura)          │    │
│  └─────────────────────────────────┘    │
│       ┌──────────────────────────┐      │
│       │  FORMULARIO (overlap)    │      │
│       │  - Nombre                │      │
│       │  - Email                 │      │
│       │  - Mensaje               │      │
│       │  [Botón: Enviar]         │      │
│       └──────────────────────────┘      │
├─────────────────────────────────────────┤
│           FOOTER                        │
└─────────────────────────────────────────┘
```

---

## 🖼️ Imágenes Incluidas

### Imágenes del Proyecto:
1. **banner.jpg/webp** - Hero image del header (usado en todas las páginas)
2. **blog1.jpg/webp** - Tipos de Grano de Café
3. **blog2.jpg/webp** - 3 Deliciosas Recetas
4. **blog3.jpg/webp** - Beneficios del Café
5. **nosotros.jpg** - Imagen "Sobre Nosotros"
6. **contacto.jpg** - Background de formulario de contacto
7. **curso1.jpg** - Técnicas de extracción
8. **curso2.jpg** - Taller de tostado
9. **curso3.jpg** - Recetas para principiantes

**Nota:** Las imágenes están disponibles en formato .jpg y .webp (optimización web)

---

## 📱 Comportamiento Responsive

### Mobile (< 768px)
- Header texto: margin-top 50px
- Logo y navegación: centrados, stack vertical
- Blog: 1 columna
- Sidebar: debajo del blog, 1 columna
- Cursos: stack vertical (imagen arriba, info abajo)
- Sobre Nosotros: stack vertical
- Botones: display block, full-width

### Desktop (≥ 768px)
- Header texto: margin-top 150px
- Barra: flex, space-between
- Navegación: horizontal con gap
- Blog + Sidebar: grid 2fr + 1fr
- Cursos: grid horizontal (imagen + info)
- Sobre Nosotros: 2 columnas
- Botones: inline-block

---

## ✅ Checklist para Figma

### Configuración Inicial
- [ ] Crear artboards de 375px (mobile) y 1440px (desktop)
- [ ] Configurar grid: max-width 1200px, margins 5%
- [ ] Importar fuentes: PT Sans (400, 700) y Open Sans (400)
- [ ] Crear paleta de colores en Figma

### Estilos de Texto
- [ ] Crear Text Styles para H1, H2, H3, H4
- [ ] Crear Text Styles para body, nav links, buttons
- [ ] Configurar line-heights correspondientes

### Componentes a Crear
- [ ] Header (con variantes mobile/desktop)
- [ ] Logo
- [ ] Navegación
- [ ] Botón Primario
- [ ] Botón Secundario
- [ ] Tarjeta de Blog Entry
- [ ] Widget de Curso (sidebar)
- [ ] Tarjeta de Curso Completa
- [ ] Footer
- [ ] Formulario y campos de input

### Páginas
- [ ] Index (Inicio)
- [ ] Nosotros
- [ ] Cursos
- [ ] Contacto
- [ ] Entrada (página individual de blog)

### Assets
- [ ] Importar todas las imágenes del proyecto
- [ ] Organizar en frames/folders

---

## 🎯 Recomendaciones para Figma

1. **Auto Layout:** Usa Auto Layout para botones, navegación y tarjetas para facilitar responsive
2. **Components:** Crea componentes reutilizables para logo, botones, headers y footers
3. **Variants:** Crea variantes de botones (primario/secundario) y layouts (mobile/desktop)
4. **Constraints:** Configura constraints en elementos para comportamiento responsive
5. **Grids:** Usa layout grids para mantener consistencia en espaciado
6. **Naming:** Nombra capas claramente (ej: "Button/Primary", "Card/Blog Entry")

---

## 📝 Notas Adicionales

- El proyecto usa **Modernizr** para detectar soporte de WebP
- Implementa **lazy loading** en imágenes
- Usa **preload/prefetch** para optimización
- Normalize.css está incluido para reset de estilos
- Diseño mobile-first con progressive enhancement

---

## 🔗 Enlaces a Recursos

**Google Fonts:**
- PT Sans: https://fonts.google.com/specimen/PT+Sans
- Open Sans: https://fonts.google.com/specimen/Open+Sans

**Imágenes:** Todas disponibles en la carpeta `/img` del proyecto

---

**Última actualización:** Diciembre 2025  
**Versión:** 1.0
