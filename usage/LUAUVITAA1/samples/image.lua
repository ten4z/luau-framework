color.loadpalette() 
img = image.load("LUAUVITAA1/sce_sys/livearea/contents/bg0.png")
front = img:copy()
front:resize(960, 544)
x,y = 840, 500

while true do
	buttons.read()
	if front then 
		front:blit(0, 0) 
	end

	screen.flip()

	if buttons.released.start then 
		break 
	end
end
