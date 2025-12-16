#!/bin/bash

echo "============================================"
echo "  Blog de Café - Visualización del Proyecto"
echo "============================================"
echo ""
echo "Iniciando servidor local en el puerto 8000..."
echo ""
echo "Accede al proyecto en:"
echo "  → http://localhost:8000"
echo ""
echo "Páginas disponibles:"
echo "  → http://localhost:8000/index.html (Inicio)"
echo "  → http://localhost:8000/nosotros.html (Nosotros)"
echo "  → http://localhost:8000/cursos.html (Cursos)"
echo "  → http://localhost:8000/contacto.html (Contacto)"
echo ""
echo "Presiona Ctrl+C para detener el servidor"
echo "============================================"
echo ""

python3 -m http.server 8000
