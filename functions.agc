
//MAQUINA DE ESTADO
global ESPERANDO=0
global JOGANDO=1
global SAINDO=2
global INVENT=3
global ARV = 4
global ESTADOATUAL
global ESTADOANTES
global MESA=2
global SIM=1
global NAO=2
global ITEM=1
global NAOUNIR=1
global UNIR=2
global tempoalvo as float=0
global cronoativo=0
global crono as float =0
global item_mescla1=0
global item_mescla2=0
global tam=0
//MAQUINA DE ESTADO
	
	global slotitem as integer[]
	global slot
	global itemID
	
//MENU
global iniciar
global sair 
//MENU

function posicoes()
SetSpriteSize(iniciar, GetSpriteWidth(iniciar)/4, GetSpriteHeight(iniciar)/4)
SetSpriteSize(sair, GetSpriteWidth(sair)/4, GetSpriteHeight(sair)/4)
SetSpriteSize(tutorial, GetSpriteWidth(tutorial)/2.5, GetSpriteHeight(tutorial)/2.5)


SetSpritePosition(iniciar,500-GetSpriteWidth(iniciar)/2,500/4)
SetSpritePosition(sair,500-GetSpriteWidth(sair)/2,500/3+50)
SetSpritePosition(tutorial,500-GetSpriteWidth(tutorial)/2,300)

SetSpritePosition(inventario,-5,GetSpriteHeight(inventario)-200)
SetSpriteSize(inventario, GetSpriteWidth(inventario)/6,GetSpriteHeight(inventario)/6)
endfunction

function menu()
	showinvent()

	
	
	if ESTADOATUAL=JOGANDO
		SetSpriteVisible(menu,0)
		SetSpriteVisible(tutorial,0)
		SetSpriteVisible(iniciar,0)
		SetSpriteVisible(sair,0)
		SetSpriteVisible(inventario,1)
		SetSpriteVisible(fundo,1)	
		SetSpriteColorAlpha(inventario,255)
		SetSpriteColorAlpha(arvore,255)
		SetSpriteColorAlpha(fundoarvore,0)
		SetSpriteColorAlpha(circulo,0)
		StopSound(menusound)
		
	elseif ESTADOATUAL=ESPERANDO
		PlaySound(menusound,20,1)
		SetSpriteVisible(menu,1)
		SetSpriteVisible(inventario,0)
	elseif ESTADOATUAL=SAINDO
		end
	endif
	if mouseX > GetSpriteX(iniciar) and mouseX < GetSpriteX(iniciar) + GetSpriteWidth(iniciar) and GetPointerState()
        if mouseY > GetSpriteY(iniciar) and mouseY < GetSpriteY(iniciar) + GetSpriteHeight(iniciar) and ESTADOATUAL=ESPERANDO
			cronoativo=1
			playsound(play,100,0)
			if cronoativo=1  then tempoalvo=crono+0.2
		endif
	endif
	if crono>=tempoalvo and cronoativo=1
		ESTADOATUAL=JOGANDO
		cronoativo=0
	endif
	if mouseX > GetSpriteX(sair) and mouseX < GetSpriteX(sair) + GetSpriteWidth(sair) and GetPointerState()
        if mouseY > GetSpriteY(sair) and mouseY < GetSpriteY(sair) + GetSpriteHeight(sair) and ESTADOATUAL=ESPERANDO
			ESTADOATUAL=SAINDO
		endif
	endif
	
	if ESTADOATUAL=ESPERANDO and GetSpriteCollision(mouse,tutorial) and GetPointerPressed()
		SetSpriteVisible(tut,1)
		SetSpriteColorAlpha(tut,255)
	endif
	if GetRawKeyPressed(65)
			SetSpriteColorAlpha(tut,0)
		endif
endfunction

function jogando()
    if GetPointerState() = 1 
        if ESTADOATUAL = JOGANDO
            if GetSpriteCollision(mouse,inventario)
                    ESTADOATUAL = INVENT
                    PlaySound(zip,100,0)
                    showinvent()
                    MESA = SIM
                    SetSpriteVisible(inventario,0)
                    SetSpriteColorAlpha(arvore,0)
                endif
            endif
        endif

        if ESTADOATUAL <> INVENT and ESTADOATUAL <> ESPERANDO and GetSpriteVisible(mesclar)=0
            if GetSpriteCollision(mouse,arvore) and GetPointerState() = 1 
                    SetSpriteColorAlpha(fundoarvore,230)
                    ESTADOATUAL = ARV
                    SetSpriteColorAlpha(inventario,0)
                    SetSpriteColorAlpha(arvore,0)   
                    showtree()
                endif
            endif
     
   

    if GetRawKeyPressed(65) = 1 
        if ESTADOATUAL <> ESPERANDO 
            showinvent()
            unshowtree()
            ESTADOATUAL = JOGANDO
        endif
    endif

endfunction

global slotinventario as integer[]
global slotID
function showinvent()
		if ESTADOATUAL = INVENT 
		for i=0 to slotinventario.length step 1
			slotID=slotinventario[i]
			SetSpriteColorAlpha(slotID,255)
			SetSpriteDepth(slotID,6)
			SetSpriteColorAlpha(fundo,100)	
			
		next i 
		elseif ESTADOATUAL=JOGANDO or ESTADOATUAL=ESPERANDO
		for i=0 to slotinventario.length step 1
			slotID=slotinventario[i]
			SetSpriteColorAlpha(slotID,0)
			SetSpriteColorAlpha(fundo,255)
		next i
	endif
	showitens()
	
endfunction
	global linhas as integer = 1
	global colunas as integer = 10
	global dist as integer = 95
function gridinvent()
	xAtual=50
	proxX=0
	yInicial=50
	proxY=0
	
	for j=1 to linhas step 1
		
	for i=1 to colunas step 1
		inventID=createsprite(16)
		SetSpritePosition(inventID,xAtual,yInicial)
		proxX=xAtual+dist
		xAtual=proxX
		slotinventario.insert(inventID)
	
	next i
		xAtual=xAtual
		yInicial=yInicial+dist
	next j
endfunction

function showitens()
 if ESTADOATUAL=INVENT 
	for i=0 to tam step 1
		itemID=itens[i]
		SetSpriteColorAlpha(itemID,255)
		next i
elseif ESTADOATUAL=JOGANDO 
	for i=0 to itens.length step 1
		itemID=itens[i]
		if getspritey(itemID)<250
		SetSpriteColorAlpha(itemID,0)
		endif
	next i
	
endif
endfunction
	
function POSICAOITEM()
	xInicial=50
	yInicial=50
for j=1 to linhas step 1
		xAtual=xInicial
	for i=0 to itens.length step 1
		itemID=itens[i]
		SetSpritePosition(itemID,xAtual,yInicial)
		proxX=xAtual+dist
		xAtual=proxX	
	next i
	
	next j
endfunction

function selecao()
	
	if ESTADOATUAL=INVENT
		for i=0 to itens.length step 1
			itemID=itens[i]
		if slotitem.length <1
			if mouseX > GetSpritex(itemID) and mouseX <getspritex(itemID) + GetSpriteWidth(itemID) and GetPointerPressed() and GetSpriteVisible(itemID)=1
				if mouseY > GetSpritey(itemID) and mouseY <getspritey(itemID) + GetSpriteHeight(itemID) 
					SetSpriteColorAlpha(itemID,50)
					slot=itemID
					slotitem.insert(slot)
					PlaySound(tp,100,0)
					item()
				endif
			endif
		else 
			ESTADOATUAL=JOGANDO
		endif
		next i 
	endif
	endfunction
	global item1=0
	global item2=0
function item()

	xSlot1=200
	ySlot1=280
	xSlot2=680
	ySlot2=280
	if slotitem.length=0
		item1=CloneSprite(slot)
		if GetSpriteExists(item1)
			item_mescla1=GetSpriteImageID(item1)
		endif
		SetSpriteColorAlpha(animation,255)
		PlaySprite(animation, 20,0,71,84)
		SetSpritePosition(animation,270/2,410/2)
		SetSpriteScale(animation,4,4)
		SetSpritePosition(item1,xSlot1,ySlot1)
		SetSpriteColorAlpha(item1,255)
		SetSpriteVisible(item1,1)
		SetSpriteScale(item1,0.3,0.3)
		
	else
		item2=CloneSprite(slot)
		if GetSpriteExists(item2)
			item_mescla2=GetSpriteImageID(item2)
		endif
		PlaySprite(animation, 20,0,71,84)
		SetSpritePosition(animation,750-128,415/2)
		SetSpritePosition(item2,xSlot2,ySlot2)
		SetSpriteColorAlpha(item2,255)
		SetSpriteVisible(item2,1)
		SetSpriteScale(item2,0.3,0.3)
		ITEM=UNIR
	endif
	endfunction
	

	
function fusao()
	crono=timer()
	if ITEM = UNIR
		
    SetSpriteVisible(mesclar, 1)
    
		if GetPointerPressed() = 1
			sprite_clicado_id = GetSpriteHit(mouseX, mouseY)
        
			if sprite_clicado_id = mesclar
				
				SetSpriteVisible(raio,1)
				SetSpriteVisible(raio1,1)
				playsprite(raio, 24, 0, 1, 8)
				PlaySprite(raio1,22,0,1,12)
				cronoativo=1
				tempoalvo=crono+0.2
				if GetSpriteExists(slot)
					
					PlaySprite(raios,16,0,132,144)
					SetSpriteVisible(raios,1)
					PlaySprite(raios,16,0,132,144)
					
					PlaySprite(raios1,16,0,132,144)
					SetSpriteVisible(raios1,1)
					PlaySprite(raios1,16,0,132,144)
					PlaySound(merge,20,0)
					cronoativo=1
				
					
				endif
			endif
		endif 
    endif
    if cronoativo = 1 and slotitem.length>0
		if crono>=tempoalvo
			cronoativo=0
			delete()
			
		endif
	endif		
	
	if ITEM=NAOUNIR
		
	SetSpriteVisible(mesclar, 0)
		resultado()
	endif


endfunction

function resultado()
	if item_mescla1 = 1 and item_mescla2 = 4 or (item_mescla1 = 4 and item_mescla2 = 1) 
    SetSpriteVisible(merges[0],1)

    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 1 and item_mescla2 = 3) or (item_mescla1 = 3 and item_mescla2 = 1) 
    SetSpriteVisible(merges[1],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 1 and item_mescla2 = 10) or (item_mescla1 = 10 and item_mescla2 = 1) 
    SetSpriteVisible(merges[2],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 1 and item_mescla2 = 2) or (item_mescla1 = 2 and item_mescla2 = 1) 
    SetSpriteVisible(merges[3],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 4 and item_mescla2 = 3) or (item_mescla1 = 3 and item_mescla2 = 4) 
    SetSpriteVisible(merges[4],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 4 and item_mescla2 = 10) or (item_mescla1 = 10 and item_mescla2 = 4) 
    SetSpriteVisible(merges[5],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 4 and item_mescla2 = 6) or (item_mescla1 = 6 and item_mescla2 = 4) 
    SetSpriteVisible(merges[6],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 4 and item_mescla2 = 8) or (item_mescla1 = 8 and item_mescla2 = 4) 
    SetSpriteVisible(merges[7],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 3 and item_mescla2 = 2) or (item_mescla1 = 2 and item_mescla2 = 3) 
    SetSpriteVisible(merges[8],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 3 and item_mescla2 = 6) or (item_mescla1 = 6 and item_mescla2 = 3) 
    SetSpriteVisible(merges[9],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 3 and item_mescla2 = 7) or (item_mescla1 = 7 and item_mescla2 = 3) 
    SetSpriteVisible(merges[10],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 3 and item_mescla2 = 5) or (item_mescla1 = 5 and item_mescla2 = 3) 
    SetSpriteVisible(merges[11],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 10 and item_mescla2 = 2) or (item_mescla1 = 2 and item_mescla2 = 10) 
    SetSpriteVisible(merges[12],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 10 and item_mescla2 = 6) or (item_mescla1 = 6 and item_mescla2 = 10) 
    SetSpriteVisible(merges[13],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 10 and item_mescla2 = 7) or (item_mescla1 = 7 and item_mescla2 = 10) 
    SetSpriteVisible(merges[14],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 10 and item_mescla2 = 5) or (item_mescla1 = 5 and item_mescla2 = 10) 
    SetSpriteVisible(merges[15],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 2 and item_mescla2 = 6) or (item_mescla1 = 6 and item_mescla2 = 2) 
    SetSpriteVisible(merges[16],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 2 and item_mescla2 = 9) or (item_mescla1 = 9 and item_mescla2 = 2) 
    SetSpriteVisible(merges[17],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 2 and item_mescla2 = 7) or (item_mescla1 = 7 and item_mescla2 = 2) 
    SetSpriteVisible(merges[18],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 2 and item_mescla2 = 8) or (item_mescla1 = 8 and item_mescla2 = 2) 
    SetSpriteVisible(merges[19],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 6 and item_mescla2 = 9) or (item_mescla1 = 9 and item_mescla2 = 6) 
    SetSpriteVisible(merges[20],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 6 and item_mescla2 = 7) or (item_mescla1 = 7 and item_mescla2 = 6) 
    SetSpriteVisible(merges[21],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 6 and item_mescla2 = 8) or (item_mescla1 = 8 and item_mescla2 = 6) 
    SetSpriteVisible(merges[22],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 6 and item_mescla2 = 5) or (item_mescla1 = 5 and item_mescla2 = 6) 
    SetSpriteVisible(merges[23],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 9 and item_mescla2 = 7) or (item_mescla1 = 7 and item_mescla2 = 9) 
    SetSpriteVisible(merges[24],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 9 and item_mescla2 = 8) or (item_mescla1 = 8 and item_mescla2 = 9) 
    SetSpriteVisible(merges[25],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 9 and item_mescla2 = 5) or (item_mescla1 = 5 and item_mescla2 = 9) 
    SetSpriteVisible(merges[26],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 7 and item_mescla2 = 8) or (item_mescla1 = 8 and item_mescla2 = 7) 
    SetSpriteVisible(merges[27],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 7 and item_mescla2 = 5) or (item_mescla1 = 5 and item_mescla2 = 7) 
    SetSpriteVisible(merges[28],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 8 and item_mescla2 = 5) or (item_mescla1 = 5 and item_mescla2 = 8) 
    SetSpriteVisible(merges[29],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 1 and item_mescla2 = 7) or (item_mescla1 = 7 and item_mescla2 = 1) 
    SetSpriteVisible(merges[30],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

if (item_mescla1 = 3 and item_mescla2 = 10) or (item_mescla1 = 10 and item_mescla2 = 3) 
    SetSpriteVisible(merges[31],1)
    item_mescla1 = 0
    item_mescla2 = 0
endif

tam=itens.length
if GetRawKeyPressed(32)
	for i=0 to 31
		SetSpriteVisible(merges[i],1)
	next i
endif
endfunction

function delete()
	if GetSpriteExists(slotitem[0])
		if GetSpriteExists(item1)
			DeleteSprite(item1)
		endif
		if GetSpriteExists(item2)
			DeleteSprite(item2)
		endif
	slotitem.remove(1)
	slotitem.remove(0)
	endif
	ITEM=NAOUNIR
endfunction
global circles as integer[4,8]
function slot()
        px = 10
        py = 0
        dis = 120
        for i = 1 to 4
            for j = 1 to 8
                circles[i,j] = CloneSprite(circulo)
                SetSpriteVisible(circles[i,j], 0)
                SetSpritePosition(circles[i,j], px, py)
                px = px + dis
            next j
            py = py + dis + 10
            px = 10
        next i

 	
endfunction

function unshowtree()
    for i = 1 to 4
        for j = 1 to 8
            SetSpriteVisible(circles[i,j], 0)
        next j
    next i
    for i=0 to 31
	SetSpriteColorAlpha(merges[i],0)
	next i
endfunction

	
function showtree()
    for i = 1 to 4
        for j = 1 to 8
            SetSpriteVisible(circles[i,j], 1)
        next j
    next i
	for i=0 to 31
	SetSpriteColorAlpha(merges[i],255)
next i

for k = 0 to 31
    linha = Floor(k / 8) + 1
    coluna = mod(k,8) + 1

    SetSpritePosition(merges[k],
        GetSpriteX(circles[linha, coluna]) + GetSpriteWidth(circles[linha, coluna])/2 - GetSpriteWidth(merges[k])/2,
        GetSpriteY(circles[linha, coluna]) + GetSpriteHeight(circles[linha, coluna])/2 - GetSpriteHeight(merges[k])/2)
next k


endfunction
