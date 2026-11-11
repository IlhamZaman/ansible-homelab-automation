# ============================================================
# Powerlevel10k Local Console Configuration
#
# Purpose:
#   ASCII-safe prompt for Linux TTYs, physical consoles,
#   Proxmox web shell, and other local sessions where
#   Nerd Font glyphs may not render correctly.
#
# Always displays:
#   username@hostname
# ============================================================


# ------------------------------------------------------------
# Character / glyph mode
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_MODE=ascii


# ------------------------------------------------------------
# Prompt layout
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(
  context
  dir
  vcs
  newline
  prompt_char
)

typeset -g POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(
  status
  command_execution_time
)


# ------------------------------------------------------------
# Username @ hostname
# ------------------------------------------------------------

# Normal local user.
typeset -g POWERLEVEL9K_CONTEXT_TEMPLATE='%n@%m'

# Root.
typeset -g POWERLEVEL9K_CONTEXT_ROOT_TEMPLATE='%B%n@%m'

# SSH variants are defined too so this file remains usable
# independently if needed.
typeset -g POWERLEVEL9K_CONTEXT_REMOTE_TEMPLATE='%n@%m'
typeset -g POWERLEVEL9K_CONTEXT_REMOTE_SUDO_TEMPLATE='%n@%m'

# Do NOT suppress the context segment.
#
# In many generated Powerlevel10k configs there is a line such as:
#
# POWERLEVEL9K_CONTEXT_{DEFAULT,SUDO}_{CONTENT,VISUAL_IDENTIFIER}_EXPANSION=
#
# We intentionally do not define that here because username@hostname
# should always remain visible.


# ------------------------------------------------------------
# Context appearance
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_CONTEXT_FOREGROUND=7
typeset -g POWERLEVEL9K_CONTEXT_BACKGROUND=4

typeset -g POWERLEVEL9K_CONTEXT_ROOT_FOREGROUND=15
typeset -g POWERLEVEL9K_CONTEXT_ROOT_BACKGROUND=1

# No icon before username@hostname.
typeset -g POWERLEVEL9K_CONTEXT_VISUAL_IDENTIFIER_EXPANSION=''


# ------------------------------------------------------------
# Directory
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_SHORTEN_STRATEGY=truncate_to_unique
typeset -g POWERLEVEL9K_SHORTEN_DELIMITER='...'

typeset -g POWERLEVEL9K_DIR_FOREGROUND=0
typeset -g POWERLEVEL9K_DIR_BACKGROUND=6

# No directory Nerd Font icon.
typeset -g POWERLEVEL9K_DIR_VISUAL_IDENTIFIER_EXPANSION=''


# ------------------------------------------------------------
# Git / VCS
# ------------------------------------------------------------

# No Git Nerd Font icon.
typeset -g POWERLEVEL9K_VCS_VISUAL_IDENTIFIER_EXPANSION=''

# ASCII branch indicator.
typeset -g POWERLEVEL9K_VCS_BRANCH_ICON='git:'

# ASCII-friendly VCS symbols.
typeset -g POWERLEVEL9K_VCS_STAGED_ICON='+'
typeset -g POWERLEVEL9K_VCS_UNSTAGED_ICON='!'
typeset -g POWERLEVEL9K_VCS_UNTRACKED_ICON='?'
typeset -g POWERLEVEL9K_VCS_CONFLICTED_ICON='x'
typeset -g POWERLEVEL9K_VCS_INCOMING_CHANGES_ICON='<'
typeset -g POWERLEVEL9K_VCS_OUTGOING_CHANGES_ICON='>'
typeset -g POWERLEVEL9K_VCS_STASH_ICON='*'

typeset -g POWERLEVEL9K_VCS_CLEAN_FOREGROUND=0
typeset -g POWERLEVEL9K_VCS_CLEAN_BACKGROUND=2

typeset -g POWERLEVEL9K_VCS_MODIFIED_FOREGROUND=0
typeset -g POWERLEVEL9K_VCS_MODIFIED_BACKGROUND=3

typeset -g POWERLEVEL9K_VCS_UNTRACKED_FOREGROUND=0
typeset -g POWERLEVEL9K_VCS_UNTRACKED_BACKGROUND=3


# ------------------------------------------------------------
# Segment separators
#
# Deliberately ASCII-only.
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_LEFT_SEGMENT_SEPARATOR=' '
typeset -g POWERLEVEL9K_RIGHT_SEGMENT_SEPARATOR=' '

typeset -g POWERLEVEL9K_LEFT_SUBSEGMENT_SEPARATOR=' '
typeset -g POWERLEVEL9K_RIGHT_SUBSEGMENT_SEPARATOR=' '

typeset -g POWERLEVEL9K_LEFT_PROMPT_FIRST_SEGMENT_START_SYMBOL=''
typeset -g POWERLEVEL9K_LEFT_PROMPT_LAST_SEGMENT_END_SYMBOL=''

typeset -g POWERLEVEL9K_RIGHT_PROMPT_FIRST_SEGMENT_START_SYMBOL=''
typeset -g POWERLEVEL9K_RIGHT_PROMPT_LAST_SEGMENT_END_SYMBOL=''


# ------------------------------------------------------------
# Multiline prompt
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_MULTILINE_FIRST_PROMPT_PREFIX=''
typeset -g POWERLEVEL9K_MULTILINE_NEWLINE_PROMPT_PREFIX=''
typeset -g POWERLEVEL9K_MULTILINE_LAST_PROMPT_PREFIX=''


# ------------------------------------------------------------
# Prompt character
# ------------------------------------------------------------

# Normal command prompt.
typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_VIINS_CONTENT_EXPANSION='>'
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_VIINS_CONTENT_EXPANSION='>'

# Vi command mode, if ever used.
typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_VICMD_CONTENT_EXPANSION='<'
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_VICMD_CONTENT_EXPANSION='<'

# Vi visual mode.
typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_VIVIS_CONTENT_EXPANSION='V'
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_VIVIS_CONTENT_EXPANSION='V'

# Vi overwrite mode.
typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_VIOWR_CONTENT_EXPANSION='>'
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_VIOWR_CONTENT_EXPANSION='>'

# No prompt character icon.
typeset -g POWERLEVEL9K_PROMPT_CHAR_VISUAL_IDENTIFIER_EXPANSION=''

typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_VIINS_FOREGROUND=2
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_VIINS_FOREGROUND=1


# ------------------------------------------------------------
# Command status
# ------------------------------------------------------------

# Don't show anything for successful commands.
typeset -g POWERLEVEL9K_STATUS_OK=false

# Show failed command status.
typeset -g POWERLEVEL9K_STATUS_ERROR=true
typeset -g POWERLEVEL9K_STATUS_ERROR_PIPE=true

# ASCII-only failure indicator.
typeset -g POWERLEVEL9K_STATUS_ERROR_VISUAL_IDENTIFIER_EXPANSION='ERR'
typeset -g POWERLEVEL9K_STATUS_ERROR_PIPE_VISUAL_IDENTIFIER_EXPANSION='ERR'


# ------------------------------------------------------------
# Command execution time
# ------------------------------------------------------------

# Only show execution time for commands taking >= 3 seconds.
typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_THRESHOLD=3

typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_PRECISION=1

# Don't display Nerd Font icons.
typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_VISUAL_IDENTIFIER_EXPANSION=''


# ------------------------------------------------------------
# Disable visual identifiers that commonly require Nerd Fonts
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_OS_ICON_CONTENT_EXPANSION=''
typeset -g POWERLEVEL9K_RAM_VISUAL_IDENTIFIER_EXPANSION=''
typeset -g POWERLEVEL9K_LOAD_VISUAL_IDENTIFIER_EXPANSION=''
typeset -g POWERLEVEL9K_TIME_VISUAL_IDENTIFIER_EXPANSION=''


# ------------------------------------------------------------
# Transient prompt
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_TRANSIENT_PROMPT=off


# ------------------------------------------------------------
# Instant prompt
#
# Local sessions deliberately don't use the instant prompt.
# The main .zshrc only loads it for SSH sessions.
# ------------------------------------------------------------

typeset -g POWERLEVEL9K_INSTANT_PROMPT=off


# ------------------------------------------------------------
# Apply configuration
# ------------------------------------------------------------

(( ! $+functions[p10k] )) || p10k reload
