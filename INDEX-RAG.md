# 📚 INDEX-RAG — Documentación de OpenClaw, Manuales, Troubleshooting y Linux

> Referencia rápida para Jarvis. Toda la documentación oficial de OpenClaw, manuales de instalación, troubleshooting, configuración de canales, modelos, seguridad, y referencias Linux.
> 
> Ubicación de copias locales: `.openclaw/tmp/rag-docs/`
> Origen: `/home/aligarcia/.npm-global/lib/node_modules/openclaw/docs/`

---

## 📦 1. INSTALACIÓN Y CONFIGURACIÓN

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| Instalación general | `docs/install/index.md` | Métodos: script, npm, pnpm, bun, desde fuente, Docker |
| Instalador (installer) | `docs/install/installer.md` | Instalador script, flags, CI/automation |
| Node.js | `docs/install/node.md` | Requisitos (24.16.0+ o 26.1.0+), instalación, PATH, troubleshooting |
| Raspberry Pi | `docs/install/raspberry-pi.md` | Setup completo Pi, Node, swap, OpenClaw, onboarding, verificaciones |
| VPS / Linux | `docs/vps.md` | Proveedores cloud, deploy |
| Backups | `docs/install/backups.md` | Crear, verificar, restaurar archivos de estado |
| Actualización | `docs/install/updating.md` | Mantener OpenClaw al día |
| Migración | `docs/install/migrating.md` | Mover a nueva máquina |
| Desinstalar | `docs/install/uninstall.md` | Remover OpenClaw completamente |

**Copias locales en:** `.openclaw/tmp/install-docs/`

---

## 🔧 2. CONFIGURACIÓN DEL GATEWAY

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| Configuración general | `docs/gateway/configuration.md` | Todas las opciones de config |
| Configuración de agentes | `docs/gateway/config-agents.md` | Agentes, modelos, skills, herramientas |
| Configuración de canales | `docs/gateway/config-channels.md` | Discord, Telegram, WhatsApp, etc. |
| Configuración de gateway | `docs/gateway/config-gateway.md` | Puerto, bind, trusted proxies, sandbox |
| Configuración de tools | `docs/gateway/config-tools.md` | Perfiles de herramientas (full, coding, minimal) |
| Configuración de secrets | `docs/gateway/config-secrets-env.md` | Variables de entorno, SecretRef |
| Configuración de sandbox | `docs/gateway/sandboxing.md` | Sandbox mode, tool policy, elevated |
| Configuración de plugins | `docs/gateway/config-extensions.md` | Plugins extensibles |
| Pares de confianza | `docs/gateway/trusted-proxy-auth.md` | Proxies reversos, auth trusted |
| Emparejamiento (pairing) | `docs/gateway/pairing.md` | Pairing de canales (Discord, etc.) |

---

## 🏷️ 3. CANALES (Discord, Telegram, etc.)

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| Discord setup | `docs/channels/discord/setup.md` | Crear app, bot, intents, token, invitar, pairing |
| Discord acceso | `docs/channels/discord/access-control.md` | Allowlist, guilds, canales, usuarios, roles |
| Discord eventos | `docs/channels/discord/events.md` | Eventos de Discord |
| Discord mensajes | `docs/channels/discord/messaging.md` | Enviar, leer, reaccionar, threads |
| Canales remotos | `docs/gateway/remote.md` | SSH tunnel, acceso remoto |
| Tailscale | `docs/gateway/tailscale.md` | Exposición remota vía Tailscale |

---

## 🤖 4. MODELOS Y AUTENTICACIÓN

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| Autenticación | `docs/authentication.md` | OAuth, API keys, Claude CLI, setup-token |
| Auth credential semantics | `docs/auth-credential-semantics.md` | Reglas de credenciales, reason codes |
| Conceptos OAuth | `docs/concepts/oauth` | Flujo OAuth, almacenamiento |
| Modelos | `docs/cli/models.md` (CLI) | Comandos `openclaw models` |
| Model provider | `docs/providers/` | Proveedores individuales (deepseek, nvidia, etc.) |

---

## 🩺 5. DOCTOR Y DIAGNÓSTICO

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| Doctor índice | `docs/gateway/doctor.md` | Qué es Doctor, las 7 páginas de reparación |
| Correr doctor | `docs/gateway/doctor/running.md` | Ejecutar, flags (--fix, --lint, --yes, --deep) |
| Qué revisa Doctor | `docs/gateway/doctor/checks.md` | Resumen de todas las reparaciones y checks |
| Config y migraciones | `docs/gateway/doctor/config-migrations.md` | Checks 0-2, config normalization, schema |
| Provider y route repairs | `docs/gateway/doctor/provider-repairs.md` | Checks 2b-2g, provider overrides, OAuth TLS |
| State, session, plugin | `docs/gateway/doctor/state-and-sessions.md` | Checks 3-7b, disk layout, model auth, sandbox |
| Gateway y servicios | `docs/gateway/doctor/gateway-and-services.md` | Checks 8-17, service, pairing, security, health |
| Workspace y Dreams | `docs/gateway/doctor/workspace-and-dreams.md` | Checks 18-20, Dreams UI |
| Diagnóstico flags | `docs/diagnostics/flags.md` | Flags de diagnóstico |

---

## 🔐 6. SEGURIDAD

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| Security audit | `docs/gateway/security.md` | Auditoría de seguridad |
| Sandboxing | `docs/gateway/sandboxing.md` | Modos de sandbox, tool policy |
| Sandbox vs tool policy | `docs/gateway/sandbox-vs-tool-policy-vs-elevated.md` | Diferencias entre sandbox, tool policy, elevated |
| Gateway audit | `docs/gateway/audit.md` | Auditoría del gateway |
| Trust model | `docs/gateway/security/trust-model` (referencia) | Modelo de confianza, multi-tenant |

---

## 🗄️ 7. ESTADO, SESIONES Y MEMORIA

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| Estado de sesiones | `docs/gateway/doctor/state-and-sessions.md#4-state-integrity-checks` | Integridad de estado, sesión, routing |
| Memory plugin | `docs/plugins/memory-core` (referencia) | Sistema de memoria, MEMORY.md |
| Auth store | `docs/auth-credential-semantics.md` | Credenciales, profiles, resolución |

---

## 🛠️ 8. CLI Y COMANDOS

| Documento | Ruta original | Qué cubre |
|-----------|--------------|-----------|
| CLI Doctor | `docs/cli/doctor/running.md` | Cómo correr Doctor |
| Status | `docs/cli/status.md` | `openclaw status` |
| Modelos CLI | `docs/cli/models.md` | `openclaw models` |
| Gateway | `docs/gateway` | `openclaw gateway` |
| Config | `docs/gateway/configuration.md` | `openclaw config` |

---

## 🐧 9. LINUX Y SISTEMA

| Tema | Comando / Archivo | Qué cubre |
|------|------------------|-----------|
| Sistema operativo | `lsb_release -a`, `uname -a` | Versión del kernel, distro |
| Node.js | `node -v`, `npm -v` | Versión de Node (requerido: 24.16.0+ o 26.1.0+) |
| Servicios systemd | `systemctl --user status openclaw-gateway.service` | Estado del servicio gateway |
| Logs del gateway | `journalctl --user -u openclaw-gateway.service -f` | Logs en tiempo real |
| Timezone | `sudo timedatectl set-timezone America/Chicago` | Zona horaria (importante para cron) |
| Swap | `sudo fallocate -l 2G /swapfile` | Archivo de swap para Pi con poca RAM |
| Backups OpenClaw | `openclaw backup create` | Crear archivo de respaldo |
| Restaurar backup | `openclaw backup restore <archivo> --target <dir>` | Restaurar desde respaldo |

---

## 🛠️ 10. COMANDOS IMPORTANTES DE OPENCLAW

| Comando | Qué hace |
|---------|----------|
| `openclaw status` | Estado general del gateway |
| `openclaw status --deep` | Chequeo profundo |
| `openclaw security audit` | Auditoría de seguridad |
| `openclaw doctor` | Reparación y migración (read-only) |
| `openclaw doctor --fix` | Reparar problemas automáticamente |
| `openclaw doctor --deep` | Doctor con chequeos profundos |
| `openclaw config get <path>` | Leer valor de configuración |
| `openclaw config set <path> <valor>` | Cambiar valor de configuración |
| `openclaw config validate` | Validar configuración |
| `openclaw models status` | Estado de autenticación de modelos |
| `openclaw gateway restart` | Reiniciar el gateway |
| `openclaw update` | Actualizar OpenClaw a la última versión |
| `openclaw backup create` | Crear respaldo de estado |
| `openclaw onboard --install-daemon` | Instalar como servicio del sistema |

---

## 📋 11. PROYECTOS 3D (Light box, Hongo, Duendes)

| Proyecto | Ruta | Descripción |
|----------|------|-------------|
| Casita de hongo | `shared/3d/hongo-naylin/` | Lámpara casita de hongo, 4 colores, STL listos |
| Light box duendes | `shared/3d/lightbox-naylin/` | Light box "Casita de duendes", 4 colores |
| 3 Duendes | `shared/3d/lightbox-naylin/duendes/` | 3 duendes para la light box, STL listos |
| Soporte bolso perras | `shared/3d/soporte-bolso-perras/` | Soporte para maleta, 4 torres, 2 piezas |
| PIPELINE-3D | `shared/3d/PIPELINE-3D.md` | Pipeline de diseño e impresión 3D |
| Reglas diseño 3D | `AGENTS.md` (sección 11.b) | Preguntas → Boceto → Modelo |

---

## 📁 12. ESTRUCTURA DEL WORKSPACE

```
~/.openclaw/workspace/
├── AGENTS.md              # Núcleo de reglas de Jarvis
├── MEMORY.md              # Memoria a largo plazo
├── SOUL.md                # Identidad y tono de Jarvis
├── USER.md                # Información sobre Ali
├── IDENTITY.md            # Quién es Jarvis
├── PRINCIPIOS-SCHUSTER.md # Normas de desarrollo
├── AGENTS-detalle.md      # Detalle operativo
├── BOT-STATE.md           # Estado de los bots
├── .openclaw/
│   ├── tmp/
│   │   ├── install-docs/   # Copias de docs de instalación
│   │   └── rag-docs/       # Este índice y documentos de referencia
│   └── tmp/
├── shared/
│   ├── 3d/                 # Modelos 3D (OpenSCAD, STL, renders)
│   ├── reports/            # Reportes de estado
│   └── decisions/          # Decisiones técnicas
├── memory/                 # Notas diarias YYYY-MM-DD.md
├── projects/naylin/        # Proyectos de Naylin
├── sales/                  # Leads y ventas
└── .secrets/               # Credenciales (600, no compartir)
```

---

## 🎯 13. REGLAS DE ORO (AGENTS.md)

1. **Leer antes de tocar:** Siempre leer la documentación oficial antes de ejecutar el primer comando.
2. **Spec primero:** Sin spec verificable no se construye.
3. **Fail closed:** Lo no especificado se niega y se escala. Sin dato = SIN DATA.
4. **Verificar antes de afirmar:** Correr tests y comandos propios.
5. **Backup + merge + validar:** Nunca reemplazar un archivo completo; backup antes.
6. **Fecha y fuente siempre:** Citar fuente y fecha en todo.
7. **Identidad por sender_id:** Nunca por display name.
8. **No explicar fallos técnicos:** Respuesta neutra, log interno.
9. **Memoria escrita:** Todo importante va a `memory/` y `MEMORY.md`.
10. **Heartbeat desactivado:** Ningún bot está reportando vida actualmente (revisar si es necesario).

---

## 🔗 14. ENLACES RÁPIDOS

- **Workspace:** `/home/aligarcia/.openclaw/workspace/`
- **OpenClaw instalado:** `/home/aligarcia/.npm-global/lib/node_modules/openclaw/`
- **Docs oficiales:** `/home/aligarcia/.npm-global/lib/node_modules/openclaw/docs/`
- **Config principal:** `/home/aligarcia/.openclaw/openclaw.json`
- **Estado (SQLite):** `/home/aligarcia/.openclaw/state/openclaw.sqlite`
- **Dashboard:** http://127.0.0.1:18789/ (o http://192.168.50.125:18789/ desde red local)
- **Repositorio GitHub:** https://github.com/jarvistxcc-bot/TacoBeast-3D-Pipeline

---

## 📝 15. CÓMO USAR ESTE ÍNDICE

Cuando necesites hacer algo:

1. **Buscar en este índice** el documento relevante.
2. **Leer la documentación original** en `/home/aligarcia/.npm-global/lib/node_modules/openclaw/docs/` o la copia en `.openclaw/tmp/rag-docs/`.
3. **Seguir el procedimiento exactamente** como dice la doc (no improvisar).
4. **Verificar con evidencia** (comando, HTTP 200, test, log).
5. **Reportar el resultado** al usuario.

---

*Última actualización: 2026-12-13*
*Mantenedor: Jarvis (COO, Texas Collectors Club)*