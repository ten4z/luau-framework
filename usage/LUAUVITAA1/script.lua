-- Oficial ONElua Tester Modules
splash.new()
color.loadpalette()
back = image.load("back.png")
modulos = {"bemvindo","hello", "fornumbers", "image"}
labels = {
	"bemvindo",
	"hello",
	"fornumbers",
	"image",
}
logo = image.load("sce_sys/icon0.png")
over = 1
buttons.interval(8,8)
buttons.analogtodpad(60)
xtitle = 240
while true do
	buttons.read()
	if back then back:blit(0,0) end

	screen.clip(950-64,50+64,64)
		if logo then logo:blit(950-128,50) end
	screen.clip()

	xtitle = screen.print(xtitle,10,"Luau: Lua através de Algoritmos ",1,color.white,color.blue,__SLEFT, 480)
	for i=1,#modulos do
		if i == over then screen.print(10,30+(20*i-1),"->")	end
		screen.print(40,30+(20*i-1),modulos[i])
	end

	draw.fillrect(380,420,570,110,color.shine)
	draw.rect(380,420,570,110,color.white)
	screen.print(390,430,"Module Description:")
	screen.print(390,450,labels[over] or "No label..")

	screen.print(390,510,files.fullpath("LuauVitaA1/samples/",1)..modulos[over]..".lua")
	screen.print(950,10,os.date("%I:%M %p"),1,color.white,0x0,__ARIGHT)
	screen.print(950,30,"WorkDir: " + files.cdir(),1,color.white,0x0,__ARIGHT)

	screen.flip()

	if buttons.up then over -= 1 elseif buttons.down then over += 1 end
	if over < 1 then over = #modulos elseif over > #modulos then over = 1 end

	if buttons.cross then
		if files.exists("LuauVitaA1/samples/"..modulos[over]..".lua") then
			buttons.analogtodpad()
			dofile(("LuauVitaA1/samples/")..modulos[over]..".lua")
			buttons.analogtodpad(60)
		end
	end

end
