if status is-interactive
  set -g fish_greeting ""
  set -g fish_key_bindings fish_vi_key_bindings
  bind -M insert ctrl-backspace backward-kill-word

  if uwsm check may-start && uwsm select
    exec uwsm start default
  end

  fish_config theme choose catppuccin-mocha
end

