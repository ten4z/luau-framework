color.loadpalette()
while true do
	buttons.read()
	screen.print(20,0,"Você é dono de um Playstation Vita, Parabéns!",1,color.red)
	for k=1, 10 do
		screen.print(20,k*25,k .. ": Bem vindo ao seu Playstation Vita",1,color.green)
	end
	screen.print(20, 275,"Divirta-se.",1,color.blue)
	screen.flip()
	if buttons.released.start then break end
end

