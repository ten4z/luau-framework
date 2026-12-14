
color.loadpalette()
while true do
    buttons.read()
    screen.print(20, 20,"Olá PlayStation Vita!.", 1, color.red)
    screen.flip()
    if buttons.released.start then break end
end
