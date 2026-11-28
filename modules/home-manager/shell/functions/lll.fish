if test (count $argv) -eq 0 # No arguments supplied
  ls
else if test -d $argv[1] # Directory
  ls $argv
else if string match -q "*.md" $argv[1] # Markdown
  glow $argv
else
  bat $argv
end;
