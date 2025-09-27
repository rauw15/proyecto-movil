# 📸 Instrucciones para Capturas de Pantalla

## 🎯 **Pantallas a Capturar**

Para completar el reporte técnico, necesitas capturar las siguientes pantallas de la aplicación:

---

## 1. **Pantalla Principal con Carrusel** 🎠

### **Elementos a mostrar:**
- ✅ Header con título romántico "Nuestros Recuerdos"
- ✅ Subtítulo "Cada momento contigo es especial"
- ✅ Estadísticas (Total, Favoritos, Amor)
- ✅ Carrusel horizontal con indicadores dinámicos
- ✅ Primera tarjeta del carrusel visible
- ✅ Botón "Sorpresa" en la parte inferior
- ✅ Gradiente de fondo romántico

### **Cómo capturar:**
1. Ejecutar la aplicación: `flutter run`
2. Esperar a que cargue completamente
3. Asegurarse de que esté en la primera página del carrusel
4. Capturar toda la pantalla

---

## 2. **Navegación del Carrusel** 📱

### **Elementos a mostrar:**
- ✅ Indicadores de página cambiados (página activa más ancha)
- ✅ Diferente tarjeta visible en el carrusel
- ✅ Transición suave entre páginas

### **Cómo capturar:**
1. Deslizar hacia la izquierda para cambiar de página
2. Capturar cuando los indicadores muestren la página activa
3. Mostrar una tarjeta diferente en el carrusel

---

## 3. **Modal de Detalles Deslizable** 📋

### **Elementos a mostrar:**
- ✅ Modal abierto desde abajo
- ✅ Handle de arrastre visible
- ✅ Imagen grande del recuerdo
- ✅ Título y fecha del recuerdo
- ✅ Descripción completa
- ✅ Botón de favorito (con o sin animación)
- ✅ Botón "Cerrar" al final

### **Cómo capturar:**
1. Tocar cualquier tarjeta del carrusel
2. Esperar a que el modal se abra completamente
3. Capturar el modal en su estado expandido
4. Asegurarse de que se vea el contenido completo

---

## 4. **Sistema de Favoritos** ❤️

### **Elementos a mostrar:**
- ✅ Corazón vacío (no favorito)
- ✅ Corazón lleno (favorito) - rojo
- ✅ Animación de latido al marcar como favorito
- ✅ Cambio visual en la tarjeta cuando es favorito

### **Cómo capturar:**
1. Hacer doble tap en una tarjeta para marcar como favorito
2. Capturar durante la animación de latido
3. Mostrar el corazón lleno después de la animación
4. Capturar el cambio visual en la tarjeta

---

## 5. **Botón de Sorpresa y Confetti** 🎉

### **Elementos a mostrar:**
- ✅ Botón "Sorpresa" antes de presionar
- ✅ Efecto de confetti activo
- ✅ Mensaje romántico mostrado
- ✅ Colores vibrantes del confetti

### **Cómo capturar:**
1. Presionar el botón "Sorpresa"
2. Capturar inmediatamente cuando aparezca el confetti
3. Mostrar el mensaje romántico
4. Capturar los colores del confetti

---

## 6. **Estados de Carga y Error** ⏳

### **Elementos a mostrar:**
- ✅ Indicador de carga inicial
- ✅ Estado de carga con spinner rosa
- ✅ Mensaje de error (si aplica)

### **Cómo capturar:**
1. Reiniciar la aplicación
2. Capturar durante la pantalla de carga
3. Mostrar el spinner con colores románticos

---

## 7. **Responsive Design** 📐

### **Elementos a mostrar:**
- ✅ Aplicación en orientación vertical
- ✅ Aplicación en orientación horizontal (si es posible)
- ✅ Adaptación del layout

### **Cómo capturar:**
1. Rotar el dispositivo o emulador
2. Capturar en ambas orientaciones
3. Mostrar cómo se adapta el diseño

---

## 📱 **Herramientas Recomendadas**

### **Para Emulador Android:**
- Usar `Ctrl + S` en Android Studio
- O usar el botón de captura en el emulador

### **Para Dispositivo Real:**
- Usar la función nativa de captura de pantalla
- O usar herramientas como ADB

### **Para Web:**
- Usar `Ctrl + Shift + S` en Chrome
- O herramientas de desarrollador

---

## 🎨 **Recomendaciones de Captura**

### **Calidad:**
- ✅ Resolución alta (1080p o superior)
- ✅ Buena iluminación
- ✅ Sin elementos externos (notificaciones, etc.)

### **Contenido:**
- ✅ Mostrar la funcionalidad completa
- ✅ Incluir animaciones en progreso
- ✅ Capturar estados diferentes

### **Organización:**
- ✅ Nombrar archivos descriptivamente
- ✅ Usar formato PNG para mejor calidad
- ✅ Incluir descripción de cada captura

---

## 📁 **Estructura de Archivos Sugerida**

```
capturas/
├── 01_pantalla_principal.png
├── 02_carrusel_navegacion.png
├── 03_modal_detalles.png
├── 04_sistema_favoritos.png
├── 05_boton_sorpresa.png
├── 06_estados_carga.png
└── 07_responsive_design.png
```

---

## 🚀 **Comandos Útiles**

```bash
# Ejecutar la aplicación
flutter run

# Ejecutar en modo release (mejor performance)
flutter run --release

# Ejecutar en web
flutter run -d chrome

# Limpiar y reconstruir
flutter clean && flutter pub get
```

---

## 📝 **Notas para el Reporte**

### **Incluir en cada captura:**
1. **Descripción breve** de lo que se muestra
2. **Funcionalidad destacada** en la imagen
3. **Tecnología utilizada** (Provider, animaciones, etc.)
4. **Beneficio para el usuario**

### **Ejemplo de descripción:**
> *"Captura 1: Pantalla principal mostrando el carrusel horizontal implementado con PageView, indicadores dinámicos con AnimatedContainer, y gradientes románticos. La aplicación utiliza Provider para gestionar el estado de los recuerdos de manera reactiva."*

---

**¡Recuerda capturar en diferentes momentos para mostrar las animaciones y transiciones en acción!** ✨
