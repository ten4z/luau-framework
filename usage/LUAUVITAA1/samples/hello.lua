color.loadpalette()
while true do
	buttons.read()
	screen.print(20,25,"Hello PSVita from Lua",1,color.white)
	screen.print(20, 50,"ONElua - Interprete LUA para PlayStation®Vita/PlayStation®Portable.", 1, color.green)
	screen.print(20,75,"®2017 Team ONElua - ONElua.x10.mx", 1, color.blue)
	screen.flip()
	if buttons.released.start then break end
end