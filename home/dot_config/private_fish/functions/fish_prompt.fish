function fish_prompt
  set_color -o blue; echo -n (prompt_pwd)
  set_color red; fish_vcs_prompt
  set_color white; echo -n " | "
end
