if isatty stdin
    fish_clipboard_paste
else
    fish_clipboard_copy
end
