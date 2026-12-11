autoload colors && colors

ANIMALS=(🐶🐱🐭🐹🐰🦊🐻🐼🐨🐯🦁🐮🐷🐸🐵🐙🦄🐝);
FOOD=(🍌🍇🍍🍉🍎🍒🍓🥝🥑🥥🌶🥕🍄🍋🍐🥨🥐🍤🍬🍭🍰🍖🍔🌭🍕🌮🌯🍟🍿🍦🍪🍨🍩🍆);
CREEPY=(💀🌙🌜🌚🕷️🌕👾🔪👺☠️🐜🗡🕯👻🎃⚡👹🤡🔦);
MONTH_01=(🏂☕);
MONTH_02=(🏂🍫💝);
MONTH_03=(🍀🏀);
MONTH_04=(🌺🌹🌸🌩️);
MONTH_05=(🌼🥎🥏);
MONTH_06=(🍔🌻⚽🚴⚾);
MONTH_07=(🏊🛹🎇🏄);
MONTH_08=(🏫📏🏄);
MONTH_09=(🍂🍁🏈);
MONTH_10=(💀🌙🌜🌚🕷️🌕👾👺☠️🐜👻🎃⚡👹🤡🔦);
MONTH_11=(🦃🏈🌽🍗🥧🍽🍞🥖🍎🥂);
MONTH_12=(🎁🎄🎅🤶🍪🥛🔔🧦);

# autorotating prompt emojis based on month
#PROMPT_EMOJIS_VAR="MONTH_$(date +%m)"
#eval "PROMPT_EMOJIS=\"\${$PROMPT_EMOJIS_VAR}\""

# hard coded prompt emoji set
PROMPT_EMOJIS=(${(s::)FOOD})

setopt PROMPT_SUBST

if (( $+commands[git] ))
then
  git="$commands[git]"
else
  git="/usr/bin/git"
fi

# Prompt segments are computed once per prompt in precmd (one `git status` plus
# one `git log`, no subshells in PROMPT itself) and read by PROMPT via ${...}.
typeset -g PROMPT_EMOJI PROMPT_AWS PROMPT_GIT PROMPT_GIT_COMMIT

update_git_prompt() {
  PROMPT_GIT=""
  PROMPT_GIT_COMMIT=""

  local -a lines
  local line branch="" ahead=0 dirty=0
  lines=("${(@f)$($git --no-optional-locks status --porcelain=v2 --branch 2>/dev/null)}") || return
  (( ${#lines} )) && [[ -n ${lines[1]} ]] || return

  for line in $lines; do
    case $line in
      "# branch.head "*) branch=${line#\# branch.head } ;;
      "# branch.ab "*)   ahead=${${line#\# branch.ab +}%% *} ;;
      "#"*) ;;
      *) dirty=1; break ;;
    esac
  done

  local color=green push=""
  (( dirty )) && color=red
  (( ahead > 0 )) && push=" with %{$fg_bold[magenta]%}unpushed%{$reset_color%}"
  PROMPT_GIT="on %{$fg_bold[$color]%}${branch}%{$reset_color%}"

  local info
  info=$($git log -1 --format='%h|%ar' 2>/dev/null) || { PROMPT_GIT+="$push"; return }
  PROMPT_GIT_COMMIT="%{$fg_bold[blue]%}${info%%|*}%{$reset_color%} %{$fg_bold[grey]%}${info#*|}%{$reset_color%}$push"
}

PROMPT=$'\n${PROMPT_EMOJI} %{$fg_bold[grey]%}%D{%Y-%m-%d} %D{%H:%M:%S.%. %Z}%{$reset_color%} %(?.%F{green}.%F{red}%?)%f${PROMPT_AWS}\n%{$fg_bold[cyan]%}%1/%\/%{$reset_color%} ${PROMPT_GIT} ${PROMPT_GIT_COMMIT}\n%F{242}$ %f'

precmd() {
  PROMPT_EMOJI=${PROMPT_EMOJIS[$(( RANDOM % ${#PROMPT_EMOJIS[@]} + 1 ))]}
  if [[ -n $AWS_PROFILE ]]; then
    PROMPT_AWS=" %{$fg_bold[yellow]%}☁ $AWS_PROFILE%{$reset_color%}"
  else
    PROMPT_AWS=""
  fi
  update_git_prompt
}
