
// Project: cobra 
// Created: 2025-07-24

// show all errors
SetErrorMode(2)

// set window properties
SetWindowTitle( "cobra" )
SetWindowSize( 1000, 500, 0 )
SetWindowAllowResize( 0 ) // allow the user to resize the window

// set display properties
SetVirtualResolution( 1000, 500 ) // doesn't have to match the window
SetOrientationAllowed( 1, 1, 1, 1 ) // allow both portrait and landscape on mobile devices
SetSyncRate( 30, 0 ) // 30fps instead of 60 to save battery
SetScissor( 0,0,0,0 ) // use the maximum available screen space, no black borders
UseNewDefaultFonts( 1 ) // since version 2.0.22 we can use nicer default fonts

#include "functions.agc"
#include "itens.agc"
ITENS()
posicoes()
gridinvent()
POSICAOITEM()
global mouse
mouse=CreateSprite(0)
SetSpriteSize(mouse,1,1)
SetSpriteVisible(mouse,0)
slot()
do
	
	global mouseX
	global mouseY
	mouseX=getpointerX()
	mouseY=getpointerY()
	menu()
    jogando()
    selecao()
    fusao()
    crono=timer()
	SetSpritePosition(mouse,mouseX,mouseY)


    Sync()
loop
