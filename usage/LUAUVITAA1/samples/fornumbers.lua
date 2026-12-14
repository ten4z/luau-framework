color.loadpalette()
while true do
	buttons.read()
	for k=1, 10 do
		screen.print(20,k*25,k,1,color.red)
	end
	screen.flip()
	if buttons.released.start then break end
end

