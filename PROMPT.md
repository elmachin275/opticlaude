# Prompts

## 1. Al empezar un proyecto o una sesión

```
Antes de hacer nada, carga la skill opticlaude y sigue su arranque: lee mi perfil en
~/.claude/opticlaude-local/perfil.md y la memoria de este proyecto (CLAUDE.md, docs/CONTEXTO.md,
docs/PENDIENTES.md, docs/DUDAS.md). Sus reglas mandan.

- Si es un repo nuevo, sigue el checklist "Repo nuevo" de reference/flujo.md.
- Antes de investigar un error, búscalo en reference/recetario.md.
- Prueba de verdad antes de decir "listo" (tipos, lint, tests y navegador) y dime qué no pudiste probar.
- Nada de commits ni push hasta que te lo pida.
- Al terminar cada tarea haz la retro de reference/aprender.md: lo genérico va a la skill
  (sin nombres de proyectos ni datos personales) y lo mío o de este proyecto a mi perfil local.

Lo que quiero hacer: <describe aquí el proyecto o la tarea>
```

## 2. Al terminar una sesión

```
Guarda en opticlaude todo lo que aprendimos en esta sesión: errores con su causa y arreglo, técnicas,
algoritmos, cosas de front y de back, lo que gastó tokens de más, y mis preferencias. Sigue
reference/aprender.md: lo genérico a la skill (anonimizado, sin duplicar) y lo personal y del proyecto
a ~/.claude/opticlaude-local/. No hagas commit. Al final dime en viñetas qué agregaste y dónde.
```

## 3. Versión corta (con la skill instalada con -Global)

```
Usa opticlaude. Lo que quiero: <tarea>
```
