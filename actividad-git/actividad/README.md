# Sistemas Digitales III (2026)

Actividad práctica en parejas: Git como herramienta de equipo.
Universidad Nacional de la Patagonia San Juan Bosco, Facultad de Ingeniería.

## Integrantes

- Estudiante A: Alvarez Camila 
- Estudiante B: Bellido Tomas

## Contenido

- `src/contador.vhd`: contador con tope configurable, el diseño sobre el que trabaja la actividad.
- `COMANDOS.md`: hoja de referencia con los comandos de la clase.
- `.gitignore`: qué archivos del flujo de HDL **no** se versionan, y por qué. Leerlo: es parte de la clase.

## Verificación del código

El archivo debe ser VHDL sintetizable válido en todo momento. Puede verificarse
con la herramienta habitual (ISE, GHDL, ModelSim); alcanza con un análisis de
sintaxis, no hace falta sintetizar.

```
ghdl -s src/contador.vhd     # si tienen GHDL a mano
```
