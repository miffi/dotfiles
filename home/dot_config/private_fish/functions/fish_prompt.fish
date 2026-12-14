function fish_prompt
  if test -n "$fish_private_mode"
    set_color -o magenta
    echo -n "[private] "
  end
  set_color -o blue
  echo -n (prompt_pwd)

  set_color red; fish_vcs_prompt

  set_color --reset
  echo -n " \$ "
end
