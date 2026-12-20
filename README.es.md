# Rusty-Commander — gestor de archivos rápido de doble panel para Windows 11

[Русский](README.md) | [English](README.en.md) | **Español** | [Deutsch](README.de.md) | [Français](README.fr.md) | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

Rust + egui. Un único `.exe` portátil, sin instalación. Temas oscuro y claro, iconos y control con teclado y ratón.

## Funciones

Los nombres de comandos se traducen aquí como referencia; esto no implica que la interfaz de la aplicación esté traducida.

| Función | Uso |
|---|---|
| Dos paneles y pestañas | `Tab` o clic; `Ctrl+T` nueva pestaña, `Ctrl+W` cerrar, `Ctrl+Tab` siguiente; clic central en una carpeta para abrirla en una pestaña |
| Copias de seguridad | `Ctrl+P` → copia de seguridad programada |
| Reintentar copia | En una tarea local terminada, elija reintentar errores. Solo se repiten los archivos fallidos cuyo destino se conoce |
| Atajos y aspecto | `Ctrl+P` → teclas, columnas y colores: ocultar tipo/tamaño/fecha, colorear nombres por extensión y reasignar atajos |
| Ajuste «Balance» | Al iniciar por primera vez: tema claro, filas amplias y extensiones en los nombres. Los cambios de aspecto se aplican al Guardar. Nueva carpeta y Copiar actúan sobre el panel activo. Tras actualizar: `Ctrl+Shift+,` → aplicar Balance → Guardar; se mantienen escala y tamaño de letra |
| Modo compacto | `Ctrl+Shift+,` → modo compacto para pantallas pequeñas. En ventanas estrechas, la barra muestra iconos; al ampliarla vuelve al modo elegido. Discos y favoritos están disponibles en la paleta |
| Espacios de trabajo | `Ctrl+P` → espacios de trabajo: nombre y guarde las pestañas. Abrir un conjunto sustituye las pestañas de ambos paneles. Para archivos comprimidos y servidores se guarda la ruta de la carpeta local |
| Navegación | Flechas, `PgUp/PgDn`, `Home/End`, `Enter`, `Backspace`, `Alt+←/→`, botones laterales del ratón |
| Ir por nombre | Empiece a escribir |
| Seleccionar archivos | `Space` / `Insert`, `Shift+flechas`, `Ctrl/Shift+clic`, `Ctrl+A` |
| Tamaño de carpetas | `Space` calcula en segundo plano, como Total Commander; `Alt+Shift+Enter` calcula todas. Ordene por tamaño para localizar las grandes |
| Arrastrar con el Explorador | Arrastre archivos/carpetas desde el Explorador a un panel local o carpeta, compruebe el destino y elija copiar/mover. Hacia el Explorador se copia por defecto; para mover, mantenga `Shift` hasta salir de la ventana y soltar el ratón. El Explorador ejecuta la operación |
| Portapapeles del terminal | Clic derecho copia la selección; sin selección pega directamente desde el portapapeles de Windows |
| Versión | En la cabecera junto a GitHub y © Mikhail Bandurkin; en modo compacto, en la barra de comandos |
| Copiar / mover | `F5` / `F6` o arrastrar a una carpeta/al otro panel (`Shift` mueve). En segundo plano, con porcentaje, velocidad, tiempo restante y cancelación |
| Vista rápida | `Ctrl+Q` / `F3`: texto UTF-8/UTF-16/Windows-1251, imágenes, resumen de carpeta e inicio de archivos binarios |
| Duplicados | En una carpeta local: `Ctrl+P` → buscar archivos duplicados. Incluye archivos pequeños, compara byte a byte y permite copiar un informe; no elimina |
| Sincronización | `Ctrl+F10` abre la comparación. Guarde con un nombre el par de carpetas y sus ajustes para repetirla. Copiar plan lleva las acciones al portapapeles |
| Buscar archivos | `Alt+F7`: nombre parcial o máscara (`*.jpg`, `foto_20??`) en todas las subcarpetas |
| Robocopy | `Shift+F5`: los 96 parámetros agrupados en casillas/campos, búsqueda, ajustes predefinidos (copia, actualización, espejo, movimiento, comprobación), vista previa del comando, registro y cancelación. Se recuerdan los parámetros |
| FTP, FTPS, SFTP | `Ctrl+N`: conexiones, lista de servidores, prueba y huella de clave SFTP. El servidor se navega como una carpeta; `F5`/`F6` transfieren en ambos sentidos. Reconexión y reanudación tras un corte. Contraseñas en el Administrador de credenciales de Windows, no en archivos de la aplicación |
| Editor | `F4` sustituye los paneles: hasta 20 pestañas, resaltado, buscar/reemplazar con expresiones regulares (`Ctrl+F` / `Ctrl+H`), ir a línea (`Ctrl+G`), codificación, finales de línea y guardado seguro (`Ctrl+S`) |
| Herramientas | `F10` o barra inferior. **Copia:** Robocopy, instantáneas. **Enlaces/archivos:** enlaces simbólicos, uniones, archivos de tamaño definido, dispersos, enlaces duros y distinción de mayúsculas. **Comprobación:** hashes, comparación de archivos/carpetas, selección condicional, flujos NTFS y marca de Internet. **Atributos/permisos:** atributos, propietario, restablecer permisos, compresión y cifrado. **Borrado difícil:** archivos bloqueados (identificar proceso, cerrar/eliminar, borrar al reiniciar), borrado rápido/filtrado y sobrescritura. **Discos:** instantáneas, desfragmentación, chkdsk, información del sistema de archivos y nombres 8.3 |
| Uso del disco | `Alt+F10`: escaneo multihilo, mapa de rectángulos o anillos (`Ctrl+M`), árbol con barras, 1.000 archivos mayores y candidatos de limpieza (temporales, cachés del navegador/GPU, volcados, Papelera, Windows Update, compilaciones, descargas antiguas, duplicados). Mapa: clic selecciona, doble clic entra, clic derecho / `Alt+↑` sube. `Space` marca, `Del` envía a Papelera, `Shift+Del` borra definitivamente, `Ctrl+Enter` muestra en el panel. Se protegen Windows, pagefile e hiberfil |
| Renombrar / nueva carpeta / nuevo archivo | `F2` / `F7` / `Shift+F4` |
| Eliminar | `F8` / `Del` a Papelera; `Shift+Del` definitivamente, en segundo plano según disco/modo económico, o con sobrescritura de 1/3 pasadas |
| Cola | Copias consecutivas, las demás esperan. Pausa ⏸, ejecutar después ⤒ o inmediatamente fuera de cola en el diálogo de copia. Hasta 4 tareas simultáneas (configurable) |
| Límite de velocidad | ⌚ en la tarea: 10–500 MB/s o sin límite, modificable en marcha |
| Conflictos | Preguntar muestra tamaños/fechas: reemplazar, reemplazar si es más reciente, conservar ambos, omitir y aplicar a todos |
| Renombrado por lotes | `Ctrl+M`: máscara (`[N]`, `[E]`, contador `[C]`, carpeta `[P]`, `[DATE]`, fecha de captura `[EXIF]`…), buscar/reemplazar con regex, mayúsculas/minúsculas, vista previa que comprueba nombres duplicados/ocupados |
| Deshacer | `Ctrl+Z`: renombrar también por lotes, mover, copiar (copias a Papelera), restaurar desde Papelera y nueva carpeta/archivo |
| Registro | `Ctrl+J`: últimas 1.000 líneas, búsqueda, filtro de errores y copia del informe filtrado. Completo en `%APPDATA%\Rusty-Commander\journal.log` |
| Ajustes de operaciones | `Ctrl+,`: conflictos, velocidad, disco/hilos, umbral sin caché, verificación xxHash, prioridad, sobrescritura y avisos |
| Paleta | `Ctrl+P`: comandos, discos, carpetas e introducción de rutas |
| Filtro / ruta | `Ctrl+F` / `Ctrl+L` |
| Menú del Explorador | Clic derecho en archivo/espacio vacío: menú de Windows (Abrir con, Enviar a, 7-Zip…). `Shift` muestra opciones ampliadas; arriba aparecen comandos propios |
| Favoritos | `Ctrl+B` o ☆ en la ruta; barra bajo la cabecera; `Ctrl+1…9` salta; clic central abre en el otro panel |
| Tema | `F9`: oscuro → claro → Windows |
| Escala | `Ctrl+rueda`, `Ctrl+=` / `Ctrl+−`, `Ctrl+0` para 100%; se guarda |
| Anchura de paneles | Arrastre el divisor; doble clic los iguala |
| Otros | `Ctrl+H` ocultos, `Ctrl+U` intercambiar paneles, `Ctrl+E` misma carpeta, ``Ctrl+` `` terminal, `Ctrl+Shift+E` Explorador, `F1` todos los atajos |

Ante nombres coincidentes: conservar ambos, reemplazar, reemplazar antiguos, omitir o preguntar. Pestañas, rutas y ajustes se conservan entre sesiones.

## Archivos comprimidos

Abra con `Enter`; navegue y vuelva con `Backspace`. `F3` previsualiza; `F5` o arrastrar a un panel local extrae la selección sin modificar el archivo. Seleccione el archivo en el disco y pulse `Alt+F9` para extraerlo entero o comprobar su lectura. Para crear uno, seleccione los originales y pulse `Alt+F5`. Ambos abren el mismo diálogo de operaciones.

| Formatos | Compatibilidad |
|---|---|
| ZIP, 7z | Abrir, extraer y crear. JAR/APK/EPUB se leen como ZIP; los documentos Office se abren en sus aplicaciones |
| RAR, RAR5 | Lectura integrada con contraseña y volúmenes. Mantenga todos juntos y abra el primero. Crear/añadir requiere WinRAR con licencia y `Rar.exe`. Para actualizar, indique el nombre existente y habilite reemplazar archivos homónimos |
| TAR, TAR.GZ (TGZ), TAR.BZ2, TAR.XZ, TAR.ZST | Leer/crear archivos y carpetas. Listar un TAR comprimido recorre todo el flujo |
| GZ, BZ2, XZ, ZST, LZ4 | Leer/comprimir un solo archivo |
| ISO, CAB, WIM, ESD, ARJ, LZH | Lectura mediante 7-Zip en su ubicación de instalación habitual |
| ACE | Lectura experimental con Python del sistema 3.10–3.14 y `acefile` en Program Files |

Las contraseñas ZIP/7z/RAR se introducen en la aplicación. Si los nombres son visibles sin contraseña, el error puede aparecer solo al leer los datos. Los decodificadores externos no admiten entradas cifradas. La comprobación lee entradas accesibles y verifica tamaños/sumas cuando lo permiten el formato y el decodificador.

Algunos formatos se reconocen por su firma. Conserve la extensión compuesta de TAR comprimidos. Se admiten cuatro niveles de archivos anidados; la vista/apertura extrae el archivo seleccionado (hasta 1 GiB) a una carpeta temporal. Los archivos abiertos externamente pueden permanecer allí. Los archivos sólidos pueden requerir leer entradas anteriores; comprobar RAR puede necesitar espacio temporal adicional.

Límites: 200.000 entradas y 64 GiB descomprimidos. En TAR cuentan también los bloques de metadatos. Se rechazan rutas peligrosas y la escritura a través de enlaces/puntos de reanálisis en el destino.

## Copia diaria de una carpeta

1. Abra el origen en el panel activo y una carpeta de destino existente en el otro, preferiblemente en otro disco físico.
2. `Ctrl+P` → copia programada: compruebe rutas, active el horario, establezca la hora local y Guarde.
3. Mantenga abierta la aplicación. Si ya pasó la hora, iniciarla antes de medianoche activa la copia de hoy. No se recuperan días perdidos. Un horario por usuario.
4. Resultados en `Ctrl+J`. Detenga desde el diálogo de horario de la misma instancia. Errores temporales: hasta cinco reintentos, separados entre 30 segundos y 8 minutos. Detener manualmente cancela los reintentos de hoy; guardar de nuevo el horario permite reiniciar.

`Rusty-Commander-AAAA-MM-DD` aparece en destino solo tras verificar árbol y contenido con SHA-256. Restaure con `F5` desde la fecha deseada. Un nombre ya ocupado no se modifica. Cada copia es completa; vigile el espacio y elimine las innecesarias manualmente.

Cada copia contiene `.rusty-commander-manifest.json` con archivos, tamaños y sumas. Omítalo al restaurar; ese nombre está reservado en la raíz del origen. Si existe la carpeta de hoy, se comprueban manifiesto y ruta de origen. Las carpetas antiguas sin manifiesto se conservan pero no cuentan como verificadas. Antes de limpiar temporales abandonados, compruebe que ninguna otra ventana esté copiando.

Se preservan contenido y fecha de modificación de archivos normales, no permisos, flujos NTFS adicionales ni otros atributos. No se admiten raíces origen/destino anidadas, enlaces, puntos de reanálisis ni EFS. Cierre aplicaciones que modifiquen el origen para evitar incoherencias.

## Servidores después de actualizar

Las contraseñas guardadas están vinculadas al protocolo, dirección, puerto y usuario; vuelva a introducirlas en perfiles antiguos. En la primera conexión SFTP, contraste la huella con la facilitada por el administrador. Se pide confirmación antes de enviar la contraseña.

Al mover se releen datos del servidor para verificarlos, aumentando el tráfico. Si no se confirma integridad, revise ambos destinos antes de reintentar. Si falla un reemplazo, la versión anterior puede quedar con un nombre temporal indicado en el registro. FTP/SFTP no garantizan reemplazo atómico en todos los servidores.

## Modos y protección de datos

- Active modo económico en `Ctrl+,` y Guarde: una tarea de cola, un hilo para copia local/borrado en segundo plano. Al desactivarlo vuelven los ajustes manuales; sigue disponible ejecutar fuera de cola.
- Ordenar más de 10.000 filas se realiza en segundo plano; clics repetidos aplican el último orden solicitado.
- Vista económica: miniaturas hasta 1.024 píxeles por lado y presupuesto de decodificación de 32 MiB; normal: 1.600 píxeles / 128 MiB. Imágenes enormes pueden no previsualizarse.
- Copia fiable activa xxHash, preguntar en conflictos y tareas consecutivas; Guarde para aplicar.
- Filtrar desmarca filas que desaparecen. Mostrar todas las rutas despliega los objetos antes de eliminar. El borrado remoto es irreversible.
- La sincronización se detiene si falla la lectura de un directorio. No admite raíces anidadas. Con máscara, omite por defecto filas de carpetas enteras; una acción elegida manualmente para una carpeta afecta a todo su contenido.

## Por qué copia rápido

- Detección automática: HDD un archivo, SSD 4 hilos, NVMe/red 8. Archivos desde 16 MB siempre consecutivos; configurable manualmente.
- Windows usa `CopyFileExW`, como el Explorador: bloques grandes, fechas, atributos y flujos NTFS. Desde 1 GB (configurable), evita la caché de Windows para no llenar la memoria.
- Mover dentro del volumen es un renombrado inmediato, incluso al combinar carpetas existentes.
- Prioridad de E/S baja siempre o solo cuando el PC está ocupado, como Windows Update.

## Comprobación de operaciones

- Copias a un temporal contiguo; nombre definitivo solo al completarse (y verificarse con xxHash si se activa). Cancelación, fallo o apagado no dejan archivos parciales con nombre final.
- Una copia completa sustituye el archivo con un solo renombrado; no se sobrescribe otro archivo aparecido durante la copia.
- El origen de un movimiento se elimina solo tras copiar correctamente; las carpetas, solo vacías. Nunca se sustituyen archivos por carpetas ni al revés.
- El borrado no sigue enlaces ni uniones.
- Tareas pendientes de copia/movimiento/borrado en segundo plano: `%APPDATA%\Rusty-Commander\pending.json`. Tras fallo/reinicio, continuar omite archivos completos y evita duplicados «(2)». Rechazar continuar restaura carpetas ocultadas para borrado si se confirma que pertenecen a la tarea.
- Tras un fallo, hay que reiniciar sobrescritura y borrado permanente normal; revise antes las rutas.
- Deshacer copia con `Ctrl+Z` comprueba versiones creadas y elimina solo carpetas vacías. Si cambiaron archivos, consulte el registro.

## Arquitectura

- `core/`: núcleo sin GUI, lectura/ordenación, copia/movimiento/borrado en segundo plano con progreso/cancelación/conflictos, tamaños, búsqueda y discos.
- `core/src/remote/`: FTP/FTPS (suppaftp), SFTP (russh), reconexión/reanudación.
- `core/src/tools/`: herramientas F10; `core/src/textfile.rs`: archivos del editor.
- `core/src/diskmap.rs`, `core/src/mft.rs`, `core/src/treemap.rs`, `core/src/sunburst.rs`, `core/src/cleanup.rs`, `app/src/disk_ui.rs`: uso de disco (`Alt+F10`).
- `app/`: interfaz egui/eframe (wgpu → DirectX 12) → `Rusty-Commander.exe`.

## Compilar y probar

```sh
git clone https://github.com/bandurkin-ai/Rusty-Commander.git
cd Rusty-Commander
cargo test --workspace
cargo build --release -p rusty-commander
```

Pruebas con 100.000 archivos: `cargo test --locked --release --workspace -- --ignored --nocapture --test-threads=1 bench_listing huge_folder`. Crean temporales y miden fotogramas con/sin selección completa.

En Windows CI, las pruebas habituales y de rendimiento usan `--locked --profile ci-test --workspace`. Este perfil optimizado (`opt-level = 3`) conserva `debug_assert!` y las comprobaciones de desbordamiento, sin LTO ni símbolos de depuración. Rendimiento y MFT reutilizan los binarios de prueba; los umbrales no cambian. Localmente, `cargo test --workspace` sigue usando el perfil de desarrollo estándar.

El ejecutable se compila por separado con el `release` existente, LTO y `panic = "abort"`; las pruebas necesitan `unwind`, por lo que no se pueden unificar completamente. Cargo guarda fuentes de dependencias y `target`, separados por sistema operativo, arquitectura y commit del compilador. Si cambian los manifiestos, restaura la caché más próxima de ese compilador y recompila las dependencias modificadas. El primer uso de un nuevo esquema de caché o compilador es en frío.

Al iniciar, pase una carpeta y `--backup`, `--customize`, `--compact`, `--duplicates`, `--workspaces` o `--journal`. Para comparar, dos rutas y `--sync`.

Las pruebas de interfaz ejecutan egui sin ventana y comprueban clics, arrastre y tamaños. GitHub Actions ([workflow](.github/workflows/build.yml)) genera el ejecutable y publica [Releases](https://github.com/bandurkin-ai/Rusty-Commander/releases). Assets incluye el `.exe` y fuentes ZIP/TAR.GZ de GitHub; las capturas se guardan en el artefacto de Actions.

## Versiones

Formato: `MAJOR.MINOR.BUILD`, por ejemplo `1.0.57`.

| Parte | Origen |
|---|---|
| `MAJOR.MINOR` | `version` del `Cargo.toml` raíz; se cambia manualmente con cambios importantes |
| `BUILD` | Número de ejecución de GitHub Actions, aumenta con cada push |

Cada push a `main` crea una versión etiquetada (`v1.0.57`) marcada Latest; las anteriores se conservan. Otras ramas sobrescriben `preview`. La versión aparece en la cabecera, propiedades del ejecutable e informe de fallos. [Última versión](https://github.com/bandurkin-ai/Rusty-Commander/releases/latest).

Argumentos: `Rusty-Commander.exe [carpeta izquierda] [carpeta derecha]`.

## Migrar a Rusty-Commander

Perfil separado: ajustes/pestañas bajo `Rusty-Commander`; registro/tareas pendientes en `%APPDATA%\Rusty-Commander` (Linux: `~/.config/rusty-commander`). No se migran automáticamente perfiles antiguos. Termine operaciones y cierre ventanas antes de actualizar. Puede trasladar registro y horario de copia a la nueva carpeta antes del primer inicio. Reconfigure interfaz, pestañas y conexiones; vuelva a introducir contraseñas FTP/SFTP.

Nuevas copias: `Rusty-Commander-AAAA-MM-DD` con `.rusty-commander-manifest.json`. Las anteriores permanecen en disco y se restauran manualmente.
