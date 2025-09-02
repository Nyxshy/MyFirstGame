//Itens
global EssenciaDeFogo=1
global EssenciadeVeneno=2
global FragDeTerraAncestral=3 
global GotaDeAguaPura=4
global LagrimaGolem=5
global LuzCeleste=6
global RaioCondensado=7
global SanguedeFenix=8
global SombrasEncapsuladas=9
global SoproDoVento=10
global fundo=11
global menu=12
global inventario=15
global iteminvent
global animation=20
global mesclar=21
global raio=22
global raios=23
global raio1=24
global raios1=25
global arvore=29
global circulo=30
global fundoarvore=31
global tutorial=33
//Itens

//MERGE
global vapor_flamejante = 100
global magma_ancestral = 101
global tempestade_de_chamas = 102
global fogo_corrosivo = 103
global lama_sagrada = 104
global brisa_molhada = 105
global orvalho_luminoso = 106
global chama_liquida = 107
global po_venenoso = 108
global pedra_luminosa = 109
global cristal_energizado = 110
global rocha_vital = 111
global tempestade_venenosa = 112
global brisa_sagrada = 113
global furacao_eletrico = 114
global rajada_vital = 115
global nevoa_sagrada = 116
global veneno_obscuro = 117
global toxico_eletrico = 118
global veneno_flamejante = 119
global eclipse_luminoso = 120
global faisca_celestial = 121
global aura_flamejante = 122
global luz_vital = 123
global raio_obscuro = 124
global chama_sombria = 125
global sombra_vital = 126
global relampago_flamejante = 127
global relampago_vital = 128
global fenix_vital = 129
global faisca_eterna = 130
global areia_cortante = 131
//MERGE
function ITENS()
//IMAGENS
LoadImage(1,"EssenciaDeFogo.png")
LoadImage(2,"EssenciadeVeneno.png")
LoadImage(3,"FragDeTerraAncestral.png")
LoadImage(4,"GotaDeAguaPura.png")
LoadImage(5,"LuzCeleste.png")
LoadImage(6,"RaioCondensado.png")
LoadImage(7,"SanguedeFenix.png")
LoadImage(8,"SombrasEncapsuladas.png")
LoadImage(9,"SoproDoVento.png")
LoadImage(10,"LagrimaGolem.png")
LoadImage(11,"sala.png")
LoadImage(12,"menu.png")
LoadImage(13,"iniciar.png")
LoadImage(14,"sair.png")
LoadImage(15,"inventario.png")
LoadImage(16,"iteminvent.png")
LoadImage(20,"25.png")
LoadImage(21,"mesclar.png")
LoadImage(22,"raio.png")
LoadImage(23,"raios.png")
LoadImage(arvore,"arvore.png")
LoadImage(circulo,"circulo.png")
LoadImage(fundoarvore,"arvorefundo.png")
LoadImage(tutorial,"tutorial.png")

//IMAGENS

//definição itens

EssenciaDeFogo=CreateSprite(1)
EssenciadeVeneno=CreateSprite(2)
FragDeTerraAncestral=CreateSprite(3)
GotaDeAguaPura=CreateSprite(4)
LagrimaGolem=CreateSprite(5)
LuzCeleste=CreateSprite(6)
RaioCondensado=CreateSprite(7)
SanguedeFenix=CreateSprite(8)
SombrasEncapsuladas=CreateSprite(9)
SoproDoVento=CreateSprite(10)
fundo=CreateSprite(11)
menu=Createsprite(12)
iniciar=CreateSprite(13)
sair=CreateSprite(14)
inventario=createsprite(15)
animation=CreateSprite(20)
raio=CreateSprite(22)
raio1=CreateSprite(22)
raios=CreateSprite(23)
raios1=CreateSprite(23)
arvore=CreateSprite(arvore)
circulo=CreateSprite(circulo)
fundoarvore=CreateSprite(fundoarvore)
tutorial=CreateSprite(tutorial)




global itens as integer[]
itens.insert(EssenciaDeFogo)
itens.insert(EssenciadeVeneno)
itens.insert(FragDeTerraAncestral)
itens.insert(GotaDeAguaPura)
itens.insert(LagrimaGolem)
itens.insert(LuzCeleste)
itens.insert(RaioCondensado)
itens.insert(SanguedeFenix)
itens.insert(SombrasEncapsuladas)
itens.insert(SoproDoVento)

//PAREI AQUI, ESTAVA DETERMINANDO A FORMA DE ARMAZENAR AS TRANSFORMAÇÕES, PENSEI EM COLOCAR TODOS OS ITENS GERAVEIS NUM VETOR, ASSIM EU PODERIA ASSOCIAR O ID DOS ITENS QUE JA TENHO COM O ID DO VETOR
//definição itens

//DEFINIÇÃO DE PROFUNDIDADE
SetSpriteDepth(EssenciaDeFogo,5)
SetSpriteDepth(EssenciadeVeneno,5)
SetSpriteDepth(FragDeTerraAncestral,5)
SetSpriteDepth(GotaDeAguaPura,5)
SetSpriteDepth(LagrimaGolem,5)
SetSpriteDepth(LuzCeleste,5)
SetSpriteDepth(RaioCondensado,5)
SetSpriteDepth(SanguedeFenix,5)
SetSpriteDepth(SombrasEncapsuladas,5)
SetSpriteDepth(SoproDoVento,5)
SetSpriteDepth(fundo,10)
SetSpriteDepth(menu,4)
SetSpriteDepth(inventario,9)
SetSpriteDepth(iniciar,4)
SetSpriteDepth(sair,4)
SetSpriteDepth(animation,3)
SetSpriteDepth(arvore,8)
SetSpriteDepth(circulo,5)
SetSpriteDepth(tutorial,4)

//DEFINIÇÃO DE PROFUNDIDADE

//DEFINIÇÃO DE TAMANHO
	SetSpriteScale(EssenciaDeFogo,0.124,0.124)
	SetSpriteScale(EssenciadeVeneno,0.124,0.124)
	SetSpriteScale(FragDeTerraAncestral,0.124,0.124)
	SetSpriteScale(GotaDeAguaPura,0.124,0.124)
	SetSpriteScale(LagrimaGolem,0.124,0.124)
	SetSpriteScale(LuzCeleste,0.124,0.124)
	SetSpriteScale(RaioCondensado,0.124,0.124)
	SetSpriteScale(SanguedeFenix,0.124,0.124)
	SetSpriteScale(SombrasEncapsuladas,0.124,0.124)
	SetSpriteScale(SoproDoVento,0.124,0.124)
	
	SetSpriteScale(arvore,0.16,0.16)
	SetSpriteScale(circulo,0.3,0.3)
	SetSpriteColorAlpha(circulo,255)
	
	

//DEFINIÇÃO DE TAMANHO
SetSpriteAnimation(raio,64,193,8)
SetSpriteAnimation(raio1,64,193,8)
SetSpriteAnimation(animation,64,64,126)
SetSpriteColorAlpha(animation,0)

SetSpriteColorAlpha(fundoarvore,0)

mesclar=CreateSprite(21)
	
		SetSpriteScale(mesclar, 0.3,0.3)
		SetSpriteDepth(mesclar,3)
			SetSpritePosition(mesclar,1000/2-GetSpriteWidth(mesclar)/2,500/2 - GetSpriteHeight(mesclar)/2)
			SetSpriteVisible(mesclar,0)
			SetSpriteScale(raio,2.5,2.5)
			SetSpritePosition(raio,275-GetSpriteWidth(raio)/2,-63)
			SetSpriteDepth(raio,1)
			
			
			SetSpriteAnimation(raios,64,64,259)
			SetSpriteDepth(raios,0)
			SetSpriteVisible(raios,0)
			
			SetSpriteAnimation(raios1,64,64,259)
			SetSpriteDepth(raios1,0)
			SetSpriteVisible(raios1,0)
			
			SetSpriteVisible(raio,0)
			SetSpriteVisible(raio1,0)
			
			SetSpritePosition(raios,GetSpritex(raio)-GetSpriteWidth(raios)-15,GetSpriteHeight(raio)-GetSpriteHeight(raios)*6+50)
			SetSpriteScale(raios,5,5)
			
			SetSpritePosition(raios1,595,150)
			SetSpriteScale(raios1,5,5)
			
			SetSpriteScale(raio1,2.5,2.5)
			SetSpriteDepth(raio1,1)
			
			SetSpritePosition(raio1,750-GetSpriteWidth(raio1)/2,-63)
			
global menusound=1
LoadSound(menusound,"menu.wav")
global play=2
LoadSound(play,"playsound.wav")
global tp=3
LoadSound(tp,"teleport.wav")
global zip=4
LoadSound(zip,"zip.wav")
global merge=5
LoadSound(merge,"merge.wav")



SetSpritePosition(arvore,1000-GetSpriteWidth(arvore),0)

//ITENS RESULTADOS DAS MESCLAS



// --- LOADIMAGE ---
LoadImage(vapor_flamejante,"vapor_flamejante.png")
LoadImage(magma_ancestral,"magma_ancestral.png")
LoadImage(tempestade_de_chamas,"tempestade_de_chamas.png")
LoadImage(fogo_corrosivo,"fogo_corrosivo.png")
LoadImage(lama_sagrada,"lama_sagrada.png")
LoadImage(brisa_molhada,"brisa_molhada.png")
LoadImage(orvalho_luminoso,"orvalho_luminoso.png")
LoadImage(chama_liquida,"chama_liquida.png")
LoadImage(po_venenoso,"po_venenoso.png")
LoadImage(pedra_luminosa,"pedra_luminosa.png")
LoadImage(cristal_energizado,"cristal_energizado.png")
LoadImage(rocha_vital,"rocha_vital.png")
LoadImage(tempestade_venenosa,"tempestade_venenosa.png")
LoadImage(brisa_sagrada,"brisa_sagrada.png")
LoadImage(furacao_eletrico,"furacao_eletrico.png")
LoadImage(rajada_vital,"rajada_vital.png")
LoadImage(nevoa_sagrada,"nevoa_sagrada.png")
LoadImage(veneno_obscuro,"veneno_obscuro.png")
LoadImage(toxico_eletrico,"toxico_eletrico.png")
LoadImage(veneno_flamejante,"veneno_flamejante.png")
LoadImage(eclipse_luminoso,"eclipse_luminoso.png")
LoadImage(faisca_celestial,"faisca_celestial.png")
LoadImage(aura_flamejante,"aura_flamejante.png")
LoadImage(luz_vital,"luz_vital.png")
LoadImage(raio_obscuro,"raio_obscuro.png")
LoadImage(chama_sombria,"chama_sombria.png")
LoadImage(sombra_vital,"sombra_vital.png")
LoadImage(relampago_flamejante,"relampago_flamejante.png")
LoadImage(relampago_vital,"relampago_vital.png")
LoadImage(fenix_vital,"fenix_vital.png")
LoadImage(faisca_eterna,"faisca_eterna.png")
LoadImage(areia_cortante,"areia_cortante.png")

// --- CREATESPRITE ---
vapor_flamejante=CreateSprite(vapor_flamejante)
magma_ancestral=CreateSprite(magma_ancestral)
tempestade_de_chamas=CreateSprite(tempestade_de_chamas)
fogo_corrosivo=CreateSprite(fogo_corrosivo)
lama_sagrada=CreateSprite(lama_sagrada)
brisa_molhada=CreateSprite(brisa_molhada)
orvalho_luminoso=CreateSprite(orvalho_luminoso)
chama_liquida=CreateSprite(chama_liquida)
po_venenoso=CreateSprite(po_venenoso)
pedra_luminosa=CreateSprite(pedra_luminosa)
cristal_energizado=CreateSprite(cristal_energizado)
rocha_vital=CreateSprite(rocha_vital)
tempestade_venenosa=CreateSprite(tempestade_venenosa)
brisa_sagrada=CreateSprite(brisa_sagrada)
furacao_eletrico=CreateSprite(furacao_eletrico)
rajada_vital=CreateSprite(rajada_vital)
nevoa_sagrada=CreateSprite(nevoa_sagrada)
veneno_obscuro=CreateSprite(veneno_obscuro)
toxico_eletrico=CreateSprite(toxico_eletrico)
veneno_flamejante=CreateSprite(veneno_flamejante)
eclipse_luminoso=CreateSprite(eclipse_luminoso)
faisca_celestial=CreateSprite(faisca_celestial)
aura_flamejante=CreateSprite(aura_flamejante)
luz_vital=CreateSprite(luz_vital)
raio_obscuro=CreateSprite(raio_obscuro)
chama_sombria=CreateSprite(chama_sombria)
sombra_vital=CreateSprite(sombra_vital)
relampago_flamejante=CreateSprite(relampago_flamejante)
relampago_vital=CreateSprite(relampago_vital)
fenix_vital=CreateSprite(fenix_vital)
faisca_eterna=CreateSprite(faisca_eterna)
areia_cortante=CreateSprite(areia_cortante)

// --- SETSPRITEDEPTH ---
SetSpriteDepth(vapor_flamejante,4)
SetSpriteDepth(magma_ancestral,5)
SetSpriteDepth(tempestade_de_chamas,5)
SetSpriteDepth(fogo_corrosivo,5)
SetSpriteDepth(lama_sagrada,5)
SetSpriteDepth(brisa_molhada,5)
SetSpriteDepth(orvalho_luminoso,5)
SetSpriteDepth(chama_liquida,5)
SetSpriteDepth(po_venenoso,5)
SetSpriteDepth(pedra_luminosa,5)
SetSpriteDepth(cristal_energizado,5)
SetSpriteDepth(rocha_vital,5)
SetSpriteDepth(tempestade_venenosa,5)
SetSpriteDepth(brisa_sagrada,5)
SetSpriteDepth(furacao_eletrico,5)
SetSpriteDepth(rajada_vital,5)
SetSpriteDepth(nevoa_sagrada,5)
SetSpriteDepth(veneno_obscuro,5)
SetSpriteDepth(toxico_eletrico,5)
SetSpriteDepth(veneno_flamejante,5)
SetSpriteDepth(eclipse_luminoso,5)
SetSpriteDepth(faisca_celestial,5)
SetSpriteDepth(aura_flamejante,5)
SetSpriteDepth(luz_vital,5)
SetSpriteDepth(raio_obscuro,5)
SetSpriteDepth(chama_sombria,5)
SetSpriteDepth(sombra_vital,5)
SetSpriteDepth(relampago_flamejante,5)
SetSpriteDepth(relampago_vital,5)
SetSpriteDepth(fenix_vital,5)
SetSpriteDepth(faisca_eterna,5)
SetSpriteDepth(areia_cortante,5)

// --- SETSPRITESCALE ---
SetSpriteScale(vapor_flamejante,0.124,0.124)
SetSpriteScale(magma_ancestral,0.124,0.124)
SetSpriteScale(tempestade_de_chamas,0.124,0.124)
SetSpriteScale(fogo_corrosivo,0.124,0.124)
SetSpriteScale(lama_sagrada,0.124,0.124)
SetSpriteScale(brisa_molhada,0.124,0.124)
SetSpriteScale(orvalho_luminoso,0.124,0.124)
SetSpriteScale(chama_liquida,0.124,0.124)
SetSpriteScale(po_venenoso,0.124,0.124)
SetSpriteScale(pedra_luminosa,0.124,0.124)
SetSpriteScale(cristal_energizado,0.124,0.124)
SetSpriteScale(rocha_vital,0.124,0.124)
SetSpriteScale(tempestade_venenosa,0.124,0.124)
SetSpriteScale(brisa_sagrada,0.124,0.124)
SetSpriteScale(furacao_eletrico,0.124,0.124)
SetSpriteScale(rajada_vital,0.124,0.124)
SetSpriteScale(nevoa_sagrada,0.124,0.124)
SetSpriteScale(veneno_obscuro,0.124,0.124)
SetSpriteScale(toxico_eletrico,0.124,0.124)
SetSpriteScale(veneno_flamejante,0.124,0.124)
SetSpriteScale(eclipse_luminoso,0.124,0.124)
SetSpriteScale(faisca_celestial,0.124,0.124)
SetSpriteScale(aura_flamejante,0.124,0.124)
SetSpriteScale(luz_vital,0.124,0.124)
SetSpriteScale(raio_obscuro,0.124,0.124)
SetSpriteScale(chama_sombria,0.124,0.124)
SetSpriteScale(sombra_vital,0.124,0.124)
SetSpriteScale(relampago_flamejante,0.124,0.124)
SetSpriteScale(relampago_vital,0.124,0.124)
SetSpriteScale(fenix_vital,0.124,0.124)
SetSpriteScale(faisca_eterna,0.124,0.124)
SetSpriteScale(areia_cortante,0.124,0.124)

// --- SETSPRITEVISIBLE ---
SetSpriteVisible(vapor_flamejante,0)
SetSpriteVisible(magma_ancestral,0)
SetSpriteVisible(tempestade_de_chamas,0)
SetSpriteVisible(fogo_corrosivo,0)
SetSpriteVisible(lama_sagrada,0)
SetSpriteVisible(brisa_molhada,0)
SetSpriteVisible(orvalho_luminoso,0)
SetSpriteVisible(chama_liquida,0)
SetSpriteVisible(po_venenoso,0)
SetSpriteVisible(pedra_luminosa,0)
SetSpriteVisible(cristal_energizado,0)
SetSpriteVisible(rocha_vital,0)
SetSpriteVisible(tempestade_venenosa,0)
SetSpriteVisible(brisa_sagrada,0)
SetSpriteVisible(furacao_eletrico,0)
SetSpriteVisible(rajada_vital,0)
SetSpriteVisible(nevoa_sagrada,0)
SetSpriteVisible(veneno_obscuro,0)
SetSpriteVisible(toxico_eletrico,0)
SetSpriteVisible(veneno_flamejante,0)
SetSpriteVisible(eclipse_luminoso,0)
SetSpriteVisible(faisca_celestial,0)
SetSpriteVisible(aura_flamejante,0)
SetSpriteVisible(luz_vital,0)
SetSpriteVisible(raio_obscuro,0)
SetSpriteVisible(chama_sombria,0)
SetSpriteVisible(sombra_vital,0)
SetSpriteVisible(relampago_flamejante,0)
SetSpriteVisible(relampago_vital,0)
SetSpriteVisible(fenix_vital,0)
SetSpriteVisible(faisca_eterna,0)
SetSpriteVisible(areia_cortante,0)
global merges as integer[32]
merges[0] = vapor_flamejante
merges[1] = magma_ancestral
merges[2] = tempestade_de_chamas
merges[3] = fogo_corrosivo
merges[4] = lama_sagrada
merges[5] = brisa_molhada
merges[6] = orvalho_luminoso
merges[7] = chama_liquida
merges[8] = po_venenoso
merges[9] = pedra_luminosa
merges[10] = cristal_energizado
merges[11] = rocha_vital
merges[12] = tempestade_venenosa
merges[13] = brisa_sagrada
merges[14] = furacao_eletrico
merges[15] = rajada_vital
merges[16] = nevoa_sagrada
merges[17] = veneno_obscuro
merges[18] = toxico_eletrico
merges[19] = veneno_flamejante
merges[20] = eclipse_luminoso
merges[21] = faisca_celestial
merges[22] = aura_flamejante
merges[23] = luz_vital
merges[24] = raio_obscuro
merges[25] = chama_sombria
merges[26] = sombra_vital
merges[27] = relampago_flamejante
merges[28] = relampago_vital
merges[29] = fenix_vital
merges[30] = faisca_eterna
merges[31] = areia_cortante

for i=0 to 31
	SetSpriteColorAlpha(merges[i],0)
next i
global tut=40
LoadImage(tut,"comojoga.png")
tut=CreateSprite(tut)
SetSpriteDepth(tut,4)
SetSpriteVisible(tut,0)

endfunction
