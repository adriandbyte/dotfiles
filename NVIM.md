# Neovim: resumen de comandos y mapeos

Guía rápida de la configuración en `home/.config/nvim`, verificada con Neovim 0.12.4 a partir de los mapeos cargados en la instancia real.

- **`<leader>`** = `Espacio`
- **Espera entre teclas** (`timeoutlen`) = 500 ms
- **Modos:** `n` normal, `v` visual, `i` inserción, `t` terminal

## Lo más usado

| Tecla | Acción |
| --- | --- |
| `;f` | Buscar archivos |
| `;r` | Buscar texto en el proyecto (grep) |
| `\\` | Lista de buffers abiertos |
| `sf` | Explorador de archivos (Oil) |
| `;g` | Lazygit |
| `gd` / `gr` | Ir a la definición / ver referencias |
| `K` | Documentación del símbolo |
| `<leader>ca` | Acciones de código |
| `<leader>cr` | Renombrar símbolo |
| `<leader>f` | Formatear |

## Navegación y ventanas

| Tecla | Acción |
| --- | --- |
| `te` | Nueva pestaña |
| `<Tab>` / `<S-Tab>` | Pestaña siguiente / anterior |
| `ss` / `sv` | Dividir en horizontal / vertical |
| `sh` `sj` `sk` `sl` | Moverse a la ventana izquierda / abajo / arriba / derecha |
| `<C-m>` | Avanzar en la jumplist (sustituye a `<C-i>`, ocupado por `<Tab>`) |
| `<leader>j` | Abrir el `package.json` del proyecto en una ventana flotante (`q` o `<Esc>` para cerrar) |
| `<leader>bd` | Cerrar los buffers ocultos (omite los que tienen cambios sin guardar) |

## Edición

Estos mapeos cambian el comportamiento habitual de Vim.

| Tecla | Modo | Acción |
| --- | --- | --- |
| `x` | n | Borra el carácter sin tocar los registros |
| `dw` | n | Borra **hacia atrás** desde el cursor hasta el inicio de la palabra, sin tocar los registros |
| `<leader>p` / `<leader>P` | n | Pega lo último copiado (registro `0`), después / antes del cursor |
| `<leader>p` | v | Reemplaza la selección con lo último copiado |
| `<leader>c` / `<leader>C` | n, v | Cambia sin tocar los registros |
| `<leader>d` / `<leader>D` | n, v | Borra sin tocar los registros |
| `+` / `-` | n | Incrementa / decrementa un número |
| `<C-a>` | n | Selecciona todo el archivo |
| `<leader>o` / `<leader>O` | n | Nueva línea abajo / arriba sin continuar el comentario |

## Copiar rutas y código

| Tecla | Modo | Acción |
| --- | --- | --- |
| `<leader>yf` | n | Copia la ruta relativa con la línea (`ruta#L12`) |
| `<leader>yp` | n | Copia la ruta absoluta con la línea |
| `<leader>cc` | v | Copia la selección como bloque Markdown, con nombre de archivo y línea |

## LSP y diagnósticos

| Tecla | Modo | Acción |
| --- | --- | --- |
| `gd` | n | Ir a la definición |
| `gD` | n | Ir a la declaración |
| `gy` | n | Ir a la definición del tipo |
| `gr` | n | Ver referencias |
| `gI` | n | Ir al código fuente (con `vtsls`) o a la implementación (otros servidores) |
| `K` | n | Documentación flotante |
| `gK` | n | Ayuda de la firma |
| `<C-k>` | i | Ayuda de la firma |
| `<C-j>` | n | Siguiente diagnóstico |
| `<leader>ca` | n, v | Acciones de código |
| `<leader>cr` | n | Renombrar símbolo |
| `<leader>cR` | n | Renombrar archivo |
| `<leader>cl` | n | Información de los servidores LSP |
| `<leader>i` | n | Mostrar u ocultar las inlay hints en el buffer |
| `<leader>f` | n, v | Formatear |
| `]]` / `[[` | n, t | Siguiente / anterior referencia de la palabra bajo el cursor |

Neovim también trae de serie:

| Tecla | Acción |
| --- | --- |
| `[d` / `]d` | Diagnóstico anterior / siguiente |
| `[D` / `]D` | Primer / último diagnóstico |
| `<C-w>d` | Mostrar el diagnóstico bajo el cursor |
| `grn` `gra` `grr` `gri` `grt` `grx` | Renombrar, acción de código, referencias, implementación, tipo, ejecutar codelens |
| `gO` | Símbolos del documento |
| `gcc` / `gc` | Comentar línea / selección o movimiento |
| `gx` | Abrir la ruta o URL bajo el cursor |

## Buscadores (Snacks)

| Tecla | Acción |
| --- | --- |
| `;f` | Archivos (incluye ocultos) |
| `;r` | Grep (incluye ocultos) |
| `;;` | Reabrir el último buscador |
| `\\` | Buffers (si ya está visible, salta a su ventana, aunque esté en otra pestaña) |
| `;e` | Diagnósticos |
| `;c` | Llamadas entrantes (LSP) |
| `;n` | Notificaciones |
| `;h` | Cambios de git por hunks |

Dentro de un buscador:

| Tecla | Acción |
| --- | --- |
| `<CR>` | Abrir |
| `<C-s>` / `<C-v>` / `<C-t>` | Abrir en split / split vertical / pestaña |
| `<C-j>` / `<C-k>` | Bajar / subir en la lista |
| `<Tab>` / `<S-Tab>` | Marcar y bajar / subir |
| `<C-a>` | Marcar todo |
| `<C-q>` | Enviar a la lista quickfix |
| `<C-f>` / `<C-b>` | Desplazar la vista previa |
| `<C-g>` | Alternar búsqueda en vivo |
| `<A-h>` / `<A-i>` | Mostrar ocultos / ignorados |
| `<A-p>` / `<A-m>` | Alternar vista previa / maximizar |
| `?` | Ayuda |
| `<Esc>` | Pasar a modo normal; en modo normal, cerrar |

## Git

| Tecla | Acción |
| --- | --- |
| `;g` | Lazygit (`e` abre el archivo en la ventana desde la que lo lanzaste) |
| `<leader>gb` | Blame de la línea |
| `<leader>gB` | Blame del archivo |
| `<leader>go` | Abrir el archivo tal como estaba en el commit que tocó la línea |
| `<leader>gs` | Stage o unstage del archivo completo |
| `<leader>gh` | Stage o unstage del hunk |
| `<leader>gd` | Alternar la vista de diferencias de MiniDiff |
| `]c` / `[c` | Hunk siguiente / anterior |
| `]H` / `[H` | Último / primer hunk |
| `gh` | Aplicar hunks (en n y v; también objeto de texto en modo operador) |
| `gH` | Revertir hunks (en n y v) |

Enlaces al repositorio, con `:GitLink`:

| Comando | Acción |
| --- | --- |
| `:GitLink` | Copia el enlace permanente |
| `:GitLink!` | Abre el enlace en el navegador |
| `:GitLink blame` | Copia el enlace al blame |
| `:GitLink default_branch` | Copia el enlace en la rama principal |
| `:GitLink current_branch` | Copia el enlace en la rama actual |

## CodeDiff

| Tecla | Acción |
| --- | --- |
| `<leader>dv` | Abrir CodeDiff |
| `<leader>dh` | Historial del archivo actual |
| `<leader>dH` | Historial del repositorio |

Dentro de la vista de CodeDiff (`g?` muestra la ayuda):

| Tecla | Acción |
| --- | --- |
| `]c` / `[c` | Hunk siguiente / anterior |
| `]f` / `[f` | Archivo siguiente / anterior |
| `do` / `dp` | Traer / enviar el cambio |
| `<leader>hs` / `<leader>hu` / `<leader>hr` | Stage / unstage / descartar hunk |
| `-` | Stage o unstage del archivo |
| `<leader>e` / `<leader>b` | Enfocar / alternar el explorador |
| `gc` | Alternar el modo compacto |
| `t` | Cambiar la disposición |
| `gf` | Abrir el archivo en la pestaña anterior |
| `q` | Salir |

En el explorador de CodeDiff:

| Tecla | Acción |
| --- | --- |
| `<CR>` | Seleccionar |
| `S` / `U` | Stage / unstage de todo |
| `X` | Restaurar |
| `R` | Refrescar |
| `i` | Cambiar entre lista y árbol |

Resolución de conflictos:

| Tecla | Acción |
| --- | --- |
| `]x` / `[x` | Conflicto siguiente / anterior |
| `<leader>co` / `<leader>ct` / `<leader>cb` | Aceptar actual / entrante / ambos |
| `<leader>cO` / `<leader>cT` / `<leader>cB` | Aceptar todos: actual / entrante / ambos |
| `<leader>cx` / `<leader>cX` | Descartar / descartar todos |

## Explorador de archivos (Oil)

Se abre con `sf`. Los archivos se editan como texto y los cambios se aplican al guardar.

| Tecla | Acción |
| --- | --- |
| `<CR>` | Abrir |
| `h` o `-` | Ir al directorio padre |
| `_` | Ir al directorio de trabajo |
| `q` o `<C-c>` | Cerrar |
| `<C-s>` / `<C-h>` / `<C-t>` | Abrir en split vertical / split horizontal / pestaña |
| `<C-p>` | Vista previa |
| `<C-l>` | Refrescar |
| `` ` `` / `g~` | Cambiar el directorio de trabajo / el de la pestaña |
| `gs` | Cambiar el orden |
| `g.` | Mostrar u ocultar archivos ocultos |
| `gx` | Abrir con la aplicación del sistema |
| `g\` | Mostrar u ocultar la papelera |
| `g?` | Ayuda |

## Autocompletado (blink.cmp)

| Tecla | Acción |
| --- | --- |
| `<CR>` | Aceptar |
| `<C-y>` | Seleccionar y aceptar |
| `<C-n>` / `<C-p>` o `<Down>` / `<Up>` | Elemento siguiente / anterior |
| `<C-Space>` | Mostrar el menú o la documentación |
| `<C-e>` | Cancelar |
| `<C-f>` / `<C-b>` | Desplazar la documentación |
| `<Tab>` / `<S-Tab>` | Campo siguiente / anterior del snippet |

En la línea de comandos: `<Tab>` / `<S-Tab>` navegan, `<C-y>` acepta y `<C-e>` cancela. Las flechas izquierda y derecha mueven el cursor con normalidad.

## Copilot (modo inserción)

Las sugerencias aparecen solas.

| Tecla | Acción |
| --- | --- |
| `<C-l>` | Aceptar la sugerencia |
| `<M-l>` | Aceptar una palabra |
| `<M-S-l>` | Aceptar una línea |
| `<M-]>` / `<M-[>` | Sugerencia siguiente / anterior |
| `<C-]>` | Descartar |
| `<M-CR>` | Abrir el panel de Copilot |

## Comandos

| Comando | Acción |
| --- | --- |
| `:ToggleFormatter` | Activa o desactiva el formateo al guardar en este buffer (`<leader>f` sigue funcionando) |
| `:ConformInfo` | Estado de los formateadores |
| `:CodeDiff` | Abre CodeDiff |
| `:Trouble diagnostics toggle` | Abre o cierra el panel de diagnósticos de Trouble |
| `:TodoQuickFix` / `:TodoLocList` / `:TodoTrouble` | Lista los comentarios `TODO`, `FIX`, `HACK`, `WARN`, `PERF`, `NOTE` y `TEST` |
| `:Mason` | Gestor de herramientas externas |
| `:MasonToolsInstall` / `:MasonToolsUpdate` | Instala / actualiza las herramientas de la lista |
| `:TSUpdate` | Actualiza los parsers de Treesitter |
| `:HighlightColors` | Controla el resaltado de colores en el código |
| `:Copilot` | Controla Copilot (por ejemplo, `:Copilot auth`) |
| `:Oil` | Abre Oil en la ventana actual |
| `:Inspect` / `:InspectTree` | Inspecciona el resaltado / el árbol de Treesitter |

## Cómo está montada

**Estructura**

| Ruta | Contenido |
| --- | --- |
| `init.lua` | Punto de entrada |
| `lua/craftzdog/config/` | Opciones, mapeos, autocomandos y comandos |
| `lua/craftzdog/plugins/init.lua` | Lista de plugins |
| `lua/craftzdog/plugins/keymaps.lua` | Mapeos de plugins |
| `lua/craftzdog/utils/` | Funciones propias |
| `after/lsp/` | Ajustes por servidor LSP |
| `lua/craftzdog/plugins/local.lua` | Plugins solo de esta máquina (opcional, ignorado por git) |

**Instalación y actualización**

- `~/.config/nvim` apunta a esta carpeta del repo, así que los cambios en Lua solo requieren reiniciar Neovim, sin `rebuild.sh`.
- Los plugins usan `vim.pack`, el gestor nativo de Neovim 0.12, en lugar de lazy.nvim. Se actualizan con `:lua vim.pack.update()`.
- Neovim y `tree-sitter` se instalan con Nix desde `home.nix`.

**Plugins**

| Área | Plugins |
| --- | --- |
| Interfaz | solarized-osaka (estilo `vivid`, igual que craftzdog), lualine, incline, snacks, mini.icons, tiny-cmdline, codediff, trouble |
| Edición | blink.cmp, conform, nvim-treesitter, mini.pairs, mini.diff, todo-comments, nvim-highlight-colors |
| Git | gitsigns, gitlinker |
| LSP | nvim-lspconfig, mason, mason-tool-installer |
| Utilidades | oil, copilot.lua |

**LSP activados:** `eslint`, `oxlint`, `lua_ls`, `cssls`, `vtsls`, `tailwindcss`, `glsl_analyzer` y `rust_analyzer`.

**Formateo (al guardar)**

| Tipo de archivo | Formateador |
| --- | --- |
| JS, TS, JSON, CSS, SCSS, Less, HTML, Markdown, YAML | `oxfmt` si el proyecto tiene `.oxfmtrc`; si no, `prettierd` o `prettier` |
| Lua | `stylua` |
| Shell | `shfmt` |
| Fish | `fish_indent` |

**Opciones destacadas**

- Números de línea relativos, sin ajuste de línea e indentación de 2 espacios.
- El ratón está **desactivado** y el portapapeles del sistema está integrado.
- El historial de deshacer persiste en `~/.cache/nvim/undodir` y no hay archivos swap.
- El guion cuenta como parte de la palabra, así que `w` y `*` tratan `foo-bar` como una sola.
- Los pliegues usan Treesitter y empiezan abiertos.

## Cuidado con estas teclas

- **`<leader>caw` no cambia una palabra:** `<leader>ca` abre las acciones de código. `<leader>ciw` sí funciona.
- **`<leader>dh`, `<leader>dH` y `<leader>dv`** abren CodeDiff en lugar de borrar con ese movimiento.
- **`<C-m>` y `<Enter>`:** en terminales que no los distinguen, pulsar `<Enter>` en modo normal también avanza en la jumplist.
- **`gr`** espera 500 ms antes de actuar, porque también existen `grr`, `grn` y otros.
- **`s`, `t` y `;`** nativos también esperan 500 ms, porque son prefijo de mapeos propios.
- **`]]` y `[[`** también están activos en modo terminal, incluido Lazygit.
