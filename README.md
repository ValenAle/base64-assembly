# ⚙️ Base64 Codec (Intel x86_64 Assembly)

Codificador y decodificador **Base64** implementado en **Assembler Intel x86_64**. El programa procesa secuencias binarias y cadenas de caracteres imprimibles directamente en memoria, aplicando operaciones a nivel de bits y mapeo por tabla de índices.

![Assembly](https://img.shields.io/badge/Assembly-x86__64-007AAC?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

---

## Funcionalidades principales

* **Codificación (Binario → Base64):** Toma una secuencia binaria ubicada en memoria (múltiplo de 3 bytes), agrupa de a 24 bits, los divide en 4 bloques de 6 bits y los traduce a caracteres imprimibles Base64 (`A-Z`, `a-z`, `0-9`, `+`, `/`), guardando el resultado en el espacio de memoria reservado.
* **Decodificación (Base64 → Binario):** Realiza el proceso inverso tomando grupos de 4 caracteres imprimibles ubicados en memoria para reconstruir los 3 bytes binarios originales y almacenarlos en el buffer de salida.

---

## Conceptos técnicos aplicados

* **Arquitectura Intel x86_64:** Manejo directo de registros, direccionamiento de memoria y buffers estáticos.
* **Operaciones a nivel de bits (*Bitwise*):** Desplazamientos (*shifts*) y máscaras lógicas para empaquetar y desempaquetar bloques de 24 bits entre formatos de 8 y 6 bits.
* **Tablas de búsqueda (*Lookup Tables*):** Conversión eficiente entre índices de 6 bits y su carácter ASCII correspondiente en la tabla Base64.

---

## Cómo compilar y ejecutar

```bash
# Clonar el repositorio
git clone [https://github.com/ValenAle/base64-assembly.git](https://github.com/ValenAle/base64-assembly.git)
cd base64-assembly

# Ensamblar con NASM
nasm -f elf64 tpf.asm -o tpf.o

# Linkear con GCC
gcc -no-pie tpf.o -o base64_codec

# Ejecutar
./base64_codec
```

## 👥 Trabajo en equipo

Proyecto desarrollado en equipo de 2 personas utilizando Git para el control de versiones y división de tareas.
* **Mi aporte:** Implementación de la rutina de decodificación en Intel x86_64, manipulación de bits para el mapeo con la tabla Base64 y validación de resultados en memoria.
