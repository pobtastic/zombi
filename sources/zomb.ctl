; Copyright UbiSoft Ltd 1990, 2027 ArcadeGeek LTD.
; Label naming is loosely based on Action_ActionName_SubAction e.g.
; Print_HighScore_Loop.

> $4000 @start
> $4000 @remote=loader:$4000
> $4000 @expand=#DEF(#COLOUR(id)#LET(ink=$id&$07)#IF({ink}>=$00)(INK:#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE)), #LET(paper=$id>>$03&$07)#IF({paper}>=$00)(PAPER:#MAP({paper})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#LET(bright=$id&$40)#IF({bright}>$00)( (BRIGHT))#LET(flash=$id&$80)#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF(#INK(id)#LET(bright=$id&$40)#LET(flash=$id&$80)#LET(ink=$id&$07)#IF({ink}>=$00)(#MAP({ink})(UNKNOWN,$00:BLACK,$01:BLUE,$02:RED,$03:MAGENTA,$04:GREEN,$05:CYAN,$06:YELLOW,$07:WHITE))#IF({bright}>$00)( (BRIGHT))#IF({flash}>$00)( (FLASH: ON)))
> $4000 @expand=#DEF1(#SKOOLKID(addr,anchor=0)(name)#HTML(<a rel="noopener nofollow" href="https://skoolkit.ca/disassemblies/rom/#IF({{mode[base]}}==16)(hex/)asm/#IF({{mode[base]}}==16)(#EVAL({addr},16,4),#EVAL({addr})).html#IF({anchor})(#CHR(35)#IF({{mode[base]}}==16)(#EVAL({anchor},16,4),#EVAL({anchor})))">){name}#HTML(</a>))
> $4000 @expand=#DEF(#POKE()(anchor,text) #LINK(Pokes#$anchor)($text))
> $4000 @expand=#DEF(#BUG()(anchor,text) #LINK(Bugs#$anchor)($text))
> $4000 @expand=#DEF(#TILE(id)#EVAL($9C3A+$100*#PEEK($98B6+$02*($id))+#PEEK($98B7+$02*($id))))
> $4000 @expand=#DEF(#ROOM(id)(name)#PUSHS #POKES$E404,$01;$EA20,$00,$0640 #SIM(start=$DAC4,stop=$DB45,a=$id,sp=$5B00)#UDGARRAY$14,$38,$02,$14($EA20-$EFD3-$01-$A0)($name)#POPS)
> $4000 @expand=#DEF(#ENEMY(id,stage)(name)#PUSHS #POKES$E404,$01;$E3E1,$01;$E408,$stage;$EA20,$00,$0640 #SIM(start=$DAC4,stop=$DB45,a=$id,sp=$5B00)#SIM(start=$DC0C,stop=$DC49,sp=$5B00)#UDGARRAY$14,$38,$02,$14($EA20-$EFD3-$01-$A0)($name)#POPS)
> $4000 @set-handle-unsupported-macros=1
b $4000 Control Panel
@ $4000 org=$4000
@ $4000 label=ControlPanel
D $4000 This is the second of the two screens which are loaded by #R$FF00. It
. replaces the #R$4000@loader(loading screen), and stays on the screen during
. the game.
N $4000 #UDGTABLE
. { =h Zombi Control Panel. }
. { #SCR$02(control-panel) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

g $5B00 Portraits Buffer
@ $5B00 label=PortraitsBuffer
D $5B00 The portraits of the four characters, copied (and inverted) from the
. screen by #R$C649. Each one is #N$04 bytes wide and #N$20 rows high.
  $5B00,$0200,$04

g $5D00 Objects Backup
@ $5D00 label=ObjectsBackup
D $5D00 A copy of the location, co-ordinates and flags of every object in
. #R$F420, made by #R$C649. #R$D110 puts them back for each new game.
  $5D00,$01BC,$04

u $5EBC
  $5EBC,$0144

b $6000 Room Outline Offsets
@ $6000 label=Table_RoomOutlineOffsets
D $6000 One word for each room (starting from room #N$01), which is added to
. #R$60A6 to find the outline of the room. Some rooms share the same outline.
W $6000,$A6,$02

b $60A6 Room Outlines
@ $60A6 label=RoomOutlines
D $60A6 The lines which make up each room, drawn by #R$D639. The first byte is
. the texture level. After that is the vertical and horizontal starting
. position, then pairs of co-ordinates to draw a line to. A byte with bit 7 set
. starts a new line, #N$FE is followed by a new line pattern and #N$FF is the
. terminator.
  $60A6,$52,$08 Room #N$01: Basement stairs.
  $60F8,$72,$08 Room #N$02: Basement corridor.
  $616A,$60,$08 Room #N$03: Basement corridor.
  $61CA,$3E,$08 Room #N$04: Basement corridor.
  $6208,$38,$08 Room #N$05: Basement corridor.
  $6240,$2C,$08 Room #N$06: Basement corridor.
  $626C,$52,$08 Room #N$07: Basement corridor.
  $62BE,$52,$08 Room #N$08: Basement lift.
  $6310,$50,$08 Room #N$09: Basement corridor.
  $6360,$44,$08 Room #N$0A: Basement corridor.
  $63A4,$84,$08 Room #N$0B: Cold store.
  $6428,$68,$08 Room #N$0C: Basement corridor.
  $6490,$5A,$08 Room #N$0D: Basement corridor.
  $64EA,$60,$08 Room #N$0E: Basement corridor.
  $654A,$70,$08 Room #N$0F: Basement corridor.
  $65BA,$A2,$08 Room #N$10: Basement corridor.
  $665C,$7C,$08 Room #N$11: Fuse box.
  $66D8,$42,$08 Room #N$12: Stairs to the basement.
  $671A,$017E,$08 Room #N$13: First level corridor.
  $6898,$010C,$08 Room #N$14: Food shop.
  $69A4,$013E,$08 Room #N$15: Bookshop.
  $6AE2,$01AE,$08 Room #N$16: First level corridor.
  $6C90,$2E,$08 Room #N$17: First level corridor.
  $6CBE,$68,$08 Room #N$18: First level corridor.
  $6D26,$9C,$08 Room #N$19: First level escalator.
  $6DC2,$013E,$08 Room #N$1A: Plant shop.
  $6F00,$012C,$08 Room #N$1B: First level corridor.
  $702C,$DE,$08 Room #N$1C: Optician.
  $710A,$0112,$08 Room #N$1D: Hi-fi shop.
  $721C,$014E,$08 Room #N$1E: First level corridor.
  $736A,$B4,$08 Room #N$1F: First level corridor.
  $741E,$BE,$08 Room #N$20: First level corridor.
  $74DC,$010A,$08 Room #N$21: First level lift.
  $75E6,$FC,$08 Room #N$22: Furniture shop.
  $76E2,$015C,$08 Room #N$23: Restaurant.
  $783E,$BC,$08 Room #N$24: Second level lift.
  $78FA,$0138,$08 Room #N$25: Second level corridor.
  $7A32,$01A4,$08 Room #N$26: Hardware shop.
  $7BD6,$0156,$08 Room #N$27: Computer shop.
  $7D2C,$0182,$08 Room #N$28: Second level corridor.
  $7EAE,$010A,$08 Room #N$29: Gun shop.
  $7FB8,$0192,$08 Room #N$2A: Second level corridor.
  $814A,$42,$08 Room #N$2B: Second level corridor.
  $818C,$54,$08 Room #N$2C: Second level corridor.
  $81E0,$BA,$08 Rooms #N($2D), #N($39) and #N$3C.
  $829A,$0160,$08 Room #N$2E: Balcony.
  $83FA,$C2,$08 Room #N$2F: Office.
  $84BC,$BA,$08 Room #N$30: Video shop.
  $8576,$DA,$08 Room #N$31: Third level lift.
  $8650,$01B6,$08 Room #N$32: Third level corridor.
  $8806,$AE,$08 Room #N$33: Pharmacy.
  $88B4,$019E,$08 Room #N$34: Third level corridor.
  $8A52,$0142,$08 Room #N$35: Sports shop.
  $8B94,$01BE,$08 Room #N$36: Third level corridor.
  $8D52,$44,$08 Room #N$37: Third level corridor.
  $8D96,$64,$08 Room #N$38: Third level corridor.
  $8DFA,$017A,$08 Room #N$3A: Electronics shop.
  $8F74,$0108,$08 Room #N$3B: Control room.
  $907C,$76,$08 Room #N$3D: Way to the roof.
  $90F2,$6C,$08 Room #N$3E: Roof.
  $915E,$012E,$08 Room #N$3F: Lift.
  $928C,$BC,$08 Room #N$40: Left entrance.
  $9348,$FC,$08 Room #N$41: Main entrance.
  $9444,$72,$08 Room #N$42: Right entrance.
  $94B6,$1A,$08 Room #N$43: Outside.
  $94D0,$3A,$08 Room #N$44: Outside.
  $950A,$3A,$08 Room #N$45: Outside.
  $9544,$18,$08 Room #N$46: Outside.
  $955C,$38,$08 Room #N$47: Outside.
  $9594,$38,$08 Room #N$48: Outside.
  $95CC,$22,$08 Room #N$49: Outside.
  $95EE,$1A,$08 Room #N$4A: Outside.
  $9608,$011A,$08 Rooms #N($4B), #N($50) and #N$51.
  $9722,$F2,$08 Room #N$4C: Helicopter cockpit.
  $9814,$1A,$08 Rooms #N($4D), #N($52) and #N$53.
  $982E,$46,$08 Room #N$4E: Van.
  $9874,$32,$08 Room #N$4F: Crowd of zombies.
  $98A6,$10,$08 Unused.

b $98B6 Room Tile Offsets
@ $98B6 label=Table_RoomTileOffsets
D $98B6 The offset of each room tile from #R$9C3A. These are stored high byte
. first.
  $98B6,$02 #R#(#TILE((#PC-$98B6)/$02))(Tile
. #N((#PC-$98B6)/$02)): #N(#PEEK(#PC)*$100+#PEEK(#PC+$01),$04,$04).
L $98B6,$02,$E1

b $9A78 Room Tile Widths
@ $9A78 label=Table_RoomTileWidths
D $9A78 The width in bytes of each room tile.
  $9A78,$01 #R#(#TILE(#PC-$9A78))(Tile
. #N(#PC-$9A78)): #N(#PEEK(#PC)) byte#IF(#PEEK(#PC)>1)(s).
L $9A78,$01,$E1

b $9B59 Room Tile Heights
@ $9B59 label=Table_RoomTileHeights
D $9B59 The height in pixels of each room tile.
  $9B59,$01 #R#(#TILE(#PC-$9B59))(Tile
. #N(#PC-$9B59)): #N(#PEEK(#PC)) pixels.
L $9B59,$01,$E1

b $9C3A Graphics: Room Tiles
@ $9C3A label=Graphics_RoomTiles
D $9C3A The furniture, fittings and other pieces which are used to build the
. rooms. #R$DAC4 places them using #R$C274.
N $9C3A Tile #N$00.
  $9C3A,$37,$05 #UDGARRAY$05,$38,$04,$05($9C3A-$9C66-$01-$28){,,,$2C}(tile-00)
N $9C71 Tile #N$01.
  $9C71,$7E,$07 #UDGARRAY$07,$38,$04,$07($9C71-$9CE7-$01-$38){,,,$48}(tile-01)
N $9CEF Tile #N$02.
  $9CEF,$08,$02 #UDGARRAY$02,$38,$04,$02($9CEF-$9CF0-$01){,,,$10}(tile-02)
N $9CF7 Tile #N$03.
  $9CF7,$0C,$03 #UDGARRAY$03,$38,$04,$03($9CF7-$9CF9-$01){,,,$10}(tile-03)
N $9D03 Tile #N$04.
  $9D03,$14,$04 #UDGARRAY$04,$38,$04,$04($9D03-$9D06-$01){,,,$14}(tile-04)
N $9D17 Tile #N$05.
  $9D17,$48,$09 #UDGARRAY$09,$38,$04,$09($9D17-$9D1F-$01)(tile-05)
N $9D5F Tile #N$06.
  $9D5F,$0A,$01 #UDGARRAY$01,$38,$04,$01($9D5F-$9D67-$01-$08){,,,$28}(tile-06)
N $9D69 Tile #N$07.
  $9D69,$CD,$05 #UDGARRAY$05,$38,$04,$05($9D69-$9E35-$01-$28){,,,$A4}(tile-07)
N $9E36 Tile #N$08.
  $9E36,$1A,$02 #UDGARRAY$02,$38,$04,$02($9E36-$9E47-$01-$10){,,,$34}(tile-08)
N $9E50 Tile #N$09.
  $9E50,$14,$01 #UDGARRAY$01,$38,$04,$01($9E50-$9E60-$01-$08){,,,$50}(tile-09)
N $9E64 Tile #N$0A.
  $9E64,$07,$01 #UDGARRAY$01,$38,$04,$01($9E64){,,,$1C}(tile-0a)
N $9E6B Tile #N$0B.
  $9E6B,$18,$02 #UDGARRAY$02,$38,$04,$02($9E6B-$9E7C-$01-$10){,,,$30}(tile-0b)
N $9E83 Tile #N$0C.
  $9E83,$0A,$01 #UDGARRAY$01,$38,$04,$01($9E83-$9E8B-$01-$08){,,,$28}(tile-0c)
N $9E8D Tile #N$0D.
  $9E8D,$10,$01 #UDGARRAY$01,$38,$04,$01($9E8D-$9E95-$01-$08)(tile-0d)
N $9E9D Tile #N$0E.
  $9E9D,$1E,$02 #UDGARRAY$02,$38,$04,$02($9E9D-$9EAE-$01-$10){,,,$3C}(tile-0e)
N $9EBB Tile #N$0F.
  $9EBB,$07,$01 #UDGARRAY$01,$38,$04,$01($9EBB){,,,$1C}(tile-0f)
N $9EC2 Tile #N$10.
  $9EC2,$32,$02 #UDGARRAY$02,$38,$04,$02($9EC2-$9EF3-$01-$10){,,,$64}(tile-10)
N $9EF4 Tile #N$11.
  $9EF4,$26,$02 #UDGARRAY$02,$38,$04,$02($9EF4-$9F15-$01-$10){,,,$4C}(tile-11)
N $9F1A Tile #N$12.
  $9F1A,$64,$05 #UDGARRAY$05,$38,$04,$05($9F1A-$9F6E-$01-$28){,,,$50}(tile-12)
N $9F7E Tile #N$13.
  $9F7E,$12,$03 #UDGARRAY$03,$38,$04,$03($9F7E-$9F80-$01){,,,$18}(tile-13)
N $9F90 Tile #N$14.
  $9F90,$27,$03 #UDGARRAY$03,$38,$04,$03($9F90-$9FAA-$01-$18){,,,$34}(tile-14)
N $9FB7 Tile #N$15.
  $9FB7,$2A,$03 #UDGARRAY$03,$38,$04,$03($9FB7-$9FD1-$01-$18){,,,$38}(tile-15)
N $9FE1 Tile #N$16.
  $9FE1,$45,$03 #UDGARRAY$03,$38,$04,$03($9FE1-$A013-$01-$18){,,,$5C}(tile-16)
N $A026 Tile #N$17.
  $A026,$1E,$03 #UDGARRAY$03,$38,$04,$03($A026-$A040-$01-$18){,,,$28}(tile-17)
N $A044 Tile #N$18.
  $A044,$10,$01 #UDGARRAY$01,$38,$04,$01($A044-$A04C-$01-$08)(tile-18)
N $A054 Tile #N$19.
  $A054,$4E,$03 #UDGARRAY$03,$38,$04,$03($A054-$A09E-$01-$18){,,,$68}(tile-19)
N $A0A2 Tile #N$1A.
  $A0A2,$98,$04 #UDGARRAY$04,$38,$04,$04($A0A2-$A125-$01-$20){,,,$98}(tile-1a)
N $A13A Tile #N$1B.
  $A13A,$05,$01 #UDGARRAY$01,$38,$04,$01($A13A){,,,$14}(tile-1b)
N $A13F Tile #N$1C.
  $A13F,$84,$04 #UDGARRAY$04,$38,$04,$04($A13F-$A1C2-$01-$20){,,,$84}(tile-1c)
N $A1C3 Tile #N$1D.
  $A1C3,$18,$06 #UDGARRAY$06,$38,$04,$06($A1C3-$A1C8-$01){,,,$10}(tile-1d)
N $A1DB Tile #N$1E.
  $A1DB,$0E,$02 #UDGARRAY$02,$38,$04,$02($A1DB-$A1DC-$01){,,,$1C}(tile-1e)
N $A1E9 Tile #N$1F.
  $A1E9,$32,$05 #UDGARRAY$05,$38,$04,$05($A1E9-$A215-$01-$28){,,,$28}(tile-1f)
N $A21B Tile #N$20.
  $A21B,$0C,$01 #UDGARRAY$01,$38,$04,$01($A21B-$A223-$01-$08){,,,$30}(tile-20)
N $A227 Tile #N$21.
  $A227,$30,$02 #UDGARRAY$02,$38,$04,$02($A227-$A248-$01-$10)(tile-21)
N $A257 Tile #N$22.
  $A257,$6C,$04 #UDGARRAY$04,$38,$04,$04($A257-$A2BA-$01-$20){,,,$6C}(tile-22)
N $A2C3 Tile #N$23.
  $A2C3,$1A,$02 #UDGARRAY$02,$38,$04,$02($A2C3-$A2D4-$01-$10){,,,$34}(tile-23)
N $A2DD Tile #N$24.
  $A2DD,$24,$04 #UDGARRAY$04,$38,$04,$04($A2DD-$A300-$01-$20){,,,$24}(tile-24)
N $A301 Tile #N$25.
  $A301,$26,$02 #UDGARRAY$02,$38,$04,$02($A301-$A322-$01-$10){,,,$4C}(tile-25)
N $A327 Tile #N$26.
  $A327,$30,$02 #UDGARRAY$02,$38,$04,$02($A327-$A348-$01-$10)(tile-26)
N $A357 Tile #N$27.
  $A357,$14,$04 #UDGARRAY$04,$38,$04,$04($A357-$A35A-$01){,,,$14}(tile-27)
N $A36B Tile #N$28.
  $A36B,$1C,$02 #UDGARRAY$02,$38,$04,$02($A36B-$A37C-$01-$10){,,,$38}(tile-28)
N $A387 Tile #N$29.
  $A387,$75,$03 #UDGARRAY$03,$38,$04,$03($A387-$A3E9-$01-$18){,,,$9C}(tile-29)
N $A3FC Tile #N$2A.
  $A3FC,$4E,$03 #UDGARRAY$03,$38,$04,$03($A3FC-$A446-$01-$18){,,,$68}(tile-2a)
N $A44A Tile #N$2B.
  $A44A,$50,$04 #UDGARRAY$04,$38,$04,$04($A44A-$A48D-$01-$20){,,,$50}(tile-2b)
N $A49A Tile #N$2C.
  $A49A,$64,$04 #UDGARRAY$04,$38,$04,$04($A49A-$A4FD-$01-$20){,,,$64}(tile-2c)
N $A4FE Tile #N$2D.
  $A4FE,$12,$03 #UDGARRAY$03,$38,$04,$03($A4FE-$A500-$01){,,,$18}(tile-2d)
N $A510 Tile #N$2E.
  $A510,$48,$0C #UDGARRAY$0C,$38,$04,$0C($A510-$A51B-$01){,,,$18}(tile-2e)
N $A558 Tile #N$2F.
  $A558,$15,$03 #UDGARRAY$03,$38,$04,$03($A558-$A55A-$01){,,,$1C}(tile-2f)
N $A56D Tile #N$30.
  $A56D,$14,$02 #UDGARRAY$02,$38,$04,$02($A56D-$A57E-$01-$10){,,,$28}(tile-30)
N $A581 Tile #N$31.
  $A581,$14,$02 #UDGARRAY$02,$38,$04,$02($A581-$A592-$01-$10){,,,$28}(tile-31)
N $A595 Tile #N$32.
  $A595,$1B,$01 #UDGARRAY$01,$38,$04,$01($A595-$A5AD-$01-$08){,,,$6C}(tile-32)
N $A5B0 Tile #N$33.
  $A5B0,$21,$03 #UDGARRAY$03,$38,$04,$03($A5B0-$A5CA-$01-$18){,,,$2C}(tile-33)
N $A5D1 Tile #N$34.
  $A5D1,$28,$05 #UDGARRAY$05,$38,$04,$05($A5D1-$A5D5-$01)(tile-34)
N $A5F9 Tile #N$35.
  $A5F9,$19,$05 #UDGARRAY$05,$38,$04,$05($A5F9-$A5FD-$01){,,,$14}(tile-35)
N $A612 Tile #N$36.
  $A612,$0C,$01 #UDGARRAY$01,$38,$04,$01($A612-$A61A-$01-$08){,,,$30}(tile-36)
N $A61E Tile #N$37.
  $A61E,$0E,$02 #UDGARRAY$02,$38,$04,$02($A61E-$A61F-$01){,,,$1C}(tile-37)
N $A62C Tile #N$38.
  $A62C,$10,$02 #UDGARRAY$02,$38,$04,$02($A62C-$A62D-$01)(tile-38)
N $A63C Tile #N$39.
  $A63C,$50,$04 #UDGARRAY$04,$38,$04,$04($A63C-$A67F-$01-$20){,,,$50}(tile-39)
N $A68C Tile #N$3A.
  $A68C,$0C,$03 #UDGARRAY$03,$38,$04,$03($A68C-$A68E-$01){,,,$10}(tile-3a)
N $A698 Tile #N$3B.
  $A698,$BA,$06 #UDGARRAY$06,$38,$04,$06($A698-$A72D-$01-$30){,,,$7C}(tile-3b)
N $A752 Tile #N$3C.
  $A752,$30,$02 #UDGARRAY$02,$38,$04,$02($A752-$A773-$01-$10)(tile-3c)
N $A782 Tile #N$3D.
  $A782,$15,$03 #UDGARRAY$03,$38,$04,$03($A782-$A784-$01){,,,$1C}(tile-3d)
N $A797 Tile #N$3E.
  $A797,$34,$04 #UDGARRAY$04,$38,$04,$04($A797-$A7BA-$01-$20){,,,$34}(tile-3e)
N $A7CB Tile #N$3F.
  $A7CB,$22,$02 #UDGARRAY$02,$38,$04,$02($A7CB-$A7EC-$01-$10){,,,$44}(tile-3f)
N $A7ED Tile #N$40.
  $A7ED,$38,$08 #UDGARRAY$08,$38,$04,$08($A7ED-$A7F4-$01){,,,$1C}(tile-40)
N $A825 Tile #N$41.
  $A825,$12,$02 #UDGARRAY$02,$38,$04,$02($A825-$A836-$01-$10){,,,$24}(tile-41)
N $A837 Tile #N$42.
  $A837,$14,$02 #UDGARRAY$02,$38,$04,$02($A837-$A848-$01-$10){,,,$28}(tile-42)
N $A84B Tile #N$43.
  $A84B,$0D,$01 #UDGARRAY$01,$38,$04,$01($A84B-$A853-$01-$08){,,,$34}(tile-43)
N $A858 Tile #N$44.
  $A858,$0F,$03 #UDGARRAY$03,$38,$04,$03($A858-$A85A-$01){,,,$14}(tile-44)
N $A867 Tile #N$45.
  $A867,$37,$05 #UDGARRAY$05,$38,$04,$05($A867-$A893-$01-$28){,,,$2C}(tile-45)
N $A89E Tile #N$46.
  $A89E,$34,$04 #UDGARRAY$04,$38,$04,$04($A89E-$A8C1-$01-$20){,,,$34}(tile-46)
N $A8D2 Tile #N$47.
  $A8D2,$1E,$05 #UDGARRAY$05,$38,$04,$05($A8D2-$A8D6-$01){,,,$18}(tile-47)
N $A8F0 Tile #N$48.
  $A8F0,$54,$06 #UDGARRAY$06,$38,$04,$06($A8F0-$A925-$01-$30){,,,$38}(tile-48)
N $A944 Tile #N$49.
  $A944,$3C,$05 #UDGARRAY$05,$38,$04,$05($A944-$A970-$01-$28){,,,$30}(tile-49)
N $A980 Tile #N$4A.
  $A980,$0F,$03 #UDGARRAY$03,$38,$04,$03($A980-$A982-$01){,,,$14}(tile-4a)
N $A98F Tile #N$4B.
  $A98F,$45,$03 #UDGARRAY$03,$38,$04,$03($A98F-$A9C1-$01-$18){,,,$5C}(tile-4b)
N $A9D4 Tile #N$4C.
  $A9D4,$0E,$02 #UDGARRAY$02,$38,$04,$02($A9D4-$A9D5-$01){,,,$1C}(tile-4c)
N $A9E2 Tile #N$4D.
  $A9E2,$14,$02 #UDGARRAY$02,$38,$04,$02($A9E2-$A9F3-$01-$10){,,,$28}(tile-4d)
N $A9F6 Tile #N$4E.
  $A9F6,$14,$02 #UDGARRAY$02,$38,$04,$02($A9F6-$AA07-$01-$10){,,,$28}(tile-4e)
N $AA0A Tile #N$4F.
  $AA0A,$18,$03 #UDGARRAY$03,$38,$04,$03($AA0A-$AA0C-$01)(tile-4f)
N $AA22 Tile #N$50.
  $AA22,$10,$02 #UDGARRAY$02,$38,$04,$02($AA22-$AA23-$01)(tile-50)
N $AA32 Tile #N$51.
  $AA32,$1E,$03 #UDGARRAY$03,$38,$04,$03($AA32-$AA4C-$01-$18){,,,$28}(tile-51)
N $AA50 Tile #N$52.
  $AA50,$16,$01 #UDGARRAY$01,$38,$04,$01($AA50-$AA60-$01-$08){,,,$58}(tile-52)
N $AA66 Tile #N$53.
  $AA66,$1E,$03 #UDGARRAY$03,$38,$04,$03($AA66-$AA80-$01-$18){,,,$28}(tile-53)
N $AA84 Tile #N$54.
  $AA84,$18,$02 #UDGARRAY$02,$38,$04,$02($AA84-$AA95-$01-$10){,,,$30}(tile-54)
N $AA9C Tile #N$55.
  $AA9C,$06,$01 #UDGARRAY$01,$38,$04,$01($AA9C){,,,$18}(tile-55)
N $AAA2 Tile #N$56.
  $AAA2,$32,$01 #UDGARRAY$01,$38,$04,$01($AAA2-$AAD2-$01-$08){,,,$C8}(tile-56)
N $AAD4 Tile #N$57.
  $AAD4,$14,$02 #UDGARRAY$02,$38,$04,$02($AAD4-$AAE5-$01-$10){,,,$28}(tile-57)
N $AAE8 Tile #N$58.
  $AAE8,$08,$01 #UDGARRAY$01,$38,$04,$01($AAE8)(tile-58)
N $AAF0 Tile #N$59.
  $AAF0,$18,$02 #UDGARRAY$02,$38,$04,$02($AAF0-$AB01-$01-$10){,,,$30}(tile-59)
N $AB08 Tile #N$5A.
  $AB08,$18,$03 #UDGARRAY$03,$38,$04,$03($AB08-$AB0A-$01)(tile-5a)
N $AB20 Tile #N$5B.
  $AB20,$12,$02 #UDGARRAY$02,$38,$04,$02($AB20-$AB31-$01-$10){,,,$24}(tile-5b)
N $AB32 Tile #N$5C.
  $AB32,$18,$04 #UDGARRAY$04,$38,$04,$04($AB32-$AB35-$01){,,,$18}(tile-5c)
N $AB4A Tile #N$5D.
  $AB4A,$28,$01 #UDGARRAY$01,$38,$04,$01($AB4A-$AB6A-$01-$08)(tile-5d)
N $AB72 Tile #N$5E.
  $AB72,$10,$02 #UDGARRAY$02,$38,$04,$02($AB72-$AB73-$01)(tile-5e)
N $AB82 Tile #N$5F.
  $AB82,$3F,$07 #UDGARRAY$07,$38,$04,$07($AB82-$ABC0-$01-$38){,,,$24}(tile-5f)
N $ABC1 Tile #N$60.
  $ABC1,$15,$03 #UDGARRAY$03,$38,$04,$03($ABC1-$ABC3-$01){,,,$1C}(tile-60)
N $ABD6 Tile #N$61.
  $ABD6,$04,$01 #UDGARRAY$01,$38,$04,$01($ABD6){,,,$10}(tile-61)
N $ABDA Tile #N$62.
  $ABDA,$0C,$03 #UDGARRAY$03,$38,$04,$03($ABDA-$ABDC-$01){,,,$10}(tile-62)
N $ABE6 Tile #N$63.
  $ABE6,$08,$02 #UDGARRAY$02,$38,$04,$02($ABE6-$ABE7-$01){,,,$10}(tile-63)
N $ABEE Tile #N$64.
  $ABEE,$44,$02 #UDGARRAY$02,$38,$04,$02($ABEE-$AC2F-$01-$10){,,,$88}(tile-64)
N $AC32 Tile #N$65.
  $AC32,$30,$03 #UDGARRAY$03,$38,$04,$03($AC32-$AC4C-$01-$18)(tile-65)
N $AC62 Tile #N$66.
  $AC62,$0E,$02 #UDGARRAY$02,$38,$04,$02($AC62-$AC63-$01){,,,$1C}(tile-66)
N $AC70 Tile #N$67.
  $AC70,$20,$02 #UDGARRAY$02,$38,$04,$02($AC70-$AC81-$01-$10)(tile-67)
N $AC90 Tile #N$68.
  $AC90,$1A,$02 #UDGARRAY$02,$38,$04,$02($AC90-$ACA1-$01-$10){,,,$34}(tile-68)
N $ACAA Tile #N$69.
  $ACAA,$32,$05 #UDGARRAY$05,$38,$04,$05($ACAA-$ACD6-$01-$28){,,,$28}(tile-69)
N $ACDC Tile #N$6A.
  $ACDC,$1C,$04 #UDGARRAY$04,$38,$04,$04($ACDC-$ACDF-$01){,,,$1C}(tile-6a)
N $ACF8 Tile #N$6B.
  $ACF8,$12,$02 #UDGARRAY$02,$38,$04,$02($ACF8-$AD09-$01-$10){,,,$24}(tile-6b)
N $AD0A Tile #N$6C.
  $AD0A,$18,$03 #UDGARRAY$03,$38,$04,$03($AD0A-$AD0C-$01)(tile-6c)
N $AD22 Tile #N$6D.
  $AD22,$18,$04 #UDGARRAY$04,$38,$04,$04($AD22-$AD25-$01){,,,$18}(tile-6d)
N $AD3A Tile #N$6E.
  $AD3A,$18,$03 #UDGARRAY$03,$38,$04,$03($AD3A-$AD3C-$01)(tile-6e)
N $AD52 Tile #N$6F.
  $AD52,$18,$03 #UDGARRAY$03,$38,$04,$03($AD52-$AD54-$01)(tile-6f)
N $AD6A Tile #N$70.
  $AD6A,$1E,$01 #UDGARRAY$01,$38,$04,$01($AD6A-$AD82-$01-$08){,,,$78}(tile-70)
N $AD88 Tile #N$71.
  $AD88,$74,$04 #UDGARRAY$04,$38,$04,$04($AD88-$ADEB-$01-$20){,,,$74}(tile-71)
N $ADFC Tile #N$72.
  $ADFC,$07,$01 #UDGARRAY$01,$38,$04,$01($ADFC){,,,$1C}(tile-72)
N $AE03 Tile #N$73.
  $AE03,$22,$02 #UDGARRAY$02,$38,$04,$02($AE03-$AE24-$01-$10){,,,$44}(tile-73)
N $AE25 Tile #N$74.
  $AE25,$8C,$0A #UDGARRAY$0A,$38,$04,$0A($AE25-$AE7E-$01-$50){,,,$38}(tile-74)
N $AEB1 Tile #N$75.
  $AEB1,$21,$03 #UDGARRAY$03,$38,$04,$03($AEB1-$AECB-$01-$18){,,,$2C}(tile-75)
N $AED2 Tile #N$76.
  $AED2,$28,$02 #UDGARRAY$02,$38,$04,$02($AED2-$AEF3-$01-$10){,,,$50}(tile-76)
N $AEFA Tile #N$77.
  $AEFA,$04,$01 #UDGARRAY$01,$38,$04,$01($AEFA){,,,$10}(tile-77)
N $AEFE Tile #N$78.
  $AEFE,$1A,$02 #UDGARRAY$02,$38,$04,$02($AEFE-$AF0F-$01-$10){,,,$34}(tile-78)
N $AF18 Tile #N$79.
  $AF18,$12,$03 #UDGARRAY$03,$38,$04,$03($AF18-$AF1A-$01){,,,$18}(tile-79)
N $AF2A Tile #N$7A.
  $AF2A,$1B,$03 #UDGARRAY$03,$38,$04,$03($AF2A-$AF44-$01-$18){,,,$24}(tile-7a)
N $AF45 Tile #N$7B.
  $AF45,$18,$03 #UDGARRAY$03,$38,$04,$03($AF45-$AF47-$01)(tile-7b)
N $AF5D Tile #N$7C.
  $AF5D,$12,$03 #UDGARRAY$03,$38,$04,$03($AF5D-$AF5F-$01){,,,$18}(tile-7c)
N $AF6F Tile #N$7D.
  $AF6F,$14,$05 #UDGARRAY$05,$38,$04,$05($AF6F-$AF73-$01){,,,$10}(tile-7d)
N $AF83 Tile #N$7E.
  $AF83,$14,$04 #UDGARRAY$04,$38,$04,$04($AF83-$AF86-$01){,,,$14}(tile-7e)
N $AF97 Tile #N$7F.
  $AF97,$14,$04 #UDGARRAY$04,$38,$04,$04($AF97-$AF9A-$01){,,,$14}(tile-7f)
N $AFAB Tile #N$80.
  $AFAB,$34,$02 #UDGARRAY$02,$38,$04,$02($AFAB-$AFDC-$01-$10){,,,$68}(tile-80)
N $AFDF Tile #N$81.
  $AFDF,$27,$03 #UDGARRAY$03,$38,$04,$03($AFDF-$AFF9-$01-$18){,,,$34}(tile-81)
N $B006 Tile #N$82.
  $B006,$1A,$02 #UDGARRAY$02,$38,$04,$02($B006-$B017-$01-$10){,,,$34}(tile-82)
N $B020 Tile #N$83.
  $B020,$2D,$05 #UDGARRAY$05,$38,$04,$05($B020-$B04C-$01-$28){,,,$24}(tile-83)
N $B04D Tile #N$84.
  $B04D,$32,$05 #UDGARRAY$05,$38,$04,$05($B04D-$B079-$01-$28){,,,$28}(tile-84)
N $B07F Tile #N$85.
  $B07F,$2C,$02 #UDGARRAY$02,$38,$04,$02($B07F-$B0A0-$01-$10){,,,$58}(tile-85)
N $B0AB Tile #N$86.
  $B0AB,$07,$01 #UDGARRAY$01,$38,$04,$01($B0AB){,,,$1C}(tile-86)
N $B0B2 Tile #N$87.
  $B0B2,$18,$03 #UDGARRAY$03,$38,$04,$03($B0B2-$B0B4-$01)(tile-87)
N $B0CA Tile #N$88.
  $B0CA,$30,$03 #UDGARRAY$03,$38,$04,$03($B0CA-$B0E4-$01-$18)(tile-88)
N $B0FA Tile #N$89.
  $B0FA,$2A,$03 #UDGARRAY$03,$38,$04,$03($B0FA-$B114-$01-$18){,,,$38}(tile-89)
N $B124 Tile #N$8A.
  $B124,$36,$02 #UDGARRAY$02,$38,$04,$02($B124-$B155-$01-$10){,,,$6C}(tile-8a)
N $B15A Tile #N$8B.
  $B15A,$2E,$02 #UDGARRAY$02,$38,$04,$02($B15A-$B17B-$01-$10){,,,$5C}(tile-8b)
N $B188 Tile #N$8C.
  $B188,$48,$04 #UDGARRAY$04,$38,$04,$04($B188-$B1CB-$01-$20){,,,$48}(tile-8c)
N $B1D0 Tile #N$8D.
  $B1D0,$0E,$02 #UDGARRAY$02,$38,$04,$02($B1D0-$B1D1-$01){,,,$1C}(tile-8d)
N $B1DE Tile #N$8E.
  $B1DE,$42,$06 #UDGARRAY$06,$38,$04,$06($B1DE-$B213-$01-$30){,,,$2C}(tile-8e)
N $B220 Tile #N$8F.
  $B220,$18,$04 #UDGARRAY$04,$38,$04,$04($B220-$B223-$01){,,,$18}(tile-8f)
N $B238 Tile #N$90.
  $B238,$2D,$03 #UDGARRAY$03,$38,$04,$03($B238-$B252-$01-$18){,,,$3C}(tile-90)
N $B265 Tile #N$91.
  $B265,$1E,$03 #UDGARRAY$03,$38,$04,$03($B265-$B27F-$01-$18){,,,$28}(tile-91)
N $B283 Tile #N$92.
  $B283,$14,$02 #UDGARRAY$02,$38,$04,$02($B283-$B294-$01-$10){,,,$28}(tile-92)
N $B297 Tile #N$93.
  $B297,$18,$03 #UDGARRAY$03,$38,$04,$03($B297-$B299-$01)(tile-93)
N $B2AF Tile #N$94.
  $B2AF,$60,$04 #UDGARRAY$04,$38,$04,$04($B2AF-$B2F2-$01-$20)(tile-94)
N $B30F Tile #N$95.
  $B30F,$34,$04 #UDGARRAY$04,$38,$04,$04($B30F-$B332-$01-$20){,,,$34}(tile-95)
N $B343 Tile #N$96.
  $B343,$32,$02 #UDGARRAY$02,$38,$04,$02($B343-$B374-$01-$10){,,,$64}(tile-96)
N $B375 Tile #N$97.
  $B375,$10,$02 #UDGARRAY$02,$38,$04,$02($B375-$B376-$01)(tile-97)
N $B385 Tile #N$98.
  $B385,$28,$04 #UDGARRAY$04,$38,$04,$04($B385-$B3A8-$01-$20){,,,$28}(tile-98)
N $B3AD Tile #N$99.
  $B3AD,$1E,$03 #UDGARRAY$03,$38,$04,$03($B3AD-$B3C7-$01-$18){,,,$28}(tile-99)
N $B3CB Tile #N$9A.
  $B3CB,$2A,$01 #UDGARRAY$01,$38,$04,$01($B3CB-$B3F3-$01-$08){,,,$A8}(tile-9a)
N $B3F5 Tile #N$9B.
  $B3F5,$10,$02 #UDGARRAY$02,$38,$04,$02($B3F5-$B3F6-$01)(tile-9b)
N $B405 Tile #N$9C.
  $B405,$24,$02 #UDGARRAY$02,$38,$04,$02($B405-$B426-$01-$10){,,,$48}(tile-9c)
N $B429 Tile #N$9D.
  $B429,$32,$02 #UDGARRAY$02,$38,$04,$02($B429-$B45A-$01-$10){,,,$64}(tile-9d)
N $B45B Tile #N$9E.
  $B45B,$24,$03 #UDGARRAY$03,$38,$04,$03($B45B-$B475-$01-$18){,,,$30}(tile-9e)
N $B47F Tile #N$9F.
  $B47F,$54,$03 #UDGARRAY$03,$38,$04,$03($B47F-$B4C9-$01-$18){,,,$70}(tile-9f)
N $B4D3 Tile #N$A0.
  $B4D3,$14,$02 #UDGARRAY$02,$38,$04,$02($B4D3-$B4E4-$01-$10){,,,$28}(tile-a0)
N $B4E7 Tile #N$A1.
  $B4E7,$40,$04 #UDGARRAY$04,$38,$04,$04($B4E7-$B50A-$01-$20)(tile-a1)
N $B527 Tile #N$A2.
  $B527,$24,$03 #UDGARRAY$03,$38,$04,$03($B527-$B541-$01-$18){,,,$30}(tile-a2)
N $B54B Tile #N$A3.
  $B54B,$39,$03 #UDGARRAY$03,$38,$04,$03($B54B-$B57D-$01-$18){,,,$4C}(tile-a3)
N $B584 Tile #N$A4.
  $B584,$10,$02 #UDGARRAY$02,$38,$04,$02($B584-$B585-$01)(tile-a4)
N $B594 Tile #N$A5.
  $B594,$36,$06 #UDGARRAY$06,$38,$04,$06($B594-$B5C9-$01-$30){,,,$24}(tile-a5)
N $B5CA Tile #N$A6.
  $B5CA,$1E,$03 #UDGARRAY$03,$38,$04,$03($B5CA-$B5E4-$01-$18){,,,$28}(tile-a6)
N $B5E8 Tile #N$A7.
  $B5E8,$16,$02 #UDGARRAY$02,$38,$04,$02($B5E8-$B5F9-$01-$10){,,,$2C}(tile-a7)
N $B5FE Tile #N$A8.
  $B5FE,$26,$02 #UDGARRAY$02,$38,$04,$02($B5FE-$B61F-$01-$10){,,,$4C}(tile-a8)
N $B624 Tile #N$A9.
  $B624,$0E,$02 #UDGARRAY$02,$38,$04,$02($B624-$B625-$01){,,,$1C}(tile-a9)
N $B632 Tile #N$AA.
  $B632,$14,$04 #UDGARRAY$04,$38,$04,$04($B632-$B635-$01){,,,$14}(tile-aa)
N $B646 Tile #N$AB.
  $B646,$1E,$05 #UDGARRAY$05,$38,$04,$05($B646-$B64A-$01){,,,$18}(tile-ab)
N $B664 Tile #N$AC.
  $B664,$14,$04 #UDGARRAY$04,$38,$04,$04($B664-$B667-$01){,,,$14}(tile-ac)
N $B678 Tile #N$AD.
  $B678,$1E,$05 #UDGARRAY$05,$38,$04,$05($B678-$B67C-$01){,,,$18}(tile-ad)
N $B696 Tile #N$AE.
  $B696,$40,$08 #UDGARRAY$08,$38,$04,$08($B696-$B69D-$01)(tile-ae)
N $B6D6 Tile #N$AF.
  $B6D6,$32,$05 #UDGARRAY$05,$38,$04,$05($B6D6-$B702-$01-$28){,,,$28}(tile-af)
N $B708 Tile #N$B0.
  $B708,$38,$07 #UDGARRAY$07,$38,$04,$07($B708-$B70E-$01)(tile-b0)
N $B740 Tile #N$B1.
  $B740,$4D,$07 #UDGARRAY$07,$38,$04,$07($B740-$B77E-$01-$38){,,,$2C}(tile-b1)
N $B78D Tile #N$B2.
  $B78D,$07,$07 #UDGARRAY$07,$38,$04,$07($B78D-$B793-$01){,,,$04}(tile-b2)
N $B794 Tile #N$B3.
  $B794,$1C,$04 #UDGARRAY$04,$38,$04,$04($B794-$B797-$01){,,,$1C}(tile-b3)
N $B7B0 Tile #N$B4.
  $B7B0,$27,$03 #UDGARRAY$03,$38,$04,$03($B7B0-$B7CA-$01-$18){,,,$34}(tile-b4)
N $B7D7 Tile #N$B5.
  $B7D7,$1B,$03 #UDGARRAY$03,$38,$04,$03($B7D7-$B7F1-$01-$18){,,,$24}(tile-b5)
N $B7F2 Tile #N$B6.
  $B7F2,$14,$02 #UDGARRAY$02,$38,$04,$02($B7F2-$B803-$01-$10){,,,$28}(tile-b6)
N $B806 Tile #N$B7.
  $B806,$14,$02 #UDGARRAY$02,$38,$04,$02($B806-$B817-$01-$10){,,,$28}(tile-b7)
N $B81A Tile #N$B8.
  $B81A,$42,$03 #UDGARRAY$03,$38,$04,$03($B81A-$B84C-$01-$18){,,,$58}(tile-b8)
N $B85C Tile #N$B9.
  $B85C,$01,$01 #UDGARRAY$01,$38,$04,$01($B85C){,,,$04}(tile-b9)
N $B85D Tile #N$BA.
  $B85D,$01,$01 #UDGARRAY$01,$38,$04,$01($B85D){,,,$04}(tile-ba)
N $B85E Tile #N$BB.
  $B85E,$14,$05 #UDGARRAY$05,$38,$04,$05($B85E-$B862-$01){,,,$10}(tile-bb)
N $B872 Tile #N$BC.
  $B872,$1C,$04 #UDGARRAY$04,$38,$04,$04($B872-$B875-$01){,,,$1C}(tile-bc)
N $B88E Tile #N$BD.
  $B88E,$20,$02 #UDGARRAY$02,$38,$04,$02($B88E-$B89F-$01-$10)(tile-bd)
N $B8AE Tile #N$BE.
  $B8AE,$14,$04 #UDGARRAY$04,$38,$04,$04($B8AE-$B8B1-$01){,,,$14}(tile-be)
N $B8C2 Tile #N$BF.
  $B8C2,$0150,$08 #UDGARRAY$08,$38,$04,$08($B8C2-$BA09-$01-$40){,,,$A8}(tile-bf)
N $BA12 Tile #N$C0.
  $BA12,$3C,$02 #UDGARRAY$02,$38,$04,$02($BA12-$BA43-$01-$10){,,,$78}(tile-c0)
N $BA4E Tile #N$C1.
  $BA4E,$09,$01 #UDGARRAY$01,$38,$04,$01($BA4E-$BA56-$01-$08){,,,$24}(tile-c1)
N $BA57 Tile #N$C2.
  $BA57,$13,$01 #UDGARRAY$01,$38,$04,$01($BA57-$BA67-$01-$08){,,,$4C}(tile-c2)
N $BA6A Tile #N$C3.
  $BA6A,$12,$02 #UDGARRAY$02,$38,$04,$02($BA6A-$BA7B-$01-$10){,,,$24}(tile-c3)
N $BA7C Tile #N$C4.
  $BA7C,$1C,$04 #UDGARRAY$04,$38,$04,$04($BA7C-$BA7F-$01){,,,$1C}(tile-c4)
N $BA98 Tile #N$C5.
  $BA98,$21,$03 #UDGARRAY$03,$38,$04,$03($BA98-$BAB2-$01-$18){,,,$2C}(tile-c5)
N $BAB9 Tile #N$C6.
  $BAB9,$10,$04 #UDGARRAY$04,$38,$04,$04($BAB9-$BABC-$01){,,,$10}(tile-c6)
N $BAC9 Tile #N$C7.
  $BAC9,$12,$02 #UDGARRAY$02,$38,$04,$02($BAC9-$BADA-$01-$10){,,,$24}(tile-c7)
N $BADB Tile #N$C8.
  $BADB,$12,$02 #UDGARRAY$02,$38,$04,$02($BADB-$BAEC-$01-$10){,,,$24}(tile-c8)
N $BAED Tile #N$C9.
  $BAED,$08,$02 #UDGARRAY$02,$38,$04,$02($BAED-$BAEE-$01){,,,$10}(tile-c9)
N $BAF5 Tile #N$CA.
  $BAF5,$0A,$02 #UDGARRAY$02,$38,$04,$02($BAF5-$BAF6-$01){,,,$14}(tile-ca)
N $BAFF Tile #N$CB.
  $BAFF,$A0,$05 #UDGARRAY$05,$38,$04,$05($BAFF-$BB7B-$01-$28)(tile-cb)
N $BB9F Tile #N$CC.
  $BB9F,$26,$02 #UDGARRAY$02,$38,$04,$02($BB9F-$BBC0-$01-$10){,,,$4C}(tile-cc)
N $BBC5 Tile #N$CD.
  $BBC5,$15,$03 #UDGARRAY$03,$38,$04,$03($BBC5-$BBC7-$01){,,,$1C}(tile-cd)
N $BBDA Tile #N$CE.
  $BBDA,$16,$02 #UDGARRAY$02,$38,$04,$02($BBDA-$BBEB-$01-$10){,,,$2C}(tile-ce)
N $BBF0 Tile #N$CF.
  $BBF0,$05,$01 #UDGARRAY$01,$38,$04,$01($BBF0){,,,$14}(tile-cf)
N $BBF5 Tile #N$D0.
  $BBF5,$10,$01 #UDGARRAY$01,$38,$04,$01($BBF5-$BBFD-$01-$08)(tile-d0)
N $BC05 Tile #N$D1.
  $BC05,$30,$08 #UDGARRAY$08,$38,$04,$08($BC05-$BC0C-$01){,,,$18}(tile-d1)
N $BC35 Tile #N$D2.
  $BC35,$24,$06 #UDGARRAY$06,$38,$04,$06($BC35-$BC3A-$01){,,,$18}(tile-d2)
N $BC59 Tile #N$D3.
  $BC59,$1E,$06 #UDGARRAY$06,$38,$04,$06($BC59-$BC5E-$01){,,,$14}(tile-d3)
N $BC77 Tile #N$D4.
  $BC77,$28,$05 #UDGARRAY$05,$38,$04,$05($BC77-$BC7B-$01)(tile-d4)
N $BC9F Tile #N$D5.
  $BC9F,$19,$05 #UDGARRAY$05,$38,$04,$05($BC9F-$BCA3-$01){,,,$14}(tile-d5)
N $BCB8 Tile #N$D6.
  $BCB8,$D2,$05 #UDGARRAY$05,$38,$04,$05($BCB8-$BD84-$01-$28){,,,$A8}(tile-d6)
N $BD8A Tile #N$D7.
  $BD8A,$D4,$04 #UDGARRAY$04,$38,$04,$04($BD8A-$BE4D-$01-$20){,,,$D4}(tile-d7)
N $BE5E Tile #N$D8.
  $BE5E,$93,$03 #UDGARRAY$03,$38,$04,$03($BE5E-$BEF0-$01-$18){,,,$C4}(tile-d8)
N $BEF1 Tile #N$D9.
  $BEF1,$46,$02 #UDGARRAY$02,$38,$04,$02($BEF1-$BF32-$01-$10){,,,$8C}(tile-d9)
N $BF37 Tile #N$DA.
  $BF37,$A8,$04 #UDGARRAY$04,$38,$04,$04($BF37-$BFDA-$01-$20){,,,$A8}(tile-da)
N $BFDF Tile #N$DB.
  $BFDF,$2A,$02 #UDGARRAY$02,$38,$04,$02($BFDF-$C000-$01-$10){,,,$54}(tile-db)
N $C009 Tile #N$DC.
  $C009,$4B,$03 #UDGARRAY$03,$38,$04,$03($C009-$C053-$01-$18){,,,$64}(tile-dc)
N $C054 Tile #N$DD.
  $C054,$C6,$06 #UDGARRAY$06,$38,$04,$06($C054-$C119-$01-$30){,,,$84}(tile-dd)
N $C11A Tile #N$DE.
  $C11A,$6F,$03 #UDGARRAY$03,$38,$04,$03($C11A-$C17C-$01-$18){,,,$94}(tile-de)
N $C189 Tile #N$DF.
  $C189,$46,$05 #UDGARRAY$05,$38,$04,$05($C189-$C1B5-$01-$28){,,,$38}(tile-df)
N $C1CF Tile #N$E0.
  $C1CF,$A4,$04 #UDGARRAY$04,$38,$04,$04($C1CF-$C272-$01-$20){,,,$A4}(tile-e0)

u $C273
  $C273,$01

b $C274 Room Layouts
@ $C274 label=RoomLayouts
D $C274 The tiles in each room. Each entry is the tile number, followed by the
. horizontal and vertical position to draw it at.
N $C274 Room #N$01: Basement stairs.
  $C274,$03 Tile #N$00 at #N($08),#N$3C.
. #UDGARRAY$05,$38,$04,$05($9C3A-$9C66-$01-$28){,,,$2C}(tile-00)
  $C277,$01 Terminator.
N $C278 Room #N$02: Basement corridor.
  $C278,$03 Tile #N$01 at #N($50),#N$3C.
. #UDGARRAY$07,$38,$04,$07($9C71-$9CE7-$01-$38){,,,$48}(tile-01)
  $C27B,$01 Terminator.
N $C27C Room #N$03: Basement corridor.
  $C27C,$01 Terminator.
N $C27D Room #N$04: Basement corridor.
  $C27D,$03 Tile #N$02 at #N($60),#N$2F.
. #UDGARRAY$02,$38,$04,$02($9CEF-$9CF0-$01){,,,$10}(tile-02)
  $C280,$01 Terminator.
N $C281 Room #N$05: Basement corridor.
  $C281,$03 Tile #N$03 at #N($60),#N$34.
. #UDGARRAY$03,$38,$04,$03($9CF7-$9CF9-$01){,,,$10}(tile-03)
  $C284,$01 Terminator.
N $C285 Room #N$06: Basement corridor.
  $C285,$03 Tile #N$04 at #N($68),#N$38.
. #UDGARRAY$04,$38,$04,$04($9D03-$9D06-$01){,,,$14}(tile-04)
  $C288,$01 Terminator.
N $C289 Room #N$07: Basement corridor.
  $C289,$03 Tile #N$05 at #N($38),#N$35.
. #UDGARRAY$09,$38,$04,$09($9D17-$9D1F-$01)(tile-05)
  $C28C,$01 Terminator.
N $C28D Room #N$08: Basement lift.
  $C28D,$03 Tile #N$06 at #N($28),#N$16.
. #UDGARRAY$01,$38,$04,$01($9D5F-$9D67-$01-$08){,,,$28}(tile-06)
  $C290,$03 Tile #N$07 at #N($38),#N$09.
. #UDGARRAY$05,$38,$04,$05($9D69-$9E35-$01-$28){,,,$A4}(tile-07)
  $C293,$03 Tile #N$08 at #N($68),#N$13.
. #UDGARRAY$02,$38,$04,$02($9E36-$9E47-$01-$10){,,,$34}(tile-08)
  $C296,$01 Terminator.
N $C297 Room #N$09: Basement corridor.
  $C297,$01 Terminator.
N $C298 Room #N$0A: Basement corridor.
  $C298,$03 Tile #N$09 at #N($88),#N$21.
. #UDGARRAY$01,$38,$04,$01($9E50-$9E60-$01-$08){,,,$50}(tile-09)
  $C29B,$01 Terminator.
N $C29C Room #N$0B: Cold store.
  $C29C,$03 Tile #N$0A at #N($30),#N$09.
. #UDGARRAY$01,$38,$04,$01($9E64){,,,$1C}(tile-0a)
  $C29F,$03 Tile #N$0A at #N($40),#N$09.
. #UDGARRAY$01,$38,$04,$01($9E64){,,,$1C}(tile-0a)
  $C2A2,$03 Tile #N$0A at #N($58),#N$09.
. #UDGARRAY$01,$38,$04,$01($9E64){,,,$1C}(tile-0a)
  $C2A5,$03 Tile #N$0A at #N($68),#N$09.
. #UDGARRAY$01,$38,$04,$01($9E64){,,,$1C}(tile-0a)
  $C2A8,$03 Tile #N$0B at #N($80),#N$26.
. #UDGARRAY$02,$38,$04,$02($9E6B-$9E7C-$01-$10){,,,$30}(tile-0b)
  $C2AB,$03 Tile #N$0C at #N($78),#N$21.
. #UDGARRAY$01,$38,$04,$01($9E83-$9E8B-$01-$08){,,,$28}(tile-0c)
  $C2AE,$03 Tile #N$0D at #N($10),#N$23.
. #UDGARRAY$01,$38,$04,$01($9E8D-$9E95-$01-$08)(tile-0d)
  $C2B1,$01 Terminator.
N $C2B2 Room #N$0C: Basement corridor.
  $C2B2,$03 Tile #N$0E at #N($78),#N$21.
. #UDGARRAY$02,$38,$04,$02($9E9D-$9EAE-$01-$10){,,,$3C}(tile-0e)
  $C2B5,$01 Terminator.
N $C2B6 Room #N$0D: Basement corridor.
  $C2B6,$03 Tile #N$0F at #N($68),#N$1E.
. #UDGARRAY$01,$38,$04,$01($9EBB){,,,$1C}(tile-0f)
  $C2B9,$01 Terminator.
N $C2BA Room #N$0E: Basement corridor.
  $C2BA,$03 Tile #N$10 at #N($60),#N$14.
. #UDGARRAY$02,$38,$04,$02($9EC2-$9EF3-$01-$10){,,,$64}(tile-10)
  $C2BD,$01 Terminator.
N $C2BE Room #N$0F: Basement corridor.
  $C2BE,$01 Terminator.
N $C2BF Room #N$10: Basement corridor.
  $C2BF,$01 Terminator.
N $C2C0 Room #N$11: Fuse box.
  $C2C0,$03 Tile #N$11 at #N($70),#N$10.
. #UDGARRAY$02,$38,$04,$02($9EF4-$9F15-$01-$10){,,,$4C}(tile-11)
  $C2C3,$01 Terminator.
N $C2C4 Room #N$12: Stairs to the basement.
  $C2C4,$03 Tile #N$12 at #N($28),#N$31.
. #UDGARRAY$05,$38,$04,$05($9F1A-$9F6E-$01-$28){,,,$50}(tile-12)
  $C2C7,$03 Tile #N$13 at #N($40),#N$00.
. #UDGARRAY$03,$38,$04,$03($9F7E-$9F80-$01){,,,$18}(tile-13)
  $C2CA,$01 Terminator.
N $C2CB Room #N$13: First level corridor.
  $C2CB,$03 Tile #N$14 at #N($40),#N$16.
. #UDGARRAY$03,$38,$04,$03($9F90-$9FAA-$01-$18){,,,$34}(tile-14)
  $C2CE,$01 Terminator.
N $C2CF Room #N$14: Food shop.
  $C2CF,$03 Tile #N$15 at #N($00),#N$13.
. #UDGARRAY$03,$38,$04,$03($9FB7-$9FD1-$01-$18){,,,$38}(tile-15)
  $C2D2,$03 Tile #N$16 at #N($88),#N$00.
. #UDGARRAY$03,$38,$04,$03($9FE1-$A013-$01-$18){,,,$5C}(tile-16)
  $C2D5,$01 Terminator.
N $C2D6 Room #N$15: Bookshop.
  $C2D6,$03 Tile #N$17 at #N($28),#N$19.
. #UDGARRAY$03,$38,$04,$03($A026-$A040-$01-$18){,,,$28}(tile-17)
  $C2D9,$03 Tile #N$17 at #N($40),#N$19.
. #UDGARRAY$03,$38,$04,$03($A026-$A040-$01-$18){,,,$28}(tile-17)
  $C2DC,$03 Tile #N$17 at #N($60),#N$27.
. #UDGARRAY$03,$38,$04,$03($A026-$A040-$01-$18){,,,$28}(tile-17)
  $C2DF,$03 Tile #N$17 at #N($50),#N$0B.
. #UDGARRAY$03,$38,$04,$03($A026-$A040-$01-$18){,,,$28}(tile-17)
  $C2E2,$03 Tile #N$17 at #N($30),#N$27.
. #UDGARRAY$03,$38,$04,$03($A026-$A040-$01-$18){,,,$28}(tile-17)
  $C2E5,$01 Terminator.
N $C2E6 Room #N$16: First level corridor.
  $C2E6,$03 Tile #N$18 at #N($38),#N$18.
. #UDGARRAY$01,$38,$04,$01($A044-$A04C-$01-$08)(tile-18)
  $C2E9,$01 Terminator.
N $C2EA Room #N$17: First level corridor.
  $C2EA,$03 Tile #N$19 at #N($58),#N$11.
. #UDGARRAY$03,$38,$04,$03($A054-$A09E-$01-$18){,,,$68}(tile-19)
  $C2ED,$03 Tile #N$1A at #N($20),#N$1E.
. #UDGARRAY$04,$38,$04,$04($A0A2-$A125-$01-$20){,,,$98}(tile-1a)
  $C2F0,$03 Tile #N$1B at #N($40),#N$29.
. #UDGARRAY$01,$38,$04,$01($A13A){,,,$14}(tile-1b)
  $C2F3,$03 Tile #N$1B at #N($48),#N$2B.
. #UDGARRAY$01,$38,$04,$01($A13A){,,,$14}(tile-1b)
  $C2F6,$03 Tile #N$1B at #N($50),#N$2E.
. #UDGARRAY$01,$38,$04,$01($A13A){,,,$14}(tile-1b)
  $C2F9,$01 Terminator.
N $C2FA Room #N$18: First level corridor.
  $C2FA,$03 Tile #N$1C at #N($40),#N$0C.
. #UDGARRAY$04,$38,$04,$04($A13F-$A1C2-$01-$20){,,,$84}(tile-1c)
  $C2FD,$03 Tile #N$1D at #N($08),#N$0A.
. #UDGARRAY$06,$38,$04,$06($A1C3-$A1C8-$01){,,,$10}(tile-1d)
  $C300,$03 Tile #N$1E at #N($18),#N$11.
. #UDGARRAY$02,$38,$04,$02($A1DB-$A1DC-$01){,,,$1C}(tile-1e)
  $C303,$01 Terminator.
N $C304 Room #N$19: First level escalator.
  $C304,$03 Tile #N$1F at #N($18),#N$10.
. #UDGARRAY$05,$38,$04,$05($A1E9-$A215-$01-$28){,,,$28}(tile-1f)
  $C307,$01 Terminator.
N $C308 Room #N$1A: Plant shop.
  $C308,$03 Tile #N$20 at #N($30),#N$0B.
. #UDGARRAY$01,$38,$04,$01($A21B-$A223-$01-$08){,,,$30}(tile-20)
  $C30B,$03 Tile #N$20 at #N($40),#N$0B.
. #UDGARRAY$01,$38,$04,$01($A21B-$A223-$01-$08){,,,$30}(tile-20)
  $C30E,$03 Tile #N$20 at #N($60),#N$0B.
. #UDGARRAY$01,$38,$04,$01($A21B-$A223-$01-$08){,,,$30}(tile-20)
  $C311,$03 Tile #N$21 at #N($30),#N$23.
. #UDGARRAY$02,$38,$04,$02($A227-$A248-$01-$10)(tile-21)
  $C314,$03 Tile #N$21 at #N($48),#N$23.
. #UDGARRAY$02,$38,$04,$02($A227-$A248-$01-$10)(tile-21)
  $C317,$03 Tile #N$21 at #N($60),#N$23.
. #UDGARRAY$02,$38,$04,$02($A227-$A248-$01-$10)(tile-21)
  $C31A,$01 Terminator.
N $C31B Room #N$1B: First level corridor.
  $C31B,$03 Tile #N$22 at #N($40),#N$11.
. #UDGARRAY$04,$38,$04,$04($A257-$A2BA-$01-$20){,,,$6C}(tile-22)
  $C31E,$03 Tile #N$23 at #N($18),#N$06.
. #UDGARRAY$02,$38,$04,$02($A2C3-$A2D4-$01-$10){,,,$34}(tile-23)
  $C321,$03 Tile #N$24 at #N($68),#N$0C.
. #UDGARRAY$04,$38,$04,$04($A2DD-$A300-$01-$20){,,,$24}(tile-24)
  $C324,$03 Tile #N$25 at #N($28),#N$1A.
. #UDGARRAY$02,$38,$04,$02($A301-$A322-$01-$10){,,,$4C}(tile-25)
  $C327,$01 Terminator.
N $C328 Room #N$1C: Optician.
  $C328,$03 Tile #N$26 at #N($00),#N$0C.
. #UDGARRAY$02,$38,$04,$02($A327-$A348-$01-$10)(tile-26)
  $C32B,$03 Tile #N$27 at #N($30),#N$39.
. #UDGARRAY$04,$38,$04,$04($A357-$A35A-$01){,,,$14}(tile-27)
  $C32E,$03 Tile #N$28 at #N($18),#N$14.
. #UDGARRAY$02,$38,$04,$02($A36B-$A37C-$01-$10){,,,$38}(tile-28)
  $C331,$03 Tile #N$29 at #N($68),#N$19.
. #UDGARRAY$03,$38,$04,$03($A387-$A3E9-$01-$18){,,,$9C}(tile-29)
  $C334,$03 Tile #N$2A at #N($80),#N$1B.
. #UDGARRAY$03,$38,$04,$03($A3FC-$A446-$01-$18){,,,$68}(tile-2a)
  $C337,$03 Tile #N$2B at #N($80),#N$02.
. #UDGARRAY$04,$38,$04,$04($A44A-$A48D-$01-$20){,,,$50}(tile-2b)
  $C33A,$03 Tile #N$1B at #N($90),#N$36.
. #UDGARRAY$01,$38,$04,$01($A13A){,,,$14}(tile-1b)
  $C33D,$03 Tile #N$1B at #N($98),#N$38.
. #UDGARRAY$01,$38,$04,$01($A13A){,,,$14}(tile-1b)
  $C340,$01 Terminator.
N $C341 Room #N$1D: Hi-fi shop.
  $C341,$03 Tile #N$2C at #N($20),#N$12.
. #UDGARRAY$04,$38,$04,$04($A49A-$A4FD-$01-$20){,,,$64}(tile-2c)
  $C344,$03 Tile #N$2D at #N($60),#N$0F.
. #UDGARRAY$03,$38,$04,$03($A4FE-$A500-$01){,,,$18}(tile-2d)
  $C347,$03 Tile #N$2D at #N($48),#N$0F.
. #UDGARRAY$03,$38,$04,$03($A4FE-$A500-$01){,,,$18}(tile-2d)
  $C34A,$03 Tile #N$2D at #N($40),#N$1A.
. #UDGARRAY$03,$38,$04,$03($A4FE-$A500-$01){,,,$18}(tile-2d)
  $C34D,$03 Tile #N$2D at #N($58),#N$1A.
. #UDGARRAY$03,$38,$04,$03($A4FE-$A500-$01){,,,$18}(tile-2d)
  $C350,$03 Tile #N$2D at #N($68),#N$25.
. #UDGARRAY$03,$38,$04,$03($A4FE-$A500-$01){,,,$18}(tile-2d)
  $C353,$03 Tile #N$2D at #N($50),#N$25.
. #UDGARRAY$03,$38,$04,$03($A4FE-$A500-$01){,,,$18}(tile-2d)
  $C356,$03 Tile #N$2E at #N($20),#N$05.
. #UDGARRAY$0C,$38,$04,$0C($A510-$A51B-$01){,,,$18}(tile-2e)
  $C359,$03 Tile #N$2F at #N($20),#N$2D.
. #UDGARRAY$03,$38,$04,$03($A558-$A55A-$01){,,,$1C}(tile-2f)
  $C35C,$03 Tile #N$30 at #N($08),#N$40.
. #UDGARRAY$02,$38,$04,$02($A56D-$A57E-$01-$10){,,,$28}(tile-30)
  $C35F,$03 Tile #N$31 at #N($08),#N$28.
. #UDGARRAY$02,$38,$04,$02($A581-$A592-$01-$10){,,,$28}(tile-31)
  $C362,$01 Terminator.
N $C363 Room #N$1E: First level corridor.
  $C363,$03 Tile #N$32 at #N($20),#N$1A.
. #UDGARRAY$01,$38,$04,$01($A595-$A5AD-$01-$08){,,,$6C}(tile-32)
  $C366,$03 Tile #N$33 at #N($00),#N$02.
. #UDGARRAY$03,$38,$04,$03($A5B0-$A5CA-$01-$18){,,,$2C}(tile-33)
  $C369,$03 Tile #N$34 at #N($68),#N$0B.
. #UDGARRAY$05,$38,$04,$05($A5D1-$A5D5-$01)(tile-34)
  $C36C,$03 Tile #N$35 at #N($28),#N$2E.
. #UDGARRAY$05,$38,$04,$05($A5F9-$A5FD-$01){,,,$14}(tile-35)
  $C36F,$03 Tile #N$36 at #N($48),#N$20.
. #UDGARRAY$01,$38,$04,$01($A612-$A61A-$01-$08){,,,$30}(tile-36)
  $C372,$03 Tile #N$37 at #N($48),#N$0C.
. #UDGARRAY$02,$38,$04,$02($A61E-$A61F-$01){,,,$1C}(tile-37)
  $C375,$03 Tile #N$38 at #N($38),#N$17.
. #UDGARRAY$02,$38,$04,$02($A62C-$A62D-$01)(tile-38)
  $C378,$01 Terminator.
N $C379 Room #N$1F: First level corridor.
  $C379,$03 Tile #N$39 at #N($48),#N$16.
. #UDGARRAY$04,$38,$04,$04($A63C-$A67F-$01-$20){,,,$50}(tile-39)
  $C37C,$03 Tile #N$3A at #N($18),#N$0D.
. #UDGARRAY$03,$38,$04,$03($A68C-$A68E-$01){,,,$10}(tile-3a)
  $C37F,$01 Terminator.
N $C380 Room #N$20: First level corridor.
  $C380,$03 Tile #N$3B at #N($40),#N$0D.
. #UDGARRAY$06,$38,$04,$06($A698-$A72D-$01-$30){,,,$7C}(tile-3b)
  $C383,$03 Tile #N$3C at #N($20),#N$13.
. #UDGARRAY$02,$38,$04,$02($A752-$A773-$01-$10)(tile-3c)
  $C386,$03 Tile #N$3D at #N($20),#N$3B.
. #UDGARRAY$03,$38,$04,$03($A782-$A784-$01){,,,$1C}(tile-3d)
  $C389,$03 Tile #N$3E at #N($80),#N$08.
. #UDGARRAY$04,$38,$04,$04($A797-$A7BA-$01-$20){,,,$34}(tile-3e)
  $C38C,$01 Terminator.
N $C38D Room #N$21: First level lift.
  $C38D,$03 Tile #N$3F at #N($08),#N$19.
. #UDGARRAY$02,$38,$04,$02($A7CB-$A7EC-$01-$10){,,,$44}(tile-3f)
  $C390,$03 Tile #N$40 at #N($08),#N$37.
. #UDGARRAY$08,$38,$04,$08($A7ED-$A7F4-$01){,,,$1C}(tile-40)
  $C393,$03 Tile #N$41 at #N($48),#N$07.
. #UDGARRAY$02,$38,$04,$02($A825-$A836-$01-$10){,,,$24}(tile-41)
  $C396,$03 Tile #N$42 at #N($30),#N$16.
. #UDGARRAY$02,$38,$04,$02($A837-$A848-$01-$10){,,,$28}(tile-42)
  $C399,$03 Tile #N$43 at #N($48),#N$24.
. #UDGARRAY$01,$38,$04,$01($A84B-$A853-$01-$08){,,,$34}(tile-43)
  $C39C,$03 Tile #N$44 at #N($40),#N$32.
. #UDGARRAY$03,$38,$04,$03($A858-$A85A-$01){,,,$14}(tile-44)
  $C39F,$03 Tile #N$45 at #N($78),#N$09.
. #UDGARRAY$05,$38,$04,$05($A867-$A893-$01-$28){,,,$2C}(tile-45)
  $C3A2,$01 Terminator.
N $C3A3 Room #N$22: Furniture shop.
  $C3A3,$03 Tile #N$46 at #N($30),#N$31.
. #UDGARRAY$04,$38,$04,$04($A89E-$A8C1-$01-$20){,,,$34}(tile-46)
  $C3A6,$03 Tile #N$46 at #N($50),#N$31.
. #UDGARRAY$04,$38,$04,$04($A89E-$A8C1-$01-$20){,,,$34}(tile-46)
  $C3A9,$03 Tile #N$47 at #N($40),#N$08.
. #UDGARRAY$05,$38,$04,$05($A8D2-$A8D6-$01){,,,$18}(tile-47)
  $C3AC,$03 Tile #N$48 at #N($30),#N$1B.
. #UDGARRAY$06,$38,$04,$06($A8F0-$A925-$01-$30){,,,$38}(tile-48)
  $C3AF,$01 Terminator.
N $C3B0 Room #N$23: Restaurant.
  $C3B0,$03 Tile #N$49 at #N($08),#N$33.
. #UDGARRAY$05,$38,$04,$05($A944-$A970-$01-$28){,,,$30}(tile-49)
  $C3B3,$03 Tile #N$4A at #N($10),#N$4A.
. #UDGARRAY$03,$38,$04,$03($A980-$A982-$01){,,,$14}(tile-4a)
  $C3B6,$03 Tile #N$4B at #N($70),#N$29.
. #UDGARRAY$03,$38,$04,$03($A98F-$A9C1-$01-$18){,,,$5C}(tile-4b)
  $C3B9,$03 Tile #N$4C at #N($28),#N$1F.
. #UDGARRAY$02,$38,$04,$02($A9D4-$A9D5-$01){,,,$1C}(tile-4c)
  $C3BC,$03 Tile #N$4C at #N($40),#N$1F.
. #UDGARRAY$02,$38,$04,$02($A9D4-$A9D5-$01){,,,$1C}(tile-4c)
  $C3BF,$03 Tile #N$4C at #N($58),#N$1F.
. #UDGARRAY$02,$38,$04,$02($A9D4-$A9D5-$01){,,,$1C}(tile-4c)
  $C3C2,$03 Tile #N$4D at #N($00),#N$1F.
. #UDGARRAY$02,$38,$04,$02($A9E2-$A9F3-$01-$10){,,,$28}(tile-4d)
  $C3C5,$03 Tile #N$4E at #N($00),#N$11.
. #UDGARRAY$02,$38,$04,$02($A9F6-$AA07-$01-$10){,,,$28}(tile-4e)
  $C3C8,$03 Tile #N$4F at #N($28),#N$0B.
. #UDGARRAY$03,$38,$04,$03($AA0A-$AA0C-$01)(tile-4f)
  $C3CB,$03 Tile #N$50 at #N($48),#N$0B.
. #UDGARRAY$02,$38,$04,$02($AA22-$AA23-$01)(tile-50)
  $C3CE,$03 Tile #N$51 at #N($68),#N$0B.
. #UDGARRAY$03,$38,$04,$03($AA32-$AA4C-$01-$18){,,,$28}(tile-51)
  $C3D1,$01 Terminator.
N $C3D2 Room #N$24: Second level lift.
  $C3D2,$03 Tile #N$07 at #N($40),#N$09.
. #UDGARRAY$05,$38,$04,$05($9D69-$9E35-$01-$28){,,,$A4}(tile-07)
  $C3D5,$03 Tile #N$06 at #N($30),#N$16.
. #UDGARRAY$01,$38,$04,$01($9D5F-$9D67-$01-$08){,,,$28}(tile-06)
  $C3D8,$03 Tile #N$52 at #N($68),#N$23.
. #UDGARRAY$01,$38,$04,$01($AA50-$AA60-$01-$08){,,,$58}(tile-52)
  $C3DB,$03 Tile #N$53 at #N($78),#N$3C.
. #UDGARRAY$03,$38,$04,$03($AA66-$AA80-$01-$18){,,,$28}(tile-53)
  $C3DE,$03 Tile #N$54 at #N($80),#N$27.
. #UDGARRAY$02,$38,$04,$02($AA84-$AA95-$01-$10){,,,$30}(tile-54)
  $C3E1,$03 Tile #N$55 at #N($10),#N$06.
. #UDGARRAY$01,$38,$04,$01($AA9C){,,,$18}(tile-55)
  $C3E4,$03 Tile #N$56 at #N($20),#N$06.
. #UDGARRAY$01,$38,$04,$01($AAA2-$AAD2-$01-$08){,,,$C8}(tile-56)
  $C3E7,$01 Terminator.
N $C3E8 Room #N$25: Second level corridor.
  $C3E8,$03 Tile #N$57 at #N($48),#N$0A.
. #UDGARRAY$02,$38,$04,$02($AAD4-$AAE5-$01-$10){,,,$28}(tile-57)
  $C3EB,$03 Tile #N$58 at #N($38),#N$1A.
. #UDGARRAY$01,$38,$04,$01($AAE8)(tile-58)
  $C3EE,$03 Tile #N$59 at #N($70),#N$21.
. #UDGARRAY$02,$38,$04,$02($AAF0-$AB01-$01-$10){,,,$30}(tile-59)
  $C3F1,$03 Tile #N$5A at #N($68),#N$31.
. #UDGARRAY$03,$38,$04,$03($AB08-$AB0A-$01)(tile-5a)
  $C3F4,$03 Tile #N$5B at #N($90),#N$0A.
. #UDGARRAY$02,$38,$04,$02($AB20-$AB31-$01-$10){,,,$24}(tile-5b)
  $C3F7,$03 Tile #N$5C at #N($80),#N$03.
. #UDGARRAY$04,$38,$04,$04($AB32-$AB35-$01){,,,$18}(tile-5c)
  $C3FA,$03 Tile #N$5D at #N($28),#N$09.
. #UDGARRAY$01,$38,$04,$01($AB4A-$AB6A-$01-$08)(tile-5d)
  $C3FD,$01 Terminator.
N $C3FE Room #N$26: Hardware shop.
  $C3FE,$03 Tile #N$5E at #N($08),#N$08.
. #UDGARRAY$02,$38,$04,$02($AB72-$AB73-$01)(tile-5e)
  $C401,$03 Tile #N$5F at #N($28),#N$29.
. #UDGARRAY$07,$38,$04,$07($AB82-$ABC0-$01-$38){,,,$24}(tile-5f)
  $C404,$03 Tile #N$60 at #N($60),#N$0F.
. #UDGARRAY$03,$38,$04,$03($ABC1-$ABC3-$01){,,,$1C}(tile-60)
  $C407,$03 Tile #N$60 at #N($60),#N$16.
. #UDGARRAY$03,$38,$04,$03($ABC1-$ABC3-$01){,,,$1C}(tile-60)
  $C40A,$03 Tile #N$60 at #N($60),#N$25.
. #UDGARRAY$03,$38,$04,$03($ABC1-$ABC3-$01){,,,$1C}(tile-60)
  $C40D,$03 Tile #N$61 at #N($80),#N$38.
. #UDGARRAY$01,$38,$04,$01($ABD6){,,,$10}(tile-61)
  $C410,$03 Tile #N$62 at #N($60),#N$09.
. #UDGARRAY$03,$38,$04,$03($ABDA-$ABDC-$01){,,,$10}(tile-62)
  $C413,$03 Tile #N$63 at #N($60),#N$1F.
. #UDGARRAY$02,$38,$04,$02($ABE6-$ABE7-$01){,,,$10}(tile-63)
  $C416,$03 Tile #N$64 at #N($90),#N$0C.
. #UDGARRAY$02,$38,$04,$02($ABEE-$AC2F-$01-$10){,,,$88}(tile-64)
  $C419,$01 Terminator.
N $C41A Room #N$27: Computer shop.
  $C41A,$03 Tile #N$65 at #N($58),#N$1A.
. #UDGARRAY$03,$38,$04,$03($AC32-$AC4C-$01-$18)(tile-65)
  $C41D,$03 Tile #N$66 at #N($70),#N$23.
. #UDGARRAY$02,$38,$04,$02($AC62-$AC63-$01){,,,$1C}(tile-66)
  $C420,$03 Tile #N$67 at #N($78),#N$0E.
. #UDGARRAY$02,$38,$04,$02($AC70-$AC81-$01-$10)(tile-67)
  $C423,$03 Tile #N$68 at #N($28),#N$08.
. #UDGARRAY$02,$38,$04,$02($AC90-$ACA1-$01-$10){,,,$34}(tile-68)
  $C426,$03 Tile #N$69 at #N($00),#N$14.
. #UDGARRAY$05,$38,$04,$05($ACAA-$ACD6-$01-$28){,,,$28}(tile-69)
  $C429,$03 Tile #N$6A at #N($08),#N$0A.
. #UDGARRAY$04,$38,$04,$04($ACDC-$ACDF-$01){,,,$1C}(tile-6a)
  $C42C,$03 Tile #N$6B at #N($10),#N$1F.
. #UDGARRAY$02,$38,$04,$02($ACF8-$AD09-$01-$10){,,,$24}(tile-6b)
  $C42F,$03 Tile #N$6C at #N($28),#N$28.
. #UDGARRAY$03,$38,$04,$03($AD0A-$AD0C-$01)(tile-6c)
  $C432,$01 Terminator.
N $C433 Room #N$28: Second level corridor.
  $C433,$03 Tile #N$6D at #N($70),#N$07.
. #UDGARRAY$04,$38,$04,$04($AD22-$AD25-$01){,,,$18}(tile-6d)
  $C436,$03 Tile #N$6E at #N($00),#N$02.
. #UDGARRAY$03,$38,$04,$03($AD3A-$AD3C-$01)(tile-6e)
  $C439,$03 Tile #N$6F at #N($88),#N$02.
. #UDGARRAY$03,$38,$04,$03($AD52-$AD54-$01)(tile-6f)
  $C43C,$03 Tile #N$70 at #N($30),#N$0D.
. #UDGARRAY$01,$38,$04,$01($AD6A-$AD82-$01-$08){,,,$78}(tile-70)
  $C43F,$03 Tile #N$71 at #N($40),#N$0E.
. #UDGARRAY$04,$38,$04,$04($AD88-$ADEB-$01-$20){,,,$74}(tile-71)
  $C442,$03 Tile #N$72 at #N($38),#N$18.
. #UDGARRAY$01,$38,$04,$01($ADFC){,,,$1C}(tile-72)
  $C445,$03 Tile #N$73 at #N($60),#N$20.
. #UDGARRAY$02,$38,$04,$02($AE03-$AE24-$01-$10){,,,$44}(tile-73)
  $C448,$01 Terminator.
N $C449 Room #N$29: Gun shop.
  $C449,$03 Tile #N$74 at #N($28),#N$24.
. #UDGARRAY$0A,$38,$04,$0A($AE25-$AE7E-$01-$50){,,,$38}(tile-74)
  $C44C,$03 Tile #N$75 at #N($80),#N$1E.
. #UDGARRAY$03,$38,$04,$03($AEB1-$AECB-$01-$18){,,,$2C}(tile-75)
  $C44F,$01 Terminator.
N $C450 Room #N$2A: Second level corridor.
  $C450,$03 Tile #N$76 at #N($48),#N$10.
. #UDGARRAY$02,$38,$04,$02($AED2-$AEF3-$01-$10){,,,$50}(tile-76)
  $C453,$03 Tile #N$77 at #N($40),#N$19.
. #UDGARRAY$01,$38,$04,$01($AEFA){,,,$10}(tile-77)
  $C456,$03 Tile #N$78 at #N($58),#N$1D.
. #UDGARRAY$02,$38,$04,$02($AEFE-$AF0F-$01-$10){,,,$34}(tile-78)
  $C459,$03 Tile #N$79 at #N($48),#N$00.
. #UDGARRAY$03,$38,$04,$03($AF18-$AF1A-$01){,,,$18}(tile-79)
  $C45C,$03 Tile #N$7A at #N($80),#N$05.
. #UDGARRAY$03,$38,$04,$03($AF2A-$AF44-$01-$18){,,,$24}(tile-7a)
  $C45F,$03 Tile #N$7B at #N($10),#N$07.
. #UDGARRAY$03,$38,$04,$03($AF45-$AF47-$01)(tile-7b)
  $C462,$03 Tile #N$7C at #N($68),#N$0B.
. #UDGARRAY$03,$38,$04,$03($AF5D-$AF5F-$01){,,,$18}(tile-7c)
  $C465,$01 Terminator.
N $C466 Room #N$2B: Second level corridor.
  $C466,$03 Tile #N$7D at #N($60),#N$14.
. #UDGARRAY$05,$38,$04,$05($AF6F-$AF73-$01){,,,$10}(tile-7d)
  $C469,$03 Tile #N$7E at #N($68),#N$1B.
. #UDGARRAY$04,$38,$04,$04($AF83-$AF86-$01){,,,$14}(tile-7e)
  $C46C,$03 Tile #N$7F at #N($68),#N$22.
. #UDGARRAY$04,$38,$04,$04($AF97-$AF9A-$01){,,,$14}(tile-7f)
  $C46F,$01 Terminator.
N $C470 Room #N$2C: Second level corridor.
  $C470,$03 Tile #N$80 at #N($20),#N$2E.
. #UDGARRAY$02,$38,$04,$02($AFAB-$AFDC-$01-$10){,,,$68}(tile-80)
  $C473,$03 Tile #N$81 at #N($58),#N$16.
. #UDGARRAY$03,$38,$04,$03($AFDF-$AFF9-$01-$18){,,,$34}(tile-81)
  $C476,$03 Tile #N$82 at #N($50),#N$3C.
. #UDGARRAY$02,$38,$04,$02($B006-$B017-$01-$10){,,,$34}(tile-82)
  $C479,$03 Tile #N$83 at #N($68),#N$41.
. #UDGARRAY$05,$38,$04,$05($B020-$B04C-$01-$28){,,,$24}(tile-83)
  $C47C,$01 Terminator.
N $C47D Room #N$2D: Second level escalator.
  $C47D,$03 Tile #N$84 at #N($18),#N$10.
. #UDGARRAY$05,$38,$04,$05($B04D-$B079-$01-$28){,,,$28}(tile-84)
  $C480,$01 Terminator.
N $C481 Room #N$2E: Balcony.
  $C481,$01 Terminator.
N $C482 Room #N$2F: Office.
  $C482,$03 Tile #N$85 at #N($68),#N$11.
. #UDGARRAY$02,$38,$04,$02($B07F-$B0A0-$01-$10){,,,$58}(tile-85)
  $C485,$03 Tile #N$86 at #N($40),#N$1F.
. #UDGARRAY$01,$38,$04,$01($B0AB){,,,$1C}(tile-86)
  $C488,$03 Tile #N$87 at #N($70),#N$23.
. #UDGARRAY$03,$38,$04,$03($B0B2-$B0B4-$01)(tile-87)
  $C48B,$03 Tile #N$88 at #N($00),#N$0F.
. #UDGARRAY$03,$38,$04,$03($B0CA-$B0E4-$01-$18)(tile-88)
  $C48E,$03 Tile #N$89 at #N($10),#N$0C.
. #UDGARRAY$03,$38,$04,$03($B0FA-$B114-$01-$18){,,,$38}(tile-89)
  $C491,$01 Terminator.
N $C492 Room #N$30: Video shop.
  $C492,$03 Tile #N$8A at #N($00),#N$0D.
. #UDGARRAY$02,$38,$04,$02($B124-$B155-$01-$10){,,,$6C}(tile-8a)
  $C495,$03 Tile #N$8B at #N($00),#N$2F.
. #UDGARRAY$02,$38,$04,$02($B15A-$B17B-$01-$10){,,,$5C}(tile-8b)
  $C498,$03 Tile #N$8C at #N($28),#N$14.
. #UDGARRAY$04,$38,$04,$04($B188-$B1CB-$01-$20){,,,$48}(tile-8c)
  $C49B,$03 Tile #N$8D at #N($30),#N$0A.
. #UDGARRAY$02,$38,$04,$02($B1D0-$B1D1-$01){,,,$1C}(tile-8d)
  $C49E,$03 Tile #N$8E at #N($48),#N$27.
. #UDGARRAY$06,$38,$04,$06($B1DE-$B213-$01-$30){,,,$2C}(tile-8e)
  $C4A1,$03 Tile #N$8E at #N($48),#N$1D.
. #UDGARRAY$06,$38,$04,$06($B1DE-$B213-$01-$30){,,,$2C}(tile-8e)
  $C4A4,$03 Tile #N$8E at #N($48),#N$13.
. #UDGARRAY$06,$38,$04,$06($B1DE-$B213-$01-$30){,,,$2C}(tile-8e)
  $C4A7,$03 Tile #N$8F at #N($28),#N$34.
. #UDGARRAY$04,$38,$04,$04($B220-$B223-$01){,,,$18}(tile-8f)
  $C4AA,$03 Tile #N$90 at #N($10),#N$24.
. #UDGARRAY$03,$38,$04,$03($B238-$B252-$01-$18){,,,$3C}(tile-90)
  $C4AD,$01 Terminator.
N $C4AE Room #N$31: Third level lift.
  $C4AE,$03 Tile #N$91 at #N($48),#N$0C.
. #UDGARRAY$03,$38,$04,$03($B265-$B27F-$01-$18){,,,$28}(tile-91)
  $C4B1,$03 Tile #N$92 at #N($30),#N$16.
. #UDGARRAY$02,$38,$04,$02($B283-$B294-$01-$10){,,,$28}(tile-92)
  $C4B4,$03 Tile #N$93 at #N($00),#N$05.
. #UDGARRAY$03,$38,$04,$03($B297-$B299-$01)(tile-93)
  $C4B7,$03 Tile #N$94 at #N($80),#N$13.
. #UDGARRAY$04,$38,$04,$04($B2AF-$B2F2-$01-$20)(tile-94)
  $C4BA,$01 Terminator.
N $C4BB Room #N$32: Third level corridor.
  $C4BB,$03 Tile #N$95 at #N($80),#N$03.
. #UDGARRAY$04,$38,$04,$04($B30F-$B332-$01-$20){,,,$34}(tile-95)
  $C4BE,$03 Tile #N$96 at #N($88),#N$2E.
. #UDGARRAY$02,$38,$04,$02($B343-$B374-$01-$10){,,,$64}(tile-96)
  $C4C1,$03 Tile #N$97 at #N($68),#N$18.
. #UDGARRAY$02,$38,$04,$02($B375-$B376-$01)(tile-97)
  $C4C4,$01 Terminator.
N $C4C5 Room #N$33: Pharmacy.
  $C4C5,$03 Tile #N$98 at #N($28),#N$0A.
. #UDGARRAY$04,$38,$04,$04($B385-$B3A8-$01-$20){,,,$28}(tile-98)
  $C4C8,$03 Tile #N$98 at #N($48),#N$0A.
. #UDGARRAY$04,$38,$04,$04($B385-$B3A8-$01-$20){,,,$28}(tile-98)
  $C4CB,$03 Tile #N$98 at #N($28),#N$22.
. #UDGARRAY$04,$38,$04,$04($B385-$B3A8-$01-$20){,,,$28}(tile-98)
  $C4CE,$03 Tile #N$98 at #N($48),#N$22.
. #UDGARRAY$04,$38,$04,$04($B385-$B3A8-$01-$20){,,,$28}(tile-98)
  $C4D1,$03 Tile #N$98 at #N($28),#N$2D.
. #UDGARRAY$04,$38,$04,$04($B385-$B3A8-$01-$20){,,,$28}(tile-98)
  $C4D4,$03 Tile #N$98 at #N($48),#N$2D.
. #UDGARRAY$04,$38,$04,$04($B385-$B3A8-$01-$20){,,,$28}(tile-98)
  $C4D7,$03 Tile #N$99 at #N($48),#N$16.
. #UDGARRAY$03,$38,$04,$03($B3AD-$B3C7-$01-$18){,,,$28}(tile-99)
  $C4DA,$03 Tile #N$9A at #N($98),#N$06.
. #UDGARRAY$01,$38,$04,$01($B3CB-$B3F3-$01-$08){,,,$A8}(tile-9a)
  $C4DD,$03 Tile #N$9B at #N($90),#N$2F.
. #UDGARRAY$02,$38,$04,$02($B3F5-$B3F6-$01)(tile-9b)
  $C4E0,$03 Tile #N$9C at #N($88),#N$13.
. #UDGARRAY$02,$38,$04,$02($B405-$B426-$01-$10){,,,$48}(tile-9c)
  $C4E3,$03 Tile #N$9D at #N($00),#N$30.
. #UDGARRAY$02,$38,$04,$02($B429-$B45A-$01-$10){,,,$64}(tile-9d)
  $C4E6,$03 Tile #N$9E at #N($08),#N$45.
. #UDGARRAY$03,$38,$04,$03($B45B-$B475-$01-$18){,,,$30}(tile-9e)
  $C4E9,$01 Terminator.
N $C4EA Room #N$34: Third level corridor.
  $C4EA,$03 Tile #N$9F at #N($88),#N$32.
. #UDGARRAY$03,$38,$04,$03($B47F-$B4C9-$01-$18){,,,$70}(tile-9f)
  $C4ED,$03 Tile #N$A0 at #N($70),#N$0A.
. #UDGARRAY$02,$38,$04,$02($B4D3-$B4E4-$01-$10){,,,$28}(tile-a0)
  $C4F0,$03 Tile #N$A1 at #N($40),#N$15.
. #UDGARRAY$04,$38,$04,$04($B4E7-$B50A-$01-$20)(tile-a1)
  $C4F3,$03 Tile #N$A2 at #N($48),#N$02.
. #UDGARRAY$03,$38,$04,$03($B527-$B541-$01-$18){,,,$30}(tile-a2)
  $C4F6,$01 Terminator.
N $C4F7 Room #N$35: Sports shop.
  $C4F7,$03 Tile #N$A3 at #N($60),#N$0A.
. #UDGARRAY$03,$38,$04,$03($B54B-$B57D-$01-$18){,,,$4C}(tile-a3)
  $C4FA,$03 Tile #N$A4 at #N($00),#N$0E.
. #UDGARRAY$02,$38,$04,$02($B584-$B585-$01)(tile-a4)
  $C4FD,$03 Tile #N$A4 at #N($00),#N$18.
. #UDGARRAY$02,$38,$04,$02($B584-$B585-$01)(tile-a4)
  $C500,$03 Tile #N$A4 at #N($00),#N$24.
. #UDGARRAY$02,$38,$04,$02($B584-$B585-$01)(tile-a4)
  $C503,$03 Tile #N$A4 at #N($20),#N$10.
. #UDGARRAY$02,$38,$04,$02($B584-$B585-$01)(tile-a4)
  $C506,$03 Tile #N$A4 at #N($20),#N$31.
. #UDGARRAY$02,$38,$04,$02($B584-$B585-$01)(tile-a4)
  $C509,$03 Tile #N$A5 at #N($38),#N$09.
. #UDGARRAY$06,$38,$04,$06($B594-$B5C9-$01-$30){,,,$24}(tile-a5)
  $C50C,$01 Terminator.
N $C50D Room #N$36: Third level corridor.
  $C50D,$03 Tile #N$A6 at #N($00),#N$01.
. #UDGARRAY$03,$38,$04,$03($B5CA-$B5E4-$01-$18){,,,$28}(tile-a6)
  $C510,$03 Tile #N$A7 at #N($50),#N$16.
. #UDGARRAY$02,$38,$04,$02($B5E8-$B5F9-$01-$10){,,,$2C}(tile-a7)
  $C513,$03 Tile #N$A8 at #N($78),#N$2B.
. #UDGARRAY$02,$38,$04,$02($B5FE-$B61F-$01-$10){,,,$4C}(tile-a8)
  $C516,$03 Tile #N$A9 at #N($68),#N$0F.
. #UDGARRAY$02,$38,$04,$02($B624-$B625-$01){,,,$1C}(tile-a9)
  $C519,$03 Tile #N$AA at #N($48),#N$00.
. #UDGARRAY$04,$38,$04,$04($B632-$B635-$01){,,,$14}(tile-aa)
  $C51C,$01 Terminator.
N $C51D Room #N$37: Third level corridor.
  $C51D,$03 Tile #N$AB at #N($50),#N$16.
. #UDGARRAY$05,$38,$04,$05($B646-$B64A-$01){,,,$18}(tile-ab)
  $C520,$03 Tile #N$AC at #N($58),#N$1F.
. #UDGARRAY$04,$38,$04,$04($B664-$B667-$01){,,,$14}(tile-ac)
  $C523,$01 Terminator.
N $C524 Room #N$38: Third level corridor.
  $C524,$03 Tile #N$AD at #N($28),#N$16.
. #UDGARRAY$05,$38,$04,$05($B678-$B67C-$01){,,,$18}(tile-ad)
  $C527,$03 Tile #N$AE at #N($20),#N$1E.
. #UDGARRAY$08,$38,$04,$08($B696-$B69D-$01)(tile-ae)
  $C52A,$01 Terminator.
N $C52B Room #N$39: Third level escalator.
  $C52B,$03 Tile #N$AF at #N($18),#N$10.
. #UDGARRAY$05,$38,$04,$05($B6D6-$B702-$01-$28){,,,$28}(tile-af)
  $C52E,$01 Terminator.
N $C52F Room #N$3A: Electronics shop.
  $C52F,$03 Tile #N$B0 at #N($48),#N$26.
. #UDGARRAY$07,$38,$04,$07($B708-$B70E-$01)(tile-b0)
  $C532,$03 Tile #N$B1 at #N($48),#N$2F.
. #UDGARRAY$07,$38,$04,$07($B740-$B77E-$01-$38){,,,$2C}(tile-b1)
  $C535,$03 Tile #N$B2 at #N($40),#N$11.
. #UDGARRAY$07,$38,$04,$07($B78D-$B793-$01){,,,$04}(tile-b2)
  $C538,$03 Tile #N$B3 at #N($40),#N$01.
. #UDGARRAY$04,$38,$04,$04($B794-$B797-$01){,,,$1C}(tile-b3)
  $C53B,$01 Terminator.
N $C53C Room #N$3B: Control room.
  $C53C,$03 Tile #N$B4 at #N($68),#N$22.
. #UDGARRAY$03,$38,$04,$03($B7B0-$B7CA-$01-$18){,,,$34}(tile-b4)
  $C53F,$03 Tile #N$B5 at #N($78),#N$2D.
. #UDGARRAY$03,$38,$04,$03($B7D7-$B7F1-$01-$18){,,,$24}(tile-b5)
  $C542,$03 Tile #N$B6 at #N($20),#N$16.
. #UDGARRAY$02,$38,$04,$02($B7F2-$B803-$01-$10){,,,$28}(tile-b6)
  $C545,$03 Tile #N$B7 at #N($58),#N$1B.
. #UDGARRAY$02,$38,$04,$02($B806-$B817-$01-$10){,,,$28}(tile-b7)
  $C548,$03 Tile #N$B8 at #N($00),#N$0E.
. #UDGARRAY$03,$38,$04,$03($B81A-$B84C-$01-$18){,,,$58}(tile-b8)
  $C54B,$01 Terminator.
N $C54C Room #N$3C: Fourth level escalator.
  $C54C,$01 Terminator.
N $C54D Room #N$3D: Way to the roof.
  $C54D,$03 Tile #N$BB at #N($28),#N$14.
. #UDGARRAY$05,$38,$04,$05($B85E-$B862-$01){,,,$10}(tile-bb)
  $C550,$03 Tile #N$BC at #N($40),#N$00.
. #UDGARRAY$04,$38,$04,$04($B872-$B875-$01){,,,$1C}(tile-bc)
  $C553,$01 Terminator.
N $C554 Room #N$3E: Roof.
  $C554,$03 Tile #N$BD at #N($30),#N$0C.
. #UDGARRAY$02,$38,$04,$02($B88E-$B89F-$01-$10)(tile-bd)
  $C557,$03 Tile #N$BE at #N($28),#N$1C.
. #UDGARRAY$04,$38,$04,$04($B8AE-$B8B1-$01){,,,$14}(tile-be)
  $C55A,$03 Tile #N$BF at #N($20),#N$21.
. #UDGARRAY$08,$38,$04,$08($B8C2-$BA09-$01-$40){,,,$A8}(tile-bf)
  $C55D,$03 Tile #N$C0 at #N($08),#N$15.
. #UDGARRAY$02,$38,$04,$02($BA12-$BA43-$01-$10){,,,$78}(tile-c0)
  $C560,$03 Tile #N$C1 at #N($18),#N$26.
. #UDGARRAY$01,$38,$04,$01($BA4E-$BA56-$01-$08){,,,$24}(tile-c1)
  $C563,$01 Terminator.
N $C564 Room #N$3F: Lift.
  $C564,$03 Tile #N$C2 at #N($00),#N$11.
. #UDGARRAY$01,$38,$04,$01($BA57-$BA67-$01-$08){,,,$4C}(tile-c2)
  $C567,$03 Tile #N$C3 at #N($90),#N$10.
. #UDGARRAY$02,$38,$04,$02($BA6A-$BA7B-$01-$10){,,,$24}(tile-c3)
  $C56A,$01 Terminator.
N $C56B Room #N$40: Left entrance.
  $C56B,$03 Tile #N$C4 at #N($78),#N$11.
. #UDGARRAY$04,$38,$04,$04($BA7C-$BA7F-$01){,,,$1C}(tile-c4)
  $C56E,$03 Tile #N$C5 at #N($78),#N$1A.
. #UDGARRAY$03,$38,$04,$03($BA98-$BAB2-$01-$18){,,,$2C}(tile-c5)
  $C571,$01 Terminator.
N $C572 Room #N$41: Main entrance.
  $C572,$03 Tile #N$C6 at #N($00),#N$0E.
. #UDGARRAY$04,$38,$04,$04($BAB9-$BABC-$01){,,,$10}(tile-c6)
  $C575,$01 Terminator.
N $C576 Room #N$42: Right entrance.
  $C576,$01 Terminator.
N $C577 Room #N$43: Outside.
  $C577,$01 Terminator.
N $C578 Room #N$44: Outside.
  $C578,$01 Terminator.
N $C579 Room #N$45: Outside.
  $C579,$01 Terminator.
N $C57A Room #N$46: Outside.
  $C57A,$01 Terminator.
N $C57B Room #N$47: Outside.
  $C57B,$01 Terminator.
N $C57C Room #N$48: Outside.
  $C57C,$01 Terminator.
N $C57D Room #N$49: Outside.
  $C57D,$01 Terminator.
N $C57E Room #N$4A: Outside.
  $C57E,$01 Terminator.
N $C57F Room #N$4B: First truck cab.
  $C57F,$03 Tile #N$C7 at #N($00),#N$34.
. #UDGARRAY$02,$38,$04,$02($BAC9-$BADA-$01-$10){,,,$24}(tile-c7)
  $C582,$03 Tile #N$C8 at #N($90),#N$34.
. #UDGARRAY$02,$38,$04,$02($BADB-$BAEC-$01-$10){,,,$24}(tile-c8)
  $C585,$03 Tile #N$C9 at #N($20),#N$4C.
. #UDGARRAY$02,$38,$04,$02($BAED-$BAEE-$01){,,,$10}(tile-c9)
  $C588,$03 Tile #N$CA at #N($30),#N$4B.
. #UDGARRAY$02,$38,$04,$02($BAF5-$BAF6-$01){,,,$14}(tile-ca)
  $C58B,$03 Tile #N$CB at #N($20),#N$28.
. #UDGARRAY$05,$38,$04,$05($BAFF-$BB7B-$01-$28)(tile-cb)
  $C58E,$03 Tile #N$CC at #N($48),#N$3A.
. #UDGARRAY$02,$38,$04,$02($BB9F-$BBC0-$01-$10){,,,$4C}(tile-cc)
  $C591,$03 Tile #N$CD at #N($48),#N$30.
. #UDGARRAY$03,$38,$04,$03($BBC5-$BBC7-$01){,,,$1C}(tile-cd)
  $C594,$03 Tile #N$CE at #N($10),#N$30.
. #UDGARRAY$02,$38,$04,$02($BBDA-$BBEB-$01-$10){,,,$2C}(tile-ce)
  $C597,$03 Tile #N$CF at #N($60),#N$31.
. #UDGARRAY$01,$38,$04,$01($BBF0){,,,$14}(tile-cf)
  $C59A,$01 Terminator.
N $C59B Room #N$4C: Helicopter cockpit.
  $C59B,$03 Tile #N$D0 at #N($38),#N$40.
. #UDGARRAY$01,$38,$04,$01($BBF5-$BBFD-$01-$08)(tile-d0)
  $C59E,$03 Tile #N$D1 at #N($00),#N$01.
. #UDGARRAY$08,$38,$04,$08($BC05-$BC0C-$01){,,,$18}(tile-d1)
  $C5A1,$03 Tile #N$D2 at #N($70),#N$01.
. #UDGARRAY$06,$38,$04,$06($BC35-$BC3A-$01){,,,$18}(tile-d2)
  $C5A4,$03 Tile #N$D3 at #N($10),#N$37.
. #UDGARRAY$06,$38,$04,$06($BC59-$BC5E-$01){,,,$14}(tile-d3)
  $C5A7,$03 Tile #N$D4 at #N($40),#N$34.
. #UDGARRAY$05,$38,$04,$05($BC77-$BC7B-$01)(tile-d4)
  $C5AA,$03 Tile #N$D5 at #N($68),#N$37.
. #UDGARRAY$05,$38,$04,$05($BC9F-$BCA3-$01){,,,$14}(tile-d5)
  $C5AD,$01 Terminator.
N $C5AE Room #N$4D: First truck.
  $C5AE,$03 Tile #N$D6 at #N($00),#N$10.
. #UDGARRAY$05,$38,$04,$05($BCB8-$BD84-$01-$28){,,,$A8}(tile-d6)
  $C5B1,$03 Tile #N$D7 at #N($28),#N$10.
. #UDGARRAY$04,$38,$04,$04($BD8A-$BE4D-$01-$20){,,,$D4}(tile-d7)
  $C5B4,$03 Tile #N$D8 at #N($48),#N$0E.
. #UDGARRAY$03,$38,$04,$03($BE5E-$BEF0-$01-$18){,,,$C4}(tile-d8)
  $C5B7,$03 Tile #N$D9 at #N($60),#N$1A.
. #UDGARRAY$02,$38,$04,$02($BEF1-$BF32-$01-$10){,,,$8C}(tile-d9)
  $C5BA,$03 Tile #N$DA at #N($70),#N$1B.
. #UDGARRAY$04,$38,$04,$04($BF37-$BFDA-$01-$20){,,,$A8}(tile-da)
  $C5BD,$03 Tile #N$DB at #N($90),#N$29.
. #UDGARRAY$02,$38,$04,$02($BFDF-$C000-$01-$10){,,,$54}(tile-db)
  $C5C0,$01 Terminator.
N $C5C1 Room #N$4E: Van.
  $C5C1,$03 Tile #N$DC at #N($20),#N$24.
. #UDGARRAY$03,$38,$04,$03($C009-$C053-$01-$18){,,,$64}(tile-dc)
  $C5C4,$03 Tile #N$DD at #N($38),#N$18.
. #UDGARRAY$06,$38,$04,$06($C054-$C119-$01-$30){,,,$84}(tile-dd)
  $C5C7,$03 Tile #N$DE at #N($68),#N$18.
. #UDGARRAY$03,$38,$04,$03($C11A-$C17C-$01-$18){,,,$94}(tile-de)
  $C5CA,$01 Terminator.
N $C5CB Room #N$4F: Crowd of zombies.
  $C5CB,$03 Tile #N$DF at #N($00),#N$1A.
. #UDGARRAY$05,$38,$04,$05($C189-$C1B5-$01-$28){,,,$38}(tile-df)
  $C5CE,$03 Tile #N$DF at #N($28),#N$1A.
. #UDGARRAY$05,$38,$04,$05($C189-$C1B5-$01-$28){,,,$38}(tile-df)
  $C5D1,$03 Tile #N$DF at #N($50),#N$1A.
. #UDGARRAY$05,$38,$04,$05($C189-$C1B5-$01-$28){,,,$38}(tile-df)
  $C5D4,$03 Tile #N$DF at #N($78),#N$1A.
. #UDGARRAY$05,$38,$04,$05($C189-$C1B5-$01-$28){,,,$38}(tile-df)
  $C5D7,$03 Tile #N$E0 at #N($00),#N$28.
. #UDGARRAY$04,$38,$04,$04($C1CF-$C272-$01-$20){,,,$A4}(tile-e0)
  $C5DA,$03 Tile #N$E0 at #N($20),#N$28.
. #UDGARRAY$04,$38,$04,$04($C1CF-$C272-$01-$20){,,,$A4}(tile-e0)
  $C5DD,$03 Tile #N$E0 at #N($40),#N$28.
. #UDGARRAY$04,$38,$04,$04($C1CF-$C272-$01-$20){,,,$A4}(tile-e0)
  $C5E0,$03 Tile #N$E0 at #N($60),#N$28.
. #UDGARRAY$04,$38,$04,$04($C1CF-$C272-$01-$20){,,,$A4}(tile-e0)
  $C5E3,$03 Tile #N$E0 at #N($80),#N$28.
. #UDGARRAY$04,$38,$04,$04($C1CF-$C272-$01-$20){,,,$A4}(tile-e0)
  $C5E6,$01 Terminator.
N $C5E7 Room #N$50: Second truck cab.
  $C5E7,$03 Tile #N$C7 at #N($00),#N$34.
. #UDGARRAY$02,$38,$04,$02($BAC9-$BADA-$01-$10){,,,$24}(tile-c7)
  $C5EA,$03 Tile #N$C8 at #N($90),#N$34.
. #UDGARRAY$02,$38,$04,$02($BADB-$BAEC-$01-$10){,,,$24}(tile-c8)
  $C5ED,$03 Tile #N$C9 at #N($20),#N$4C.
. #UDGARRAY$02,$38,$04,$02($BAED-$BAEE-$01){,,,$10}(tile-c9)
  $C5F0,$03 Tile #N$CA at #N($30),#N$4B.
. #UDGARRAY$02,$38,$04,$02($BAF5-$BAF6-$01){,,,$14}(tile-ca)
  $C5F3,$03 Tile #N$CB at #N($20),#N$28.
. #UDGARRAY$05,$38,$04,$05($BAFF-$BB7B-$01-$28)(tile-cb)
  $C5F6,$03 Tile #N$CC at #N($48),#N$3A.
. #UDGARRAY$02,$38,$04,$02($BB9F-$BBC0-$01-$10){,,,$4C}(tile-cc)
  $C5F9,$03 Tile #N$CD at #N($48),#N$30.
. #UDGARRAY$03,$38,$04,$03($BBC5-$BBC7-$01){,,,$1C}(tile-cd)
  $C5FC,$03 Tile #N$CE at #N($10),#N$30.
. #UDGARRAY$02,$38,$04,$02($BBDA-$BBEB-$01-$10){,,,$2C}(tile-ce)
  $C5FF,$03 Tile #N$CF at #N($60),#N$31.
. #UDGARRAY$01,$38,$04,$01($BBF0){,,,$14}(tile-cf)
  $C602,$01 Terminator.
N $C603 Room #N$51: Third truck cab.
  $C603,$03 Tile #N$C7 at #N($00),#N$34.
. #UDGARRAY$02,$38,$04,$02($BAC9-$BADA-$01-$10){,,,$24}(tile-c7)
  $C606,$03 Tile #N$C8 at #N($90),#N$34.
. #UDGARRAY$02,$38,$04,$02($BADB-$BAEC-$01-$10){,,,$24}(tile-c8)
  $C609,$03 Tile #N$C9 at #N($20),#N$4C.
. #UDGARRAY$02,$38,$04,$02($BAED-$BAEE-$01){,,,$10}(tile-c9)
  $C60C,$03 Tile #N$CA at #N($30),#N$4B.
. #UDGARRAY$02,$38,$04,$02($BAF5-$BAF6-$01){,,,$14}(tile-ca)
  $C60F,$03 Tile #N$CB at #N($20),#N$28.
. #UDGARRAY$05,$38,$04,$05($BAFF-$BB7B-$01-$28)(tile-cb)
  $C612,$03 Tile #N$CC at #N($48),#N$3A.
. #UDGARRAY$02,$38,$04,$02($BB9F-$BBC0-$01-$10){,,,$4C}(tile-cc)
  $C615,$03 Tile #N$CD at #N($48),#N$30.
. #UDGARRAY$03,$38,$04,$03($BBC5-$BBC7-$01){,,,$1C}(tile-cd)
  $C618,$03 Tile #N$CE at #N($10),#N$30.
. #UDGARRAY$02,$38,$04,$02($BBDA-$BBEB-$01-$10){,,,$2C}(tile-ce)
  $C61B,$03 Tile #N$CF at #N($60),#N$31.
. #UDGARRAY$01,$38,$04,$01($BBF0){,,,$14}(tile-cf)
  $C61E,$01 Terminator.
N $C61F Room #N$52: Second truck.
  $C61F,$03 Tile #N$D6 at #N($00),#N$10.
. #UDGARRAY$05,$38,$04,$05($BCB8-$BD84-$01-$28){,,,$A8}(tile-d6)
  $C622,$03 Tile #N$D7 at #N($28),#N$10.
. #UDGARRAY$04,$38,$04,$04($BD8A-$BE4D-$01-$20){,,,$D4}(tile-d7)
  $C625,$03 Tile #N$D8 at #N($48),#N$0E.
. #UDGARRAY$03,$38,$04,$03($BE5E-$BEF0-$01-$18){,,,$C4}(tile-d8)
  $C628,$03 Tile #N$D9 at #N($60),#N$1A.
. #UDGARRAY$02,$38,$04,$02($BEF1-$BF32-$01-$10){,,,$8C}(tile-d9)
  $C62B,$03 Tile #N$DA at #N($70),#N$1B.
. #UDGARRAY$04,$38,$04,$04($BF37-$BFDA-$01-$20){,,,$A8}(tile-da)
  $C62E,$03 Tile #N$DB at #N($90),#N$29.
. #UDGARRAY$02,$38,$04,$02($BFDF-$C000-$01-$10){,,,$54}(tile-db)
  $C631,$01 Terminator.
N $C632 Room #N$53: Third truck.
  $C632,$03 Tile #N$D6 at #N($00),#N$10.
. #UDGARRAY$05,$38,$04,$05($BCB8-$BD84-$01-$28){,,,$A8}(tile-d6)
  $C635,$03 Tile #N$D7 at #N($28),#N$10.
. #UDGARRAY$04,$38,$04,$04($BD8A-$BE4D-$01-$20){,,,$D4}(tile-d7)
  $C638,$03 Tile #N$D8 at #N($48),#N$0E.
. #UDGARRAY$03,$38,$04,$03($BE5E-$BEF0-$01-$18){,,,$C4}(tile-d8)
  $C63B,$03 Tile #N$D9 at #N($60),#N$1A.
. #UDGARRAY$02,$38,$04,$02($BEF1-$BF32-$01-$10){,,,$8C}(tile-d9)
  $C63E,$03 Tile #N$DA at #N($70),#N$1B.
. #UDGARRAY$04,$38,$04,$04($BF37-$BFDA-$01-$20){,,,$A8}(tile-da)
  $C641,$03 Tile #N$DB at #N($90),#N$29.
. #UDGARRAY$02,$38,$04,$02($BFDF-$C000-$01-$10){,,,$54}(tile-db)
  $C644,$01 Terminator.

u $C645
D $C645 Would start the game at #R$C686, without the setup in #R$C649.
C $C645,$01 No operation.
C $C646,$03 Jump to #R$C686.

c $C649 Initialise Game
@ $C649 label=Initialise_Game
D $C649 Runs once after the game has loaded. Copies the starting position of
. every object to #R$5D00, and the four portraits from the screen to #R$5B00.
  $C649,$01 Disable interrupts.
N $C64A Copy the location, co-ordinates and flags of every object, so that they
. can be put back for each new game.
  $C64A,$02 Set a counter in #REGa for all #N$6F objects.
  $C64C,$03 Point #REGhl at the objects at #R$F420.
  $C64F,$03 Point #REGde at the copy at #R$5D00.
@ $C652 label=Initialise_Game_CopyObjects_Loop
  $C652,$02 Copy the location of the object.
  $C654,$03 Skip the size and the graphic, as these never change.
  $C657,$06 Copy the co-ordinates and the flags.
  $C65D,$01 Decrease the objects counter by one.
  $C65E,$02 Jump back to #R$C652 until every object has been copied.
N $C660 Next, copy the four portraits which are part of the screen that was
. loaded from the tape.
  $C660,$02 Set a counter in #REGc for the #N$04 portraits.
  $C662,$03 Point #REGde at #R$5B00.
  $C665,$03 Point #REGhl at #N$4003 (screen buffer).
@ $C668 label=Initialise_Game_CopyPortrait
  $C668,$01 Stash the screen position of the portrait on the stack.
  $C669,$02 Set a counter in #REGb for the #N$20 rows of the portrait.
@ $C66B label=Initialise_Game_CopyPortrait_Row
  $C66B,$02 Stash the counters and the screen position on the stack.
  $C66D,$02 Set a counter in #REGb for the #N$04 bytes in each row.
@ $C66F label=Initialise_Game_CopyPortrait_Byte
  $C66F,$01 Fetch a byte of the portrait from the screen.
  $C670,$02,b$01 Flip all of the bits.
  $C672,$01 Write the byte to the portraits buffer.
  $C673,$02 Move on to the next byte of the screen and the buffer.
  $C675,$02 Decrease the byte counter by one and loop back to #R$C66F until the
. row is copied.
  $C677,$01 Restore the screen position from the stack.
  $C678,$03 Call #R$D826 to move down one row.
  $C67B,$01 Restore the counters from the stack.
  $C67C,$02 Decrease the row counter by one and loop back to #R$C66B until the
. portrait is copied.
  $C67E,$01 Restore the screen position of the portrait from the stack.
  $C67F,$04 Move right by #N$04 bytes to the next portrait.
  $C683,$01 Decrease the portraits counter by one.
  $C684,$02 Jump back to #R$C668 until all four portraits have been copied.
E $C649 Continue on to #R$C686.

c $C686 Run Game
@ $C686 label=Run_Game
D $C686 Starts a new game, and then runs it until the player wins, loses or
. loads a saved game.
  $C686,$01 Disable interrupts.
  $C687,$03 Set the border to #INK$00.
  $C68A,$03 Reset the stack pointer to #N$FFFF.
  $C68D,$03 Call #R$D110.
N $C690 This is also used after loading or saving, and when a character dies.
@ $C690 label=Run_Game_LoadCharacter
  $C690,$03 Call #R$DCD4.
N $C693 Every time the character enters a room, or something in it changes, the
. whole room is drawn again.
@ $C693 label=Run_Game_DrawRoom
  $C693,$03 Reset the stack pointer to #N$FFFF.
  $C696,$07 Write #N$00 to;
. #LIST
. { *#R$E416 }
. { *#R$E413 }
. LIST#
  $C69D,$01 Wait for the next interrupt, so that the pointer is removed.
  $C69E,$04 Fetch the current room from the map using *#R$E3CD.
  $C6A2,$03 Write the room to *#R$E3D2.
N $C6A5 The roof (room #N$3E) is drawn as the van (room #N$4E) while the
. character is using the binoculars (#N$18).
  $C6A5,$04 Jump to #R$C6B4 if the room is not #N$3E.
  $C6A9,$05 Fetch *#R$E3E4 and compare it with #N$18.
  $C6AE,$02 Set the room to draw to #N$3E.
  $C6B0,$02 Jump to #R$C6B4 if the binoculars (#N$18) aren't being used.
  $C6B2,$02 Set the room to draw to #N$4E.
N $C6B4 Build the room in #R$EA20, where the player can't see it being drawn.
@ $C6B4 label=Run_Game_BuildRoom
  $C6B4,$02 Stash the room to draw and the map pointer on the stack.
  $C6B6,$03 Call #R$D226.
  $C6B9,$03 Call #R$D06C.
  $C6BC,$01 Restore the map pointer from the stack.
  $C6BD,$05 Write #N$01 to *#R$E404, so that everything is drawn to the buffer.
  $C6C2,$01 Restore the room to draw from the stack.
  $C6C3,$03 Call #R$DAC4.
  $C6C6,$07 Call #R$DC0C if the current character is still alive.
  $C6CD,$04 Write #N$00 to *#R$E404, so that everything is drawn to the screen
. again.
N $C6D1 The room is ready, so show it to the player.
  $C6D1,$03 Call #R$D0E3.
  $C6D4,$03 Call #R$D0C7.
  $C6D7,$03 Call #R$DD7D.
  $C6DA,$05 Write #N$01 to *#R$E413 to show the pointer.
  $C6DF,$01 Wait for the next interrupt.
N $C6E0 #HTML(#AUDIO0(click.wav)(#INCLUDE(Click)))
  $C6E0,$04 Play the "click" sound (#N$00) using #R$D60D.
N $C6E4 Fire isn't being pressed, so the next press of it can be used.
@ $C6E4 label=Run_Game_ClearFireHeld
  $C6E4,$04 Write #N$00 to *#R$E3FB.
N $C6E8 Everything from here runs over and over while the character is in the
. room.
@ $C6E8 label=Run_Game_Loop
  $C6E8,$06 Jump back to #R$C693 if *#R$E416 shows that the room needs to be
. drawn again.
N $C6EE See #POKE(infinite_time,Infinite Time).
  $C6EE,$07 Jump to #R$C6FC if the hour in *#R$E3C2 is #N$10.
  $C6F5,$07 Jump to #R$C70A if fewer than #N$04 characters have died.
N $C6FC The player has either run out of time, or everyone is dead.
@ $C6FC label=Run_Game_Lost
  $C6FC,$06 Show "#STR$E1D5" using #R$D556, and wait for ENTER.
N $C702 Hide the pointer and start again.
@ $C702 label=Run_Game_Restart
  $C702,$04 Write #N$00 to *#R$E413.
  $C706,$01 Wait for the next interrupt.
  $C707,$03 Jump back to #R$C686.
N $C70A The game carries on, so test if the player has won.
@ $C70A label=Run_Game_TestWon
  $C70A,$08 Jump to #R$D574 if *#R$E408 is #N$03.
  $C712,$03 Call #R$D531.
N $C715 The rest of the updates are only for a character who is alive.
  $C715,$06 Jump to #R$C74A if *#R$E3DA is #N$00.
  $C71B,$01 Wait for the next interrupt.
  $C71C,$03 Call #R$D2A3.
  $C71F,$03 Jump back to #R$C693 if a zombie has just appeared, to draw it.
  $C722,$03 Call #R$DBE6.
  $C725,$03 Call #R$D3FE.
  $C728,$03 Call #R$DCCD.
  $C72B,$03 Call #R$D390.
  $C72E,$06 Jump to #R$C74A if the character survived all of that.
N $C734 The character has just died. Their items are dropped, and their body is
. left in the room as another object.
  $C734,$03 Call #R$CE6F.
  $C737,$03 Copy the character number into #REGde.
  $C73A,$03 Point #REGhl at #R$F4CF (#N$19).
  $C73D,$02 Set a counter in #REGa for the #N$07 bytes of each object.
@ $C73F label=Run_Game_FindBody_Loop
  $C73F,$01 Add the character number to the address.
  $C740,$01 Decrease the counter by one.
  $C741,$02 Jump back to #R$C73F until #REGhl points at the body for this
. character.
  $C743,$01 Write the current room as the location of the body.
  $C744,$03 Call #R$DCCD.
  $C747,$03 Jump back to #R$C690.
N $C74A Now see what the player is doing.
@ $C74A label=Run_Game_TestFire
  $C74A,$03 Call #R$D9F2.
  $C74D,$07 Jump back to #R$C6E4 if *#R$E3E7 shows that fire is not being
. pressed.
  $C754,$07 Jump back to #R$C6E8 if *#R$E3FB shows that this press has already
. been used.
  $C75B,$04 Write #N$01 to *#R$E3FB.
  $C75F,$03 Call #R$C7D3.
N $C762 If the pointer is on this part of the screen then offer to start a new
. game.
  $C762,$07 Jump to #R$C794 if *#R$E3EB is less than #N$40.
  $C769,$04 Jump to #R$C794 if *#R$E3EB is #N$50 or more.
  $C76D,$07 Jump to #R$C794 if *#R$E3EC is less than #N$A8.
N $C774 Start (or repeat) the message.
@ $C774 label=Run_Game_AskNewGame
  $C774,$06 Write #R$E2C0 to *#R$E405.
N $C77A Wait for the player to choose.
@ $C77A label=Run_Game_AskNewGame_Loop
  $C77A,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$FE | SHIFT | Z | X | C | V }
. TABLE#
  $C77E,$02,b$01 Keep only bit 3 ("C").
  $C780,$02 Jump to #R$C794 if "C" was pressed, to continue with the game.
  $C782,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $C786,$02,b$01 Keep only bit 0 (ENTER).
  $C788,$02 Jump to #R$C7AD if ENTER was pressed.
  $C78A,$08 Jump back to #R$C77A unless the message has finished.
  $C792,$02 Jump back to #R$C774 to start the message again.
N $C794 Act on the result from #R$C7D3.
@ $C794 label=Run_Game_HandleAction
  $C794,$01 Fetch the action code.
  $C795,$05 Jump back to #R$C693 if the room needs to be drawn again.
  $C79A,$05 Jump back to #R$C6E8 if there is nothing else to do.
  $C79F,$05 Jump back to #R$C690 if a game has been loaded or saved.
N $C7A4 Anything else is a direction to move in.
  $C7A4,$03 Call #R$CEFB.
  $C7A7,$03 Jump back to #R$C693 if the character has moved to another room.
  $C7AA,$03 Jump back to #R$C6E8.
N $C7AD The player chose a new game.
@ $C7AD label=Run_Game_NewGame
  $C7AD,$03 Jump back to #R$C702.

c $C7B0 Leave Rope
@ $C7B0 label=Leave_Rope
D $C7B0 The character is climbing down from the current room, which needs the
. rope (#N$1E) to be held. This leaves the rope behind in the room, and takes
. one from the number of items being carried.
  $C7B0,$02 Stash the directions and the map pointer on the stack.
  $C7B2,$03 Call #R$CE68.
  $C7B5,$04 Copy the current room from *#R$E3D2 into #REGc.
  $C7B9,$03 Point #REGhl at #R$F4F2 (#N$1E).
  $C7BC,$03 Call #R$C7C8.
  $C7BF,$03 Call #R$DCCD.
  $C7C2,$03 Call #R$DCD4.
  $C7C5,$02 Restore the map pointer and the directions from the stack.
  $C7C7,$01 Return.

c $C7C8 Place Object
@ $C7C8 label=Place_Object
D $C7C8 Puts an object on the floor of a room, by setting its location and its
. co-ordinates.
R $C7C8 HL Pointer to the object data
R $C7C8 C Location to move the object to
  $C7C8,$01 Write the new location of the object.
  $C7C9,$04 Skip the size and the graphic.
  $C7CD,$02 Set the horizontal position to #N$48.
  $C7CF,$03 Set the vertical position to #N$40.
  $C7D2,$01 Return.

c $C7D3 Handler: Pointer Action
@ $C7D3 label=Handler_Pointer_Action
D $C7D3 Works out what the player has pressed fire on. This is either a zombie,
. an object in the room or part of the control panel.
R $C7D3 O:C #N$80 to redraw the room, #N$81 for no change, #N$82 if a game was loaded or saved, or else the direction to move in
  $C7D3,$07 Jump to #R$CB29 if the current character is dead, as they can only
. use the control panel.
  $C7DA,$04 Fetch the position of the pointer from *#R$E3EB.
  $C7DE,$08 Make the position relative to the top left of the play area, which
. is #N$08 pixels across and #N$28 pixels down.
  $C7E6,$03 Point #REGhl at *#R$E3E1.
  $C7E9,$04 Jump to #R$C84B if there is no zombie.
N $C7ED There is a zombie, so test if the pointer is on its head.
  $C7ED,$05 Jump to #R$C84B if the pointer is too far to the left.
  $C7F2,$04 Jump to #R$C84B if the pointer is too far to the right.
  $C7F6,$05 Jump to #R$C84B if the pointer is too high.
  $C7FB,$04 Jump to #R$C84B if the pointer is too low.
N $C7FF The rifle (#N$09), the pistol (#N$0A) and the revolver (#N$0B) need just
. one shot.
  $C7FF,$07 Jump to #R$C83D if *#R$E3E4 is less than #N$09.
  $C806,$04 Jump to #R$C83D if *#R$E3E4 isn't one of the guns.
N $C80A #HTML(#AUDIO0(gunshot.wav)(#INCLUDE(Gunshot)))
  $C80A,$05 Play the "gunshot" sound (#N$07) using #R$D60D.
N $C80F The zombie is dead. Its body becomes an object which can be moved, so
. look for one which isn't being used yet.
@ $C80F label=Handler_Pointer_Action_KillZombie
  $C80F,$02 Write #N$00 to *#R$E3E1.
  $C811,$03 Point #REGhl at #R$F507 (#N$21).
  $C814,$02 Set a counter in #REGc for the #N$02 groups of bodies.
  $C816,$02 Set a counter in #REGb for the #N$0A bodies in the first group.
@ $C818 label=Handler_Pointer_Action_FindBody_Loop
  $C818,$04 Jump to #R$C82B if this body is already being used.
  $C81C,$04 Write the current room from *#R$E3D2 as the location of the body.
  $C820,$04 Skip the size and the graphic.
  $C824,$02 Set the horizontal position to #N$08.
  $C826,$03 Set the vertical position to #N$40.
  $C829,$02 Jump to #R$C83A.
N $C82B This body is being used, so try the next one.
@ $C82B label=Handler_Pointer_Action_NextBody
  $C82B,$05 Move on to the next object using #R$D959.
  $C830,$02 Decrease the bodies counter by one and loop back to #R$C818 until
. the group is finished.
  $C832,$03 Point #REGhl at #R$F62D (#N$4B).
  $C835,$02 Set a counter in #REGb for the #N$24 bodies in the second group.
  $C837,$01 Decrease the groups counter by one.
  $C838,$02 Jump back to #R$C818 if there is another group to search.
N $C83A The zombie has to be removed from the screen.
@ $C83A label=Handler_Pointer_Action_BodyPlaced
  $C83A,$03 Return with #N$80 in #REGc, to draw the room again.
N $C83D Without a gun, it takes a few hits to kill the zombie.
N $C83D #HTML(#AUDIO0(hit-zombie.wav)(#INCLUDE(HitZombie)))
@ $C83D label=Handler_Pointer_Action_HitZombie
  $C83D,$05 Play the "hit zombie" sound (#N$06) using #R$D60D.
  $C842,$04 Subtract #N$32 from *#R$E3E1.
  $C846,$02 Jump back to #R$C80F if that was the last of its strength.
  $C848,$03 Return with #N$81 in #REGc, as nothing on the screen has changed.
N $C84B The pointer isn't on a zombie, so see if it's on one of the objects in
. the room.
@ $C84B label=Handler_Pointer_Action_TestObjects
  $C84B,$04 Fetch the current room from the map using *#R$E3CD.
  $C84F,$02 Set the object number in #REGb to #N$00.
  $C851,$04 Point #REGix at #R$F420.
@ $C855 label=Handler_Pointer_Action_TestObject
  $C855,$02 Stash the object number, the room and the pointer position on the
. stack.
  $C857,$07 Jump to #R$CB07 if this object is somewhere else.
  $C85E,$07 Jump to #R$CB07 if the pointer is to the left of the object.
  $C865,$07 Jump to #R$CB07 if the pointer is above the object.
  $C86C,$04 Fetch the size of the object, and keep a copy in #REGl.
  $C870,$01 Move the width into bits 3-6, which is the same as multiplying it by
. #N$08.
  $C871,$02,b$01 Keep only bits 3-7.
  $C873,$07 Jump to #R$CB07 if the pointer is to the right of the object.
  $C87A,$04 Multiply the height by #N$08.
  $C87E,$02,b$01 Keep only bits 3-5.
  $C880,$07 Jump to #R$CB07 if the pointer is below the object.
N $C887 The pointer is on this object.
  $C887,$03 Fetch the flags of the object.
  $C88A,$07 Jump to #R$C908 if *#R$E3FF shows that the player isn't putting
. something down.
N $C891 The player is putting down the held object, which might be into a
. container.
  $C891,$06 Write #R$DE41 to *#R$E3DF, to change the pointer back to an arrow.
  $C897,$04 Write #N$00 to *#R$E3FF.
N $C89B The video recorder (#N$30) can only have the video cassette (#N$11) put
. into it.
  $C89B,$05 Jump to #R$C8A8 if this isn't the video recorder (#N$30).
  $C8A0,$08 Jump to #R$CB07 if the held object in *#R$E3D6 isn't the video
. cassette (#N$11).
N $C8A8 Only an open container can have something put into it.
@ $C8A8 label=Handler_Pointer_Action_TestContainer
  $C8A8,$05 Jump to #R$CB07 if the object is closed.
  $C8AD,$05 Jump to #R$CB07 if the object isn't a container.
N $C8B2 The fuse box (#N$05) gives an electric shock, unless the fuse (#N$17) is
. being put into it while using the gloves (#N$13).
  $C8B2,$05 Jump to #R$C8E3 if this isn't the fuse box (#N$05).
  $C8B7,$08 Jump to #R$C8C7 if the held object in *#R$E3D6 isn't the fuse
. (#N$17).
  $C8BF,$08 Jump to #R$C8E3 if *#R$E3E4 is the gloves (#N$13).
N $C8C7 Flash the border, and take #N$06 from the health level.
@ $C8C7 label=Handler_Pointer_Action_ElectricShock
  $C8C7,$01 Wait for the next interrupt.
  $C8C8,$04 Set the border to #INK$07.
  $C8CC,$02 Wait for two more interrupts.
N $C8CE #HTML(#AUDIO0(electric-shock.wav)(#INCLUDE(ElectricShock)))
  $C8CE,$05 Play the "electric shock" sound (#N$05) using #R$D60D.
  $C8D3,$03 Set the border to #INK$00.
  $C8D6,$03 Point #REGde at *#R$E3DA.
  $C8D9,$02 Set a counter in #REGb of #N$06.
@ $C8DB label=Handler_Pointer_Action_ElectricShock_Loop
  $C8DB,$03 Call #R$DA4C.
  $C8DE,$02 Decrease the counter by one and loop back to #R$C8DB until it
. reaches zero.
  $C8E0,$03 Jump to #R$CB07.
N $C8E3 Nothing is stopping it, so the held object goes into the container.
@ $C8E3 label=Handler_Pointer_Action_FillContainer
  $C8E3,$03 Call #R$CE68.
  $C8E6,$01 Fetch the number of the container.
  $C8E7,$02,b$01 Set bit 7, which marks the location as being inside an object.
  $C8E9,$04 Write this to the location of the held object using *#R$E3D4.
  $C8ED,$02 Fetch the size of the held object into #REGc.
  $C8EF,$03 Move on to the horizontal position of the held object.
N $C8F2 Work out where to draw it on the control panel, as larger objects start
. further to the left and higher up.
  $C8F2,$02 Set the horizontal position to #N$A8.
  $C8F4,$04 Jump to #R$C8FA if the held object is less than #N$04 bytes wide.
  $C8F8,$02 Set the horizontal position to #N$A0 instead.
N $C8FA Store the horizontal position, then do the same for the vertical one.
@ $C8FA label=Handler_Pointer_Action_SetContainerColumn
  $C8FA,$01 Write the horizontal position.
  $C8FB,$01 Move on to the vertical position.
  $C8FC,$02 Set the vertical position to #N$68.
  $C8FE,$04 Jump to #R$C904 if the held object is less than #N$04 characters
. high.
  $C902,$02 Set the vertical position to #N$60 instead.
N $C904 Finish off by storing the vertical position.
@ $C904 label=Handler_Pointer_Action_SetContainerRow
  $C904,$01 Write the vertical position.
  $C905,$03 Jump to #R$CAEF.
N $C908 The player isn't putting anything down, so they want to use this object.
. The ignitions (#N$32-#N$34) are locked, and each has its own key.
@ $C908 label=Handler_Pointer_Action_TestLocks
  $C908,$03 Point #REGhl at #R$F54D (#N$2B).
  $C90B,$05 Jump to #R$C91E if this is the first truck ignition (#N$32).
  $C910,$03 Point #REGhl at #R$F554 (#N$2C).
  $C913,$04 Jump to #R$C91E if this is the second truck ignition (#N$33).
  $C917,$03 Point #REGhl at #R$F55B (#N$2D).
  $C91A,$04 Jump to #R$C93A if this isn't the third truck ignition (#N$34).
N $C91E Test if the current character has the key.
@ $C91E label=Handler_Pointer_Action_UseKey
  $C91E,$05 Convert *#R$E3E6 into the location for objects which the character
. is holding.
  $C923,$04 Jump to #R$CB24 if the key is somewhere else.
  $C927,$03 Fetch the flags of the object.
  $C92A,$02,b$01 Flip bits 0 and 7 to lock or unlock it.
  $C92C,$03 Write the flags back to the object.
  $C92F,$03 Jump to #R$CB24 if there are no flags left.
N $C932 #HTML(#AUDIO0(turn-key.wav)(#INCLUDE(TurnKey)))
  $C932,$05 Play the "turn key" sound (#N$02) using #R$D60D.
  $C937,$03 Jump to #R$CB1F.
N $C93A The computer (#N$3E) is only here to give the player a clue.
@ $C93A label=Handler_Pointer_Action_TestFuseHint
  $C93A,$04 Jump to #R$C947 if this isn't the computer (#N$3E).
  $C93E,$06 Write #R$E2F8 to *#R$E405.
  $C944,$03 Jump to #R$CB24.
N $C947 The helicopter control stick (#N$2F) is the way out. The player needs
. the key and some fuel, and all of the punks have to be cleared.
@ $C947 label=Handler_Pointer_Action_TestEscape
  $C947,$04 Jump to #R$C986 if this isn't the helicopter control stick (#N$2F).
  $C94B,$06 Convert *#R$E3E6 into the location for objects which the character
. is holding, and keep it in #REGe.
  $C951,$03 Point #REGhl at #R$E19D.
  $C954,$06 Jump to #R$C980 if the helicopter key (#N$43) isn't being held by
. the current character.
  $C95A,$03 Point #REGhl at #R$E1AE.
  $C95D,$07 Jump to #R$C980 if bit 7 of *#R$F599 isn't set, as there is no fuel.
  $C964,$03 Point #REGhl at #R$E1BA.
  $C967,$08 Jump to #R$C980 if *#R$E408 is not #N($02), as there are still some
. punks left.
N $C96F The player has done it!
  $C96F,$05 Write #N$4F to *#R$E3D2.
  $C974,$06 Write #R$E098 to *#R$E3CD.
  $C97A,$03 Write #N$03 to *#R$E408.
  $C97D,$03 Point #REGhl at #R$E18F.
N $C980 Show whichever message was chosen.
@ $C980 label=Handler_Pointer_Action_ShowEscapeMessage
  $C980,$03 Write the message pointer to *#R$E405.
  $C983,$03 Jump to #R$CB1F.
N $C986 The pedals (#N$46-#N$48) move the trucks, which are used to block the
. doors. Each can only be used once, and only after it has been unlocked.
@ $C986 label=Handler_Pointer_Action_TestTrucks
  $C986,$03 Point #REGhl at *#R$E40A.
  $C989,$04 Jump to #R$C9BC if this is the first truck pedal (#N$46).
  $C98D,$04 Jump to #R$C9E0 if this is the second truck pedal (#N$47).
  $C991,$04 Jump to #R$C9BE if this isn't the third truck pedal (#N$48).
  $C995,$04 Jump to #R$C9BE if this door is already blocked.
  $C999,$03 Fetch *#R$F592.
  $C99C,$02,b$01 Keep only bit 0.
  $C99E,$02 Jump to #R$C9BE if it is still locked.
N $C9A0 Move the truck and the character down by one row on the map, and
. change the rooms and the exits to match.
  $C9A0,$04 Increase *#R$E3D1 by one.
  $C9A4,$05 Write #N$47 to *#R$DEB9.
  $C9A9,$05 Write #N$53 to *#R$DEC1.
  $C9AE,$05 Write #N$2F to *#R$DFF0.
  $C9B3,$02 Set the bit for this door in #REGe.
  $C9B5,$02 Set the distance to move on the map in #REGa, which is #N$08 for one
. row.
  $C9B7,$03 Point #REGhl at #R$E08C.
  $C9BA,$02 Jump to #R$CA07.
N $C9BC The first truck pedal (#N$46) was used.
@ $C9BC label=Handler_Pointer_Action_FirstTruck
  $C9BC,$02 Test if this door is already blocked.
N $C9BE All of the other objects come here too, with the zero flag reset so that
. they go on to the next test. A locked third truck gets here with it set, so
. this moves the first truck instead. See #BUG(the_wrong_truck,The Wrong Truck).
@ $C9BE label=Handler_Pointer_Action_FirstTruck_Test
  $C9BE,$02 Jump to #R$CA20 if this isn't a truck which can be moved.
  $C9C0,$03 Fetch *#R$F584.
  $C9C3,$02,b$01 Keep only bit 0.
  $C9C5,$02 Jump to #R$CA20 if it is still locked.
N $C9C7 Move the truck and the character to the right by one column on the
. map.
  $C9C7,$04 Increase *#R$E3D0 by one.
  $C9CB,$07 Write #N$49 and #N$4D to *#R$DEEA and *#R$DEEB.
  $C9D2,$05 Write #N$33 to *#R$DFE3.
  $C9D7,$02 Set the bit for this door in #REGe.
  $C9D9,$02 Set the distance to move on the map in #REGa, which is #N$01 for one
. column.
  $C9DB,$03 Point #REGhl at #R$E080.
  $C9DE,$02 Jump to #R$CA07.
N $C9E0 The second truck pedal (#N$47) was used.
@ $C9E0 label=Handler_Pointer_Action_SecondTruck
  $C9E0,$04 Jump to #R$CA20 if this door is already blocked.
  $C9E4,$03 Fetch *#R$F58B.
  $C9E7,$02,b$01 Keep only bit 0.
  $C9E9,$02 Jump to #R$CA20 if it is still locked.
N $C9EB Move the truck and the character to the left by one column on the map.
  $C9EB,$04 Decrease *#R$E3D0 by one.
  $C9EF,$07 Write #N$52 and #N$47 to *#R$DECD and *#R$DECE.
  $C9F6,$05 Write #N$1B to *#R$DFEF.
  $C9FB,$05 Write #N$2F to *#R$E022.
  $CA00,$02 Set the bit for this door in #REGe.
  $CA02,$02 Set the distance to move on the map in #REGa, which is #N$FF to go
. back by one column.
  $CA04,$03 Point #REGhl at #R$E086.
N $CA07 All of the trucks finish off here.
@ $CA07 label=Handler_Pointer_Action_BlockDoor
  $CA07,$02 Move the link for the truck to its new place on the map.
  $CA09,$07 Set the bit for this door in *#R$E40A.
  $CA10,$01 Stash the pointer to the link on the stack.
  $CA11,$06 Write #R$E34B to *#R$E405.
N $CA17 #HTML(#AUDIO0(move-truck.wav)(#INCLUDE(MoveTruck)))
  $CA17,$05 Play the "move truck" sound (#N$03) using #R$D60D.
  $CA1C,$01 Restore the pointer to the link from the stack.
  $CA1D,$03 Jump to #R$CB24.
N $CA20 The power switch (#N$37) turns on the power, once the fuse (#N$17) has
. been put into the fuse box (#N$05).
@ $CA20 label=Handler_Pointer_Action_TestPower
  $CA20,$04 Jump to #R$CA3E if this isn't the power switch (#N$37).
  $CA24,$08 Jump to #R$CB1F if the fuse (#N$17) isn't inside the fuse box
. (#N$05).
  $CA2C,$05 Write #N$01 to *#R$E402.
  $CA31,$05 Write #N$80 to *#R$F5A7.
N $CA36 #HTML(#AUDIO0(press-button.wav)(#INCLUDE(PressButton)))
  $CA36,$05 Play the "press button" sound (#N$09) using #R$D60D.
  $CA3B,$03 Jump to #R$CB1F.
N $CA3E The bottles (#N$40) and the drink on the restaurant table (#N$41) raise
. the stamina level.
@ $CA3E label=Handler_Pointer_Action_TestDrinks
  $CA3E,$04 Jump to #R$CA46 if the bottles (#N$40) were used.
  $CA42,$04 Jump to #R$CA57 if this isn't the drink on the restaurant table
. (#N$41).
N $CA46 Choose the status level to raise.
@ $CA46 label=Handler_Pointer_Action_RaiseStamina
  $CA46,$03 Point #REGde at *#R$E3DB.
N $CA49 Raise the chosen status level by #N$02.
N $CA49 #HTML(#AUDIO0(eat-or-drink.wav)(#INCLUDE(EatOrDrink)))
@ $CA49 label=Handler_Pointer_Action_RaiseStatus
  $CA49,$05 Play the "eat or drink" sound (#N$04) using #R$D60D.
  $CA4E,$06 Call #R$DA52 twice.
  $CA54,$03 Jump to #R$CB24.
N $CA57 The hanging meat (#N$3F) and the food on the restaurant table (#N$42)
. raise the food level.
@ $CA57 label=Handler_Pointer_Action_TestFood
  $CA57,$04 Jump to #R$CA5F if this is the hanging meat (#N$3F).
  $CA5B,$04 Jump to #R$CA64 if this isn't the food on the restaurant table
. (#N$42).
N $CA5F Choose the status level to raise.
@ $CA5F label=Handler_Pointer_Action_RaiseFood
  $CA5F,$03 Point #REGde at *#R$E3D9.
  $CA62,$02 Jump back to #R$CA49.
N $CA64 The next two objects (#N$49 and #N$4A) are the up and down buttons
. inside the lift.
@ $CA64 label=Handler_Pointer_Action_TestLift
  $CA64,$04 Jump to #R$CA75 if this is the lift up button (#N$49).
  $CA68,$04 Jump to #R$CAA7 if this isn't the lift down button (#N$4A).
N $CA6C The lift is going down.
  $CA6C,$03 Set the distance to move on the map in #REGde, which goes back by
. #N$38 for one level.
  $CA6F,$02 Set the change of level in #REGb to #N$FF (-1).
  $CA71,$02 Set the last level the lift can reach in #REGc to #N$00.
  $CA73,$02 Jump to #R$CA7C.
N $CA75 The lift is going up.
@ $CA75 label=Handler_Pointer_Action_LiftUp
  $CA75,$02 Set the last level the lift can reach in #REGc to #N$04.
  $CA77,$03 Set the distance to move on the map in #REGde, which is
. #N($0038,$04,$04) for one level.
  $CA7A,$02 Set the change of level in #REGb to #N$01.
N $CA7C Move the lift, unless it's already as far as it can go.
@ $CA7C label=Handler_Pointer_Action_MoveLift
  $CA7C,$07 Jump to #R$CB24 if *#R$E3BD is the last level.
  $CA83,$04 Update *#R$E3BD with the new level.
  $CA87,$04 Create an offset from the level (two bytes for each) in #REGhl.
  $CA8B,$01 Stash the distance to move on the stack.
  $CA8C,$04 Add the offset to #R$E154.
  $CA90,$01 Restore the distance to move from the stack.
  $CA91,$04 Fetch the address of the name of the level.
  $CA95,$03 Write it to *#R$E405.
N $CA98 #HTML(#AUDIO0(press-button.wav)(#INCLUDE(PressButton)))
  $CA98,$05 Play the "press button" sound (#N$09) using #R$D60D.
  $CA9D,$07 Move *#R$E400 to the new level.
  $CAA4,$03 Jump to #R$CB24.
N $CAA7 The next objects (#N$38-#N$3C) are the buttons which call the lift from
. each level.
@ $CAA7 label=Handler_Pointer_Action_TestCallLift
  $CAA7,$04 Jump to #R$CAC6 if this is before the basement lift button (#N$38).
  $CAAB,$04 Jump to #R$CAC6 if this is after the fourth level lift button
. (#N$3C).
N $CAAF #HTML(#AUDIO0(press-button.wav)(#INCLUDE(PressButton)))
  $CAAF,$05 Play the "press button" sound (#N$09) using #R$D60D.
  $CAB4,$06 Copy the level of the character from *#R$E3CF to *#R$E3BD.
  $CABA,$0A Write the place on the map which is one row behind the character to
. *#R$E400.
  $CAC4,$02 Jump to #R$CB24.
N $CAC6 The object doesn't do anything special, so try to pick it up.
@ $CAC6 label=Handler_Pointer_Action_TestPickUp
  $CAC6,$05 Jump to #R$CAF7 if this object can't be picked up.
  $CACB,$07 Jump to #R$CB07 if *#R$E3D8 shows that the character already has
. #N$04 items.
N $CAD2 Taking an object out of a container also uses this.
@ $CAD2 label=Handler_Pointer_Action_TakeObject
  $CAD2,$04 Write the new number of items to *#R$E3D8.
  $CAD6,$02 Set the horizontal position to #N$D8.
  $CAD8,$04 Set the vertical position of the object to #N$F0.
  $CADC,$06 Jump to #R$CAE4 if the object is #N$04 bytes wide.
  $CAE2,$02 Set the horizontal position to #N$E0 instead, as the object is
. narrower.
N $CAE4 Give the object to the character.
@ $CAE4 label=Handler_Pointer_Action_SetHeldColumn
  $CAE4,$03 Write the horizontal position of the object.
  $CAE7,$08 Convert *#R$E3E6 into a location, and write it to the object.
N $CAEF Show the changes on the control panel.
@ $CAEF label=Handler_Pointer_Action_UpdateCharacter
  $CAEF,$03 Call #R$DCCD.
  $CAF2,$03 Call #R$DCD4.
  $CAF5,$02 Jump to #R$CB1F.
N $CAF7 The last thing to test is if the object can be opened and closed.
@ $CAF7 label=Handler_Pointer_Action_TestOpen
  $CAF7,$04 Jump to #R$CB07 if this object can't be opened.
  $CAFB,$02,b$01 Flip bit 7 to open or close it.
  $CAFD,$03 Write the flags back to the object.
N $CB00 #HTML(#AUDIO0(open-or-close.wav)(#INCLUDE(OpenOrClose)))
  $CB00,$05 Play the "open or close" sound (#N$0A) using #R$D60D.
  $CB05,$02 Jump to #R$CB1F.
N $CB07 Move on to the next object.
@ $CB07 label=Handler_Pointer_Action_NextObject
  $CB07,$05 Add #N($0007,$04,$04) to #REGix to point at the next object.
  $CB0C,$02 Restore the pointer position, the object number and the room from
. the stack.
  $CB0E,$01 Increase the object number by one.
  $CB0F,$06 Jump back to #R$C855 until all #N$6F objects have been tested.
N $CB15 The pointer isn't on anything in the room.
  $CB15,$07 Jump to #R$CDC0 if *#R$E3FF shows that the player is putting
. something down.
  $CB1C,$02 Jump to #R$CB29.
N $CB1E This byte is never reached.
  $CB1E,$01 Return.
N $CB1F The room needs to be drawn again.
@ $CB1F label=Handler_Pointer_Action_Redraw
  $CB1F,$02 Restore the pointer position, the object number and the room from
. the stack.
  $CB21,$03 Return with #N$80 in #REGc, to draw the room again.
N $CB24 The room looks the same as it did before.
@ $CB24 label=Handler_Pointer_Action_NoChange
  $CB24,$02 Restore the pointer position, the object number and the room from
. the stack.
  $CB26,$03 Return with #N$81 in #REGc, as nothing on the screen has changed.

c $CB29 Handler: Panel Action
@ $CB29 label=Handler_Panel_Action
D $CB29 Works out which part of the control panel or screen the pointer is on.
. This covers moving, choosing a character, cycling through the held objects,
. loading, saving and pausing.
R $CB29 O:C Action code (see #R$C7D3)
  $CB29,$04 Fetch the position of the pointer from *#R$E3EB.
N $CB2D Convert the position from pixels to character squares.
  $CB2D,$06 Divide the horizontal position by #N$08.
  $CB33,$06 Divide the vertical position by #N$08.
  $CB39,$06 Jump to #R$CB7D if the current character is dead, as they can't
. move.
N $CB3F The four edges of the play area are used to choose a direction. Start
. with the middle of the top edge.
  $CB3F,$02 Start with no directions in #REGc.
  $CB41,$05 Jump to #R$CB61 if the pointer is before column #N$08.
  $CB46,$04 Jump to #R$CB61 if the pointer is after column #N$0D.
  $CB4A,$05 Jump to #R$CB61 if the pointer is above row #N$04.
  $CB4F,$04 Jump to #R$CB56 if the pointer is below row #N$08.
  $CB53,$02 Set bit 3 to move up or forwards.
  $CB55,$01 Return.
N $CB56 Try the middle of the bottom edge.
@ $CB56 label=Handler_Panel_Action_TestBottomEdge
  $CB56,$04 Jump to #R$CB61 if the pointer is above row #N$0C.
  $CB5A,$04 Jump to #R$CB61 if the pointer is below row #N$10.
  $CB5E,$02 Set bit 2 to move down or backwards.
  $CB60,$01 Return.
N $CB61 Try the left and right edges, which use the same rows.
@ $CB61 label=Handler_Panel_Action_TestSideEdges
  $CB61,$05 Jump to #R$CB7D if the pointer is above row #N$07.
  $CB66,$04 Jump to #R$CB7D if the pointer is below row #N$0D.
  $CB6A,$05 Jump to #R$CB72 if the pointer is after column #N$04.
  $CB6F,$02 Set bit 1 to move left.
  $CB71,$01 Return.
N $CB72 It isn't on the left edge, so try the right.
@ $CB72 label=Handler_Panel_Action_TestRightEdge
  $CB72,$04 Jump to #R$CB7D if the pointer is before column #N$11.
  $CB76,$04 Jump to #R$CB7D if the pointer is after column #N$16.
  $CB7A,$02 Set bit 0 to move right.
  $CB7C,$01 Return.
N $CB7D The player isn't moving, so test if the pointer is on one of the four
. portraits.
@ $CB7D label=Handler_Panel_Action_TestPortraits
  $CB7D,$05 Jump to #R$CBB7 if the pointer is below row #N$04.
  $CB82,$05 Jump to #R$CBB7 if the pointer is before column #N$03.
  $CB87,$04 Jump to #R$CBB7 if the pointer is after column #N$12.
N $CB8B Change to the character that was chosen.
  $CB8B,$01 Stash the column on the stack.
  $CB8C,$03 Call #R$DCCD.
  $CB8F,$06 Copy *#R$E3E6 to *#R$E415.
  $CB95,$01 Restore the column from the stack.
  $CB96,$06 Convert the column into a character number, as each portrait is
. #N$04 columns wide.
  $CB9C,$03 Write the character number to *#R$E3E6.
  $CB9F,$03 Call #R$DCD4.
  $CBA2,$06 Jump to #R$CBAB if the new character is dead.
  $CBA8,$03 Return with #N$80 in #REGc, to draw the room which the new character
. is in.
N $CBAB A dead character can't be used, so go back to the last one.
@ $CBAB label=Handler_Panel_Action_RestoreCharacter
  $CBAB,$06 Copy *#R$E415 to *#R$E3E6.
  $CBB1,$03 Call #R$DCD4.
  $CBB4,$03 Return with #N$81 in #REGc, as nothing has changed.
N $CBB7 The rest of the control panel only works for a character who is alive.
@ $CBB7 label=Handler_Panel_Action_TestHeldArrows
  $CBB7,$07 Jump to #R$CDAF if the current character is dead.
N $CBBE Test the two arrows which step through the held objects.
  $CBBE,$05 Jump to #R$CBC7 if the pointer is on row #N$06.
  $CBC3,$04 Jump to #R$CBF7 if the pointer isn't on row #N$07.
N $CBC7 The left arrow is on columns #N$1B and #N($1C), and the right arrow is
. after that.
@ $CBC7 label=Handler_Panel_Action_TestHeldArrows_Column
  $CBC7,$05 Jump to #R$CBD8 if the pointer is on column #N$1D or after.
  $CBCC,$04 Jump to #R$CBF7 if the pointer is before column #N$1B.
  $CBD0,$03 Call #R$CE96.
  $CBD3,$03 Call #R$CEDE.
  $CBD6,$02 Jump to #R$CBDE.
N $CBD8 The right arrow was used.
@ $CBD8 label=Handler_Panel_Action_NextHeldObject
  $CBD8,$03 Call #R$CE96.
  $CBDB,$03 Call #R$CEC2.
N $CBDE Store the object that was found.
@ $CBDE label=Handler_Panel_Action_SetHeldObject
  $CBDE,$03 Write the object pointer to *#R$E3D4.
  $CBE1,$04 Write the object number to *#R$E3D6.
N $CBE5 Show the change, without drawing the portrait again.
@ $CBE5 label=Handler_Panel_Action_UpdateObjects
  $CBE5,$05 Write #N$01 to *#R$E3E5.
  $CBEA,$03 Call #R$DCCD.
  $CBED,$03 Call #R$DCD4.
  $CBF0,$04 Write #N$00 to *#R$E3E5.
  $CBF4,$03 Return with #N$81 in #REGc, as the room is still the same.
N $CBF7 Test the two arrows which step through the objects in the container.
@ $CBF7 label=Handler_Panel_Action_TestContainerArrows
  $CBF7,$05 Jump to #R$CC24 if the pointer is above row #N$15.
  $CBFC,$05 Jump to #R$CC15 if the pointer is on column #N$17.
  $CC01,$04 Jump to #R$CC15 if the pointer is on column #N$18.
  $CC05,$04 Jump to #R$CC0D if the pointer is on column #N$16.
  $CC09,$04 Jump to #R$CC24 for any other column.
N $CC0D The left arrow was used.
@ $CC0D label=Handler_Panel_Action_PreviousContainerObject
  $CC0D,$03 Call #R$CEA9.
  $CC10,$03 Call #R$CEDE.
  $CC13,$02 Jump to #R$CC1B.
N $CC15 The right arrow was used.
@ $CC15 label=Handler_Panel_Action_NextContainerObject
  $CC15,$03 Call #R$CEA9.
  $CC18,$03 Call #R$CEC2.
N $CC1B Store the object that was found.
@ $CC1B label=Handler_Panel_Action_SetContainerObject
  $CC1B,$03 Write the object pointer to *#R$E3DC.
  $CC1E,$04 Write the object number to *#R$E3DE.
  $CC22,$02 Jump back to #R$CBE5.
N $CC24 Test if the pointer is on the held object, which is used to put it down.
@ $CC24 label=Handler_Panel_Action_TestHeldObject
  $CC24,$05 Jump to #R$CC46 if the pointer is above row #N$02.
  $CC29,$04 Jump to #R$CC46 if the pointer is below row #N$04.
  $CC2D,$05 Jump to #R$CC46 if the pointer is before column #N$1B.
  $CC32,$06 Jump to #R$CC46 if *#R$E3D6 shows that nothing is being held.
N $CC38 The pointer turns into a hand, and the next press of fire chooses where
. the object goes.
  $CC38,$06 Write #R$E024 to *#R$E3DF.
  $CC3E,$05 Write #N$01 to *#R$E3FF.
  $CC43,$03 Return with #N$81 in #REGc, as the room is still the same.
N $CC46 Test if the pointer is on the object which is shown in the container,
. which is used to take it out.
@ $CC46 label=Handler_Panel_Action_TestContainerObject
  $CC46,$05 Jump to #R$CC6E if the pointer is before column #N$14.
  $CC4B,$04 Jump to #R$CC6E if the pointer is after column #N$19.
  $CC4F,$05 Jump to #R$CC6E if the pointer is above row #N$11.
  $CC54,$04 Jump to #R$CC6E if the pointer is below row #N$14.
  $CC58,$06 Jump to #R$CC6E if *#R$E3DE shows that there is nothing in the
. container.
  $CC5E,$04 Point #REGix at the object using *#R$E3DC.
  $CC62,$07 Jump to #R$CC6E if *#R$E3D8 shows that the character already has
. #N$04 items.
  $CC69,$02 Stash #REGbc and #REGde on the stack, as they are removed by the
. routine at #R$C7D3.
  $CC6B,$03 Jump to #R$CAD2.
N $CC6E The last of the controls are the buttons along the bottom.
@ $CC6E label=Handler_Panel_Action_TestButtons
  $CC6E,$06 Jump to #R$CD92 if the pointer is above row #N$14.
  $CC74,$06 Jump to #R$CDAF if the pointer is before column #N$03.
  $CC7A,$05 Jump to #R$CD2A if the pointer is after column #N$06.
N $CC7F The player wants to use the held object. The rope (#N$1E) is for
. climbing, and only works in three rooms.
  $CC7F,$07 Jump to #R$CCC2 if *#R$E3D6 isn't the rope (#N$1E).
  $CC86,$03 Point #REGde at #R$DEEB.
  $CC89,$07 Jump to #R$CCAF if the current room in *#R$E3D2 is the balcony
. (#N$2E).
  $CC90,$04 Jump to #R$CCA5 if the current room is the restaurant (#N$23).
  $CC94,$05 Jump to #R$CDAF if the current room isn't the hardware shop (#N$26).
  $CC99,$07 Jump to #R$CDAF if the hardware shop window (#N$04) is closed.
  $CCA0,$03 Point #REGde at #R$DECD.
  $CCA3,$02 Jump to #R$CCAF.
N $CCA5 The restaurant (room #N$23) has its own way out.
@ $CCA5 label=Handler_Panel_Action_ClimbRoom
  $CCA5,$07 Jump to #R$CDAF if the restaurant window (#N$03) is closed.
  $CCAC,$03 Point #REGde at #R$DEC1.
N $CCAF Any of the other characters who are waiting below will now climb up.
. This is done by #R$D3FE.
@ $CCAF label=Handler_Panel_Action_LetOthersClimb
  $CCAF,$04 Write the place below to *#R$E40B.
  $CCB3,$06 Copy the current place on the map from *#R$E3CD to *#R$E40D.
  $CCB9,$06 Copy the current column and row from *#R$E3D0 to *#R$E40F.
  $CCBF,$03 Return with #N$00 in #REGc.
N $CCC2 The hose (#N$12) is used to move the fuel, along with the jerry can
. (#N$14) which holds it.
@ $CCC2 label=Handler_Panel_Action_TestFuel
  $CCC2,$04 Jump to #R$CD13 if this isn't the hose (#N$12).
  $CCC6,$06 Convert *#R$E3E6 into the location for objects which the character
. is holding, and keep it in #REGe.
  $CCCC,$03 Fetch the location of the jerry can (#N$14).
  $CCCF,$03 Jump to #R$CCDA if the character is holding it.
  $CCD2,$04 Jump to #R$CCDA if it is on the roof (room #N$3E).
  $CCD6,$04 Jump to #R$CD13 if it isn't by the van (room #N$4E).
N $CCDA The van (room #N$4E) is where the fuel comes from.
@ $CCDA label=Handler_Panel_Action_FillContainer
  $CCDA,$07 Jump to #R$CCF6 if the current room in *#R$E3D2 isn't the van
. (#N$4E).
  $CCE1,$07 Jump to #R$CD13 if the van fuel cap (#N$36) hasn't been opened.
  $CCE8,$05 Write #N$C1 to *#R$F4B2, to show that it is full.
  $CCED,$06 Write #R$E1F0 to *#R$E405.
  $CCF3,$03 Jump to #R$CDAF.
N $CCF6 The roof (room #N$3E) is where the fuel is needed.
@ $CCF6 label=Handler_Panel_Action_FillTank
  $CCF6,$04 Jump to #R$CD13 if the current room isn't the roof (#N$3E).
  $CCFA,$07 Jump to #R$CD13 if the helicopter fuel cap (#N$02) hasn't been
. opened.
  $CD01,$03 Fetch *#R$F4B2.
  $CD04,$02,b$01 Keep only bit 0.
  $CD06,$02 Jump to #R$CD13 if it is empty.
  $CD08,$06 Write #R$E201 to *#R$E405.
  $CD0E,$05 Write #N$80 to *#R$F599, to show that there is fuel.
N $CD13 The character starts using the object. When this comes from the fuel
. tests above, #REGa no longer holds the object number and so the wrong value is
. stored. See #BUG(the_magic_hose,The Magic Hose).
@ $CD13 label=Handler_Panel_Action_EquipObject
  $CD13,$04 Jump to #R$CD20 if this isn't the rifle (#N$09).
  $CD17,$07 Jump to #R$CD27 if *#R$E3E6 is character #N($01), as Sylvie can't
. use this object.
  $CD1E,$02 Set the object to the rifle (#N$09) again.
N $CD20 Everyone else can use it.
@ $CD20 label=Handler_Panel_Action_SetEquippedObject
  $CD20,$03 Write the object number to *#R$E3E4.
N $CD23 #HTML(#AUDIO0(click.wav)(#INCLUDE(Click)))
  $CD23,$04 Play the "click" sound (#N$00) using #R$D60D.
N $CD27 The object might be a light, so the room has to be drawn again.
@ $CD27 label=Handler_Panel_Action_EquipObject_Return
  $CD27,$03 Return with #N$80 in #REGc.
N $CD2A The pointer is further along the bottom row, so test for the save
. button.
@ $CD2A label=Handler_Panel_Action_TestSave
  $CD2A,$05 Jump to #R$CDAF if the pointer is before column #N$0B.
  $CD2F,$04 Jump to #R$CD5B if the pointer is after column #N$0E.
  $CD33,$04 Write #N$00 to *#R$E413 to hide the pointer.
  $CD37,$01 Wait for the next interrupt.
  $CD38,$06 Show "#STR$E225" using #R$D556, and wait for ENTER.
N $CD3E Save all #N$6F objects.
  $CD3E,$02 Set #REGa to #N$FF for a data block.
  $CD40,$03 Set the length in #REGde to #N$0309.
  $CD43,$04 Point #REGix at #R$F420.
  $CD47,$03 Call #SKOOLKID$04C6(SA-BYTES).
  $CD4A,$02 Jump to #R$CD80 if BREAK was pressed.
N $CD4C Save everything from the map to the end of the character records.
  $CD4C,$02 Set #REGa to #N$FF for a data block.
  $CD4E,$03 Set the length in #REGde to #N$061F.
  $CD51,$04 Point #REGix at #R$DE81.
  $CD55,$03 Call #SKOOLKID$04C6(SA-BYTES).
  $CD58,$02 Jump to #R$CD80.
N $CD5A This byte is never reached.
  $CD5A,$01 Return.
N $CD5B The load button is next to it.
@ $CD5B label=Handler_Panel_Action_TestLoad
  $CD5B,$04 Jump to #R$CDAF if the pointer is after column #N$12.
  $CD5F,$04 Write #N$00 to *#R$E413 to hide the pointer.
  $CD63,$01 Wait for the next interrupt.
  $CD64,$06 Show "#STR$E23D" using #R$D556, and wait for ENTER.
N $CD6A Load the objects.
  $CD6A,$03 Set the length in #REGde to #N$0309.
  $CD6D,$04 Point #REGix at #R$F420.
  $CD71,$03 Call #R$CDB2.
  $CD74,$02 Jump to #R$CD80 if this didn't load.
N $CD76 Load everything from the map to the end of the character records.
  $CD76,$03 Set the length in #REGde to #N$061F.
  $CD79,$04 Point #REGix at #R$DE81.
  $CD7D,$03 Call #R$CDB2.
N $CD80 Loading and saving both finish here.
@ $CD80 label=Handler_Panel_Action_FinishTape
  $CD80,$05 Write #N$01 to *#R$E413 to show the pointer.
  $CD85,$01 Enable interrupts.
  $CD86,$03 Set the border to #INK$00.
  $CD89,$06 Write #R$E10B to *#R$E405, to clear the message.
  $CD8F,$03 Return with #N$82 in #REGc, to load the character again.
N $CD92 The pause button is higher up, on the right.
@ $CD92 label=Handler_Panel_Action_TestPause
  $CD92,$05 Jump to #R$CDAF if the pointer is above row #N$0D.
  $CD97,$04 Jump to #R$CDAF if the pointer is below row #N$12.
  $CD9B,$05 Jump to #R$CDAF if the pointer is before column #N$1A.
  $CDA0,$05 Write #N$01 to *#R$E414 to stop the clock.
  $CDA5,$06 Show "#STR$E210" using #R$D556, and wait for ENTER.
  $CDAB,$04 Write #N$00 to *#R$E414 to start the clock again.
N $CDAF There is nothing to do.
@ $CDAF label=Handler_Panel_Action_NoAction
  $CDAF,$03 Return with #N$00 in #REGc.

c $CDB2 Load Tape Block
@ $CDB2 label=Load_Tape_Block
D $CDB2 Loads a block of data from the tape, using #SKOOLKID$0562(LD-BYTES).
R $CDB2 IX Address to load the data to
R $CDB2 DE Length of the data
N $CDB2 This does the same as the start of LD-BYTES in the ROM, but without the
. part which stops the program if BREAK is pressed.
  $CDB2,$02 Set #REGa to #N$FF for a data block.
  $CDB4,$01 Set the carry flag to load the data, rather than verify it.
  $CDB5,$01 Reset the zero flag, as the ROM uses this to tell that it is waiting
. for the first byte.
  $CDB6,$01 Exchange #REGaf with its shadow register.
  $CDB7,$01 Restore the value of #REGd.
  $CDB8,$01 Disable interrupts.
  $CDB9,$04 Set the border to #INK($07), with the MIC output off.
  $CDBD,$03 Jump to #SKOOLKID$0562(LD-BYTES).

c $CDC0 Put Down Object
@ $CDC0 label=Put_Down_Object
D $CDC0 Puts the held object down in the current room at the position of the
. pointer, or disposes of it if it is a corpse in the cold store (room #N$0B).
R $CDC0 C Room number
R $CDC0 D Vertical position
R $CDC0 E Horizontal position
R $CDC0 O:C #N$80 if the object was put down, otherwise #N$81
  $CDC0,$06 Write #R$DE41 to *#R$E3DF, to change the pointer back to an arrow.
  $CDC6,$04 Write #N$00 to *#R$E3FF.
N $CDCA Objects can't be put down in the four rooms which are only reached using
. #R$E064.
  $CDCA,$08 Jump to #R$CE65 if the current room in *#R$E3D2 is the first truck
. cab (#N$4B).
  $CDD2,$05 Jump to #R$CE65 if the current room is the helicopter cockpit
. (#N$4C).
  $CDD7,$05 Jump to #R$CE65 if the current room is the second truck cab (#N$50).
  $CDDC,$05 Jump to #R$CE65 if the current room is the third truck cab (#N$51).
N $CDE1 Keep the object on the floor of the room, by limiting the position.
  $CDE1,$05 Jump to #R$CDEA if the horizontal position is #N$20 or more.
  $CDE6,$02 Set the horizontal position to #N$20.
  $CDE8,$02 Jump to #R$CDF4.
N $CDEA It isn't too far to the left, so test the right.
@ $CDEA label=Put_Down_Object_TestRight
  $CDEA,$04 Jump to #R$CE65 if the pointer is outside of the play area.
  $CDEE,$04 Jump to #R$CDF4 if the horizontal position is less than #N$78.
  $CDF2,$02 Set the horizontal position to #N$77.
N $CDF4 Do the same for the vertical position.
@ $CDF4 label=Put_Down_Object_TestVertical
  $CDF4,$05 Jump to #R$CE65 if the pointer is above the floor.
  $CDF9,$04 Jump to #R$CE65 if the pointer is below the play area.
  $CDFD,$04 Jump to #R$CE05 if the vertical position is #N$30 or more.
  $CE01,$02 Set the vertical position to #N$30.
  $CE03,$02 Jump to #R$CE0B.
N $CE05 It isn't too high, so test the bottom.
@ $CE05 label=Put_Down_Object_TestBottom
  $CE05,$04 Jump to #R$CE0B if the vertical position is less than #N$39.
  $CE09,$02 Set the vertical position to #N$38.
N $CE0B The object can be put down.
@ $CE0B label=Put_Down_Object_RemoveItem
  $CE0B,$03 Call #R$CE68.
  $CE0E,$04 Copy *#R$E3E4 into #REGh.
  $CE12,$06 Jump to #R$CE1C if the held object in *#R$E3D6 isn't the one being
. used.
  $CE18,$04 Write #N$00 to *#R$E3E4.
N $CE1C Object numbers #N$19-#N($1C), #N$21-#N$2A and #N$4B-#N$6E are bodies.
@ $CE1C label=Put_Down_Object_TestBody
  $CE1C,$03 Fetch the held object pointer from *#R$E3D4.
  $CE1F,$07 Jump to #R$CE32 if the held object in *#R$E3D6 is less than #N$21.
  $CE26,$04 Jump to #R$CE3A if it is less than #N($2B), as this is a body.
  $CE2A,$04 Jump to #R$CE32 if it is less than #N$4B.
  $CE2E,$04 Jump to #R$CE3A if it is less than #N($6F), as this is a body.
N $CE32 The bodies of the four characters come before the others.
@ $CE32 label=Put_Down_Object_TestCharacterBody
  $CE32,$04 Jump to #R$CE4E if the held object is less than #N$19.
  $CE36,$04 Jump to #R$CE4E if the held object is #N$1D or more.
N $CE3A Bodies are disposed of in the cold store (room #N$0B).
@ $CE3A label=Put_Down_Object_TestDisposal
  $CE3A,$05 Jump to #R$CE4E if this isn't the cold store (room #N$0B).
  $CE3F,$02 Set the location to #N($00), which removes the body from the game.
  $CE41,$01 Stash the object pointer on the stack.
  $CE42,$06 Write #R$E33B to *#R$E405.
N $CE48 #HTML(#AUDIO0(dispose-of-body.wav)(#INCLUDE(DisposeOfBody)))
  $CE48,$05 Play the "dispose of body" sound (#N$08) using #R$D60D.
  $CE4D,$01 Restore the object pointer from the stack.
N $CE4E Move the object into the room.
@ $CE4E label=Put_Down_Object_SetLocation
  $CE4E,$01 Write the location of the object.
  $CE4F,$04 Skip the size and the graphic.
  $CE53,$01 Write the horizontal position.
  $CE54,$02 Write the vertical position.
  $CE56,$01 Stash the location on the stack.
  $CE57,$03 Call #R$DCCD.
  $CE5A,$03 Call #R$DCD4.
  $CE5D,$01 Restore the location from the stack.
  $CE5E,$04 Jump to #R$CE65 if the body was disposed of, as there is nothing to
. draw.
  $CE62,$03 Return with #N$80 in #REGc, to draw the room again.
N $CE65 Nothing in the room has changed.
@ $CE65 label=Put_Down_Object_NoChange
  $CE65,$03 Return with #N$81 in #REGc.

c $CE68 Decrease Item Count
@ $CE68 label=Decrease_Item_Count
D $CE68 Removes one from the number of items which the current character is
. carrying.
  $CE68,$01 Stash #REGhl on the stack.
  $CE69,$04 Decrease *#R$E3D8 by one.
  $CE6D,$01 Restore #REGhl from the stack.
  $CE6E,$01 Return.

c $CE6F Drop All Items
@ $CE6F label=Drop_All_Items
D $CE6F The current character has died. Leaves everything they were carrying in
. the room, and adds one to the number of dead characters.
R $CE6F O:E Character number
R $CE6F O:C Room number
  $CE6F,$04 Increase *#R$E411 by one.
  $CE73,$04 Copy the current room from *#R$E3D2 into #REGc.
  $CE77,$04 Copy the character number from *#R$E3E6 into #REGe.
  $CE7B,$03 Convert it into the location for objects which the character is
. holding, and keep it in #REGd.
  $CE7E,$03 Point #REGhl at #R$F420.
  $CE81,$02 Set a counter in #REGb for all #N$6F objects.
@ $CE83 label=Drop_All_Items_Loop
  $CE83,$04 Jump to #R$CE8E if the character isn't holding this object.
  $CE87,$03 Call #R$C7C8.
  $CE8A,$02 Set the distance to the next object to #N($02), as the call has
. already moved #REGhl by #N$05.
  $CE8C,$02 Jump to #R$CE90.
N $CE8E This object isn't affected.
@ $CE8E label=Drop_All_Items_Skip
  $CE8E,$02 Set the distance to the next object to #N$07.
N $CE90 Carry on with the next object.
@ $CE90 label=Drop_All_Items_Next
  $CE90,$03 Move on to the next object using #R$D959.
  $CE93,$02 Decrease the objects counter by one and loop back to #R$CE83 until
. they have all been tested.
  $CE95,$01 Return.

c $CE96 Find Held Object Position
@ $CE96 label=Find_Held_Object_Position
D $CE96 Plays a sound and collects what #R$CEC2 and #R$CEDE need to step through
. the objects held by the current character.
R $CE96 O:HL Pointer to the current object
R $CE96 O:B Object number
R $CE96 O:C Object number
R $CE96 O:E Location code to look for
N $CE96 #HTML(#AUDIO0(click.wav)(#INCLUDE(Click)))
  $CE96,$04 Play the "click" sound (#N$00) using #R$D60D.
  $CE9A,$05 Copy the held object from *#R$E3D6 into #REGb and #REGc.
  $CE9F,$06 Convert *#R$E3E6 into the location for objects which the character
. is holding, and keep it in #REGe.
  $CEA5,$03 Fetch the held object pointer from *#R$E3D4.
  $CEA8,$01 Return.

c $CEA9 Find Container Object Position
@ $CEA9 label=Find_Container_Object_Position
D $CEA9 The same as #R$CE96, but for the objects inside the container.
R $CEA9 O:HL Pointer to the current object
R $CEA9 O:B Object number
R $CEA9 O:C Object number
R $CEA9 O:E Location code to look for
N $CEA9 #HTML(#AUDIO0(click.wav)(#INCLUDE(Click)))
  $CEA9,$04 Play the "click" sound (#N$00) using #R$D60D.
  $CEAD,$05 Copy the object from *#R$E3DE into #REGb and #REGc.
  $CEB2,$06 Jump to #R$CEBB if *#R$E3FD shows that an open container is being
. held.
  $CEB8,$03 Fetch *#R$E3FC instead.
N $CEBB Objects inside a container use its number as their location, with bit 7
. set.
@ $CEBB label=Find_Container_Object_Position_SetLocation
  $CEBB,$02,b$01 Set bit 7 of the container number.
  $CEBD,$01 Copy the location into #REGe.
  $CEBE,$03 Fetch the object pointer from *#R$E3DC.
  $CEC1,$01 Return.

c $CEC2 Find Next Object
@ $CEC2 label=Find_Next_Object
D $CEC2 Searches forwards through #R$F420 for the next object in a location,
. going back to the start after the last one.
R $CEC2 HL Pointer to the current object
R $CEC2 B Object number
R $CEC2 C Object number to stop at
R $CEC2 E Location code to look for
R $CEC2 O:HL Pointer to the object found
R $CEC2 O:B Object number found
  $CEC2,$05 Move on to the next object using #R$D959.
  $CEC7,$01 Increase the object number by one.
N $CEC8 The search ends when it finds an object, or when it gets back to where
. it started.
@ $CEC8 label=Find_Next_Object_Test
  $CEC8,$03 Return if this object is in the location to look for.
N $CECB Not this one, so test if every object has been searched.
  $CECB,$03 Return if this is the object number to stop at.
N $CECE There are still more to search.
  $CECE,$04 Jump back to #R$CEC2 if this isn't the end of the objects.
  $CED2,$02 Set the object number to #N$00.
  $CED4,$01 Stash the location on the stack.
  $CED5,$06 Move #REGhl back to the first object.
  $CEDB,$01 Restore the location from the stack.
  $CEDC,$02 Jump back to #R$CEC8.

c $CEDE Find Previous Object
@ $CEDE label=Find_Previous_Object
D $CEDE Searches backwards through #R$F420 for the next object in a location,
. going back to the end after the first one.
R $CEDE HL Pointer to the current object
R $CEDE B Object number
R $CEDE C Object number to stop at
R $CEDE E Location code to look for
R $CEDE O:HL Pointer to the object found
R $CEDE O:B Object number found
  $CEDE,$01 Stash the location on the stack.
  $CEDF,$06 Move #REGhl back by one object.
  $CEE5,$01 Restore the location from the stack.
  $CEE6,$01 Decrease the object number by one.
  $CEE7,$03 Return if this object is in the location to look for.
N $CEEA Not this one, so test if every object has been searched.
  $CEEA,$03 Return if this is the object number to stop at.
N $CEED There are still more to search.
  $CEED,$04 Jump back to #R$CEDE unless this has gone past the first object.
  $CEF1,$02 Set the object number to #N$6F.
  $CEF3,$01 Stash the location on the stack.
  $CEF4,$04 Move #REGhl to the end of the objects.
  $CEF8,$01 Restore the location from the stack.
  $CEF9,$02 Jump back to #R$CEDE.

c $CEFB Move Character
@ $CEFB label=Move_Character
D $CEFB Moves the current character to the next room, if there is a way through.
. Moving to a place on the map which has no room is fatal.
R $CEFB C Direction (one bit for each)
R $CEFB O:F The zero flag is set if the character has not moved
  $CEFB,$03 Fetch the current place on the map from *#R$E3CD.
  $CEFE,$02 Stash it on the stack twice. One of these is used at the end, to
. test if the character has moved.
  $CF00,$01 Fetch the current room.
  $CF01,$08 Fetch the flags for the room from #R$DFD1 into #REGb.
  $CF09,$01 Restore the place on the map from the stack.
  $CF0A,$03 Call #R$D505.
  $CF0D,$03 Copy the place on the map into #REGix (using the stack).
N $CF10 Each bit of the direction is tested in turn. If there was a link then
. none of them are set, and #REGhl already points at the new room.
  $CF10,$02 Move bit 0 of the direction into the carry flag.
  $CF12,$02 Jump to #R$CF55 if the character isn't moving right.
  $CF14,$04 Jump to #R$CF55 if bit 4 of the room flags shows that there is no
. way out on the right.
  $CF18,$07 Jump to #R$CF3E if this isn't the hardware shop (room #N$26).
N $CF1F The way out of the hardware shop (room #N$26) is to climb down from it.
  $CF1F,$07 Jump to #R$CF55 if the hardware shop window (#N$04) is closed.
  $CF26,$08 Jump to #R$D055 if *#R$E3D6 isn't the rope (#N$1E), as the character
. falls.
  $CF2E,$03 Call #R$C7B0.
  $CF31,$04 Move down by one level on the map.
  $CF35,$07 Decrease *#R$E3CF by one.
  $CF3C,$02 Jump to #R$CF45.
N $CF3E There is nothing special about this room.
@ $CF3E label=Move_Character_TestRight
  $CF3E,$07 Jump to #R$D04F if there is no room on the right.
N $CF45 Move to the right, unless this is the edge of the map.
@ $CF45 label=Move_Character_Right
  $CF45,$04 Fetch *#R$E3D0 and increase it by one.
  $CF49,$05 Jump to #R$D04F if this is past the last column.
  $CF4E,$03 Write the new column to *#R$E3D0.
  $CF51,$01 Move right by one column on the map.
  $CF52,$03 Jump to #R$D034.
N $CF55 The character isn't moving right, so try the left.
@ $CF55 label=Move_Character_TestLeft
  $CF55,$02 Move the next bit of the direction into the carry flag.
  $CF57,$02 Jump to #R$CF98 if the character isn't moving left.
  $CF59,$04 Jump to #R$CF98 if bit 2 of the room flags shows that there is no
. way out on the left.
  $CF5D,$07 Jump to #R$CF83 if this isn't the restaurant (room #N$23).
N $CF64 The way out of the restaurant (room #N$23) is also to climb down from
. it.
  $CF64,$07 Jump to #R$CF98 if the restaurant window (#N$03) is closed.
  $CF6B,$08 Jump to #R$D055 if *#R$E3D6 isn't the rope (#N$1E), as the character
. falls.
  $CF73,$03 Call #R$C7B0.
  $CF76,$07 Decrease *#R$E3CF by one.
  $CF7D,$04 Move down by one level on the map.
  $CF81,$02 Jump to #R$CF8A.
N $CF83 There is nothing special about this room.
@ $CF83 label=Move_Character_TestLeftRoom
  $CF83,$07 Jump to #R$D04F if there is no room on the left.
N $CF8A Move to the left, unless this is the edge of the map.
@ $CF8A label=Move_Character_Left
  $CF8A,$04 Fetch *#R$E3D0 and decrease it by one.
  $CF8E,$03 Jump to #R$D04F if this is before the first column.
  $CF91,$03 Write the new column to *#R$E3D0.
  $CF94,$01 Move left by one column on the map.
  $CF95,$03 Jump to #R$D034.
N $CF98 Next is the bottom edge, which either goes down the stairs or backwards.
@ $CF98 label=Move_Character_TestDown
  $CF98,$02 Move the next bit of the direction into the carry flag.
  $CF9A,$02 Jump to #R$CFF7 if the character isn't moving this way.
  $CF9C,$04 Jump to #R$CFB0 if bit 1 of the room flags shows that there is no
. way down.
  $CFA0,$07 Decrease *#R$E3CF by one.
  $CFA7,$06 Move down by one level on the map.
  $CFAD,$03 Jump to #R$D034.
N $CFB0 There are no stairs down, so go backwards instead.
@ $CFB0 label=Move_Character_TestBackwards
  $CFB0,$04 Jump to #R$CFF7 if bit 5 of the room flags shows that there is no
. way out here.
  $CFB4,$07 Jump to #R$D04F if there is no room behind this one.
  $CFBB,$05 Jump to #R$CFE5 if this room isn't the lift.
N $CFC0 The character is leaving the lift. This only works on the fourth level
. after they have done it once while holding the lift keys (#N$1D).
  $CFC0,$07 Jump to #R$CFDC if *#R$E3BE is #N$04.
  $CFC7,$07 Jump to #R$CFD5 if *#R$E3D6 isn't the lift keys (#N$1D).
  $CFCE,$05 Write #N$04 to *#R$E3BE.
  $CFD3,$02 Jump to #R$CFDC.
N $CFD5 The character doesn't have the object.
@ $CFD5 label=Move_Character_TestFourthLevel
  $CFD5,$07 Jump to #R$CFF7 if *#R$E3BD is the fourth level.
N $CFDC Leave the lift on the level where it has stopped.
@ $CFDC label=Move_Character_LeaveLift
  $CFDC,$06 Copy *#R$E3BD to *#R$E3CF.
  $CFE2,$03 Fetch the place on the map from *#R$E400.
N $CFE5 Move backwards, unless this is the edge of the map.
@ $CFE5 label=Move_Character_Backwards
  $CFE5,$04 Fetch *#R$E3D1 and increase it by one.
  $CFE9,$05 Jump to #R$D04F if this is past the last row.
  $CFEE,$03 Write the new row to *#R$E3D1.
  $CFF1,$04 Move on by one row on the map.
  $CFF5,$02 Jump to #R$D034.
N $CFF7 The top edge is the last one, which either goes up the stairs or
. forwards.
@ $CFF7 label=Move_Character_TestUp
  $CFF7,$02 Move the next bit of the direction into the carry flag.
  $CFF9,$02 Jump to #R$D034 if the character isn't moving this way.
  $CFFB,$04 Jump to #R$D00C if bit 0 of the room flags shows that there is no
. way up.
  $CFFF,$07 Increase *#R$E3CF by one.
  $D006,$04 Move up by one level on the map.
  $D00A,$02 Jump to #R$D034.
N $D00C There are no stairs up, so go forwards instead.
@ $D00C label=Move_Character_TestForwards
  $D00C,$04 Jump to #R$D034 if bit 3 of the room flags shows that there is no
. way out here.
  $D010,$06 Jump to #R$D04F if there is no room in front of this one.
  $D016,$04 Jump to #R$D024 if the room in front isn't the lift.
  $D01A,$0A Jump to #R$D034 if *#R$E3BD is on a different level to *#R$E3CF.
N $D024 Move forwards, unless this is the edge of the map.
@ $D024 label=Move_Character_Forwards
  $D024,$04 Fetch *#R$E3D1 and decrease it by one.
  $D028,$03 Jump to #R$D04F if this is before the first row.
  $D02B,$03 Write the new row to *#R$E3D1.
  $D02E,$06 Move back by one row on the map.
N $D034 Every direction finishes here, even when the way was blocked.
@ $D034 label=Move_Character_SetPlace
  $D034,$03 Write the place on the map to *#R$E3CD.
  $D037,$01 Restore the previous place on the map from the stack into #REGde.
  $D038,$03 Return if there are any directions left.
N $D03B Compare the new place with the previous one.
  $D03B,$02 Subtract the previous place from the new one.
  $D03D,$03 Return if they are the same, as the character has not moved.
N $D040 Moving to another room brings the next zombie closer.
  $D040,$01 Stash the result on the stack.
  $D041,$0C Call #R$D346 four times.
  $D04D,$01 Restore the result from the stack.
  $D04E,$01 Return.
N $D04F The character has walked out of the building.
@ $D04F label=Move_Character_LeaveBuilding
  $D04F,$06 Write #R$E098 to *#R$E3CD.
N $D055 Falling is always fatal.
@ $D055 label=Move_Character_Die
  $D055,$03 Call #R$CE6F.
  $D058,$0A Write #N$00 to;
. #LIST
. { *#R$E3DB }
. { *#R$E3DA }
. { *#R$E3D9 }
. LIST#
  $D062,$03 Call #R$DCCD.
  $D065,$03 Call #R$DCD4.
  $D068,$01 Remove the previous place on the map from the stack.
  $D069,$02 Reset the zero flag, so that the screen is updated.
  $D06B,$01 Return.

c $D06C Prepare Room
@ $D06C label=Prepare_Room
D $D06C Sets the colours of the play area and clears #R$EA20, ready for the next
. room to be drawn.
  $D06C,$03 Call #R$D0E3.
  $D06F,$03 Fetch the room colours from *#R$E3D3.
  $D072,$04 Jump to #R$D098 if the room is fully lit.
N $D076 The room is dark, or only lit by something which a character is holding.
. The INK and PAPER are the same in these colours, so using them around the
. edges hides everything but the middle.
  $D076,$04 Set a width of #N$02 and a height of #N$0A.
  $D07A,$03 Call #R$D0FD for the left edge.
  $D07D,$04 Set a width of #N$14 and a height of #N$02.
  $D081,$03 Call #R$D0FD for the top edge.
  $D084,$03 Point #REGhl at #N$58B3 (attribute buffer).
  $D087,$04 Set a width of #N$02 and a height of #N$0A.
  $D08B,$03 Call #R$D100 for the right edge.
  $D08E,$03 Point #REGhl at #N$59A1 (attribute buffer).
  $D091,$04 Set a width of #N$14 and a height of #N$02.
  $D095,$03 Call #R$D100 for the bottom edge.
N $D098 Clear the buffer, ready for the room to be drawn.
@ $D098 label=Prepare_Room_ClearBuffer
  $D098,$0D Clear all #N$0640 bytes of #R$EA20.
  $D0A5,$05 Return if there is some light in the room.
N $D0AA The buffer isn't copied to the screen for a dark room, so clear the play
. area here instead.
  $D0AA,$03 Call #R$DC4A.
  $D0AD,$03 Point #REGhl at #N$40A1 (screen buffer).
  $D0B0,$02 Set a counter in #REGc for the #N$50 rows of the play area.
@ $D0B2 label=Prepare_Room_ClearRow
  $D0B2,$02 Set a counter in #REGb for the #N$14 bytes in each row.
@ $D0B4 label=Prepare_Room_ClearByte_Loop
  $D0B4,$02 Clear one byte.
  $D0B6,$01 Move right by one byte.
  $D0B7,$02 Decrease the byte counter by one and loop back to #R$D0B4 until the
. row is clear.
  $D0B9,$04 Move back to the start of the row.
  $D0BD,$03 Call #R$D826 to move down one row.
  $D0C0,$01 Decrease the row counter by one.
  $D0C1,$02 Jump back to #R$D0B2 until the play area is clear.
  $D0C3,$03 Call #R$D96E.
  $D0C6,$01 Return.

c $D0C7 Display Room
@ $D0C7 label=Display_Room
D $D0C7 Copies the finished room from #R$EA20 to the screen. Does nothing if the
. room is dark.
  $D0C7,$05 Return if *#R$E3D3 is #N($00), as the room is completely dark.
N $D0CC Copy the buffer to the play area.
  $D0CC,$03 Point #REGhl at #R$EA20.
  $D0CF,$03 Point #REGde at #N$40A1 (screen buffer).
  $D0D2,$02 Set a counter in #REGb for the #N$50 rows of the play area.
@ $D0D4 label=Display_Room_Loop
  $D0D4,$02 Stash the row counter and the screen position on the stack.
  $D0D6,$05 Copy one row of #N$14 bytes to the screen.
  $D0DB,$01 Restore the screen position from the stack.
  $D0DC,$03 Call #R$D847 to move down one row.
  $D0DF,$01 Restore the row counter from the stack.
  $D0E0,$02 Decrease the row counter by one and loop back to #R$D0D4 until the
. room is on the screen.
  $D0E2,$01 Return.

c $D0E3 Colour Play Area
@ $D0E3 label=Colour_Play_Area
D $D0E3 Fills the attributes of the play area with the colours for the current
. room.
  $D0E3,$03 Fetch the room colours from *#R$E3D3.
  $D0E6,$02,b$01 Keep only the PAPER colour, which leaves the INK as #INK$00.
  $D0E8,$02 Jump to #R$D0F7 if the PAPER is #INK($00), as the room is dark.
  $D0EA,$04 Jump to #R$D0F9 if the PAPER is #INK($07), as the room is fully lit.
N $D0EE The room is lit by something which a character is holding, so only
. colour the middle.
  $D0EE,$04 Set a height of #N$06 and a width of #N$10.
  $D0F2,$03 Point #REGhl at #N$58E3 (attribute buffer).
  $D0F5,$02 Jump to #R$D100.
N $D0F7 There is no light, so only the pointer can be seen.
@ $D0F7 label=Colour_Play_Area_Dark
  $D0F7,$02 Set the colour to #COLOUR$05.
N $D0F9 Colour the whole play area.
@ $D0F9 label=Colour_Play_Area_All
  $D0F9,$04 Set a height of #N$0A and a width of #N$14.
E $D0E3 Continue on to #R$D0FD.

c $D0FD Fill Play Area Attributes
@ $D0FD label=Fill_Play_Area_Attributes
D $D0FD Fills a block of attributes, starting from the top left of the play
. area.
R $D0FD A Attribute byte
R $D0FD B Width
R $D0FD C Height
  $D0FD,$03 Point #REGhl at #N$58A1 (attribute buffer).
E $D0FD Continue on to #R$D100.

c $D100 Fill Attributes
@ $D100 label=Fill_Attributes
D $D100 Fills a block of attributes with a single colour.
R $D100 A Attribute byte
R $D100 B Width
R $D100 C Height
R $D100 HL Attribute buffer address
  $D100,$02 Stash the size and the attribute position on the stack.
@ $D102 label=Fill_Attributes_Loop
  $D102,$01 Write the colour to the attribute buffer.
  $D103,$01 Move right by one character square.
  $D104,$02 Decrease the width counter by one and loop back to #R$D102 until the
. row is done.
  $D106,$02 Restore the attribute position and the size from the stack.
  $D108,$04 Move down by one row.
  $D10C,$01 Decrease the height counter by one.
  $D10D,$02 Jump back to #R$D100 until every row is done.
  $D10F,$01 Return.

c $D110 Reset Game
@ $D110 label=Reset_Game
D $D110 Sets up everything for a new game. This covers the variables, the
. objects, the map, the four characters and the interrupts.
N $D110 Clear all of the variables from #R$E3C3 to #R$E416.
  $D110,$03 Point #REGhl at #R$E3C3.
  $D113,$03 Set a counter in #REGbc of #N($0054,$04,$04) bytes.
@ $D116 label=Reset_Game_ClearVariables_Loop
  $D116,$02 Clear one byte.
  $D118,$01 Move on to the next byte.
  $D119,$01 Decrease the byte counter by one.
  $D11A,$04 Jump back to #R$D116 until all of the bytes are clear.
N $D11E Put every object back to where it was when the game was loaded.
  $D11E,$02 Set a counter in #REGa for all #N$6F objects.
  $D120,$03 Point #REGde at the objects at #R$F420.
  $D123,$03 Point #REGhl at the copy at #R$5D00.
@ $D126 label=Reset_Game_RestoreObjects_Loop
  $D126,$02 Restore the location of the object.
  $D128,$03 Skip the size and the graphic, as these never change.
  $D12B,$06 Restore the co-ordinates and the flags.
  $D131,$01 Decrease the objects counter by one.
  $D132,$02 Jump back to #R$D126 until every object has been restored.
  $D134,$06 Write #R$E099 to *#R$E405.
N $D13A Put the three trucks back to where they started, along with the rooms
. and exits around them. The van isn't removed from the map here. See
. #BUG(the_van_stays,The Van Stays).
  $D13A,$06 Write #R$DEEA to *#R$E080.
  $D140,$06 Write #R$DECE to *#R$E086.
  $D146,$06 Write #R$DEB9 to *#R$E08C.
  $D14C,$05 Write #N$13 to *#R$DFE3.
  $D151,$05 Write #N$0B to *#R$DFEF.
  $D156,$08 Write #N$2B to *#R$DFF0 and *#R$E022.
  $D15E,$06 Write #N$4D and #N$41 to *#R$DEEA and *#R$DEEB.
  $D164,$06 Write #N$42 and #N$52 to *#R$DECD and *#R$DECE.
  $D16A,$05 Write #N$53 to *#R$DEB9.
  $D16F,$05 Write #N$40 to *#R$DEC1.
N $D174 Set up the pointer.
  $D174,$06 Write #R$DE41 to *#R$E3DF.
  $D17A,$09 Write #N$50C0 (screen buffer) to;
. #LIST
. { *#R$E3EF }
. { *#R$E3ED }
. LIST#
  $D183,$06 Set the vertical position to #N$B0 and the horizontal position to
. #N($00), using *#R$E3EB.
N $D189 The game starts at 11:15.
  $D189,$06 Write #N$01 to *#R$E3BF and #N$00 to *#R$E3C0.
  $D18F,$06 Write #N$11 to *#R$E3C2 and #N$15 to *#R$E3C1.
N $D195 Everyone starts in the same room, at the top of the building.
  $D195,$08 Write #N$04 to;
. #LIST
. { *#R$E3D0 }
. { *#R$E3D1 }
. LIST#
  $D19D,$04 Write #N$03 to *#R$E3BE.
  $D1A1,$05 Write #N$14 to *#R$E403.
  $D1A6,$05 Write #N$0F to *#R$E3E3.
  $D1AB,$05 Write #N$05 to *#R$E3CF.
  $D1B0,$06 Write #R$DEBB to *#R$E400, which is on the first level.
  $D1B6,$06 Write #R$DFBD to *#R$E3CD.
  $D1BC,$0C Write #R$F420 to;
. #LIST
. { *#R$E40B }
. { *#R$E3D4 }
. { *#R$E3DC }
. LIST#
  $D1C8,$0B Write #N$37 to;
. #LIST
. { *#R$E3D9 }
. { *#R$E3DB }
. { *#R$E3DA }
. LIST#
  $D1D3,$05 Write #N$01 to *#R$E3BD.
  $D1D8,$05 Write #COLOUR$3F to *#R$E3D3, which stands for a fully lit room.
N $D1DD Give all four characters the same starting values. The names are left
. alone.
  $D1DD,$02 Set a counter in #REGa for the #N$04 characters.
  $D1DF,$03 Point #REGde at #R$E422, which is after the name in the first
. record.
  $D1E2,$03 Point #REGhl at #R$E3CD.
  $D1E5,$03 Set the length in #REGbc to #N($0018,$04,$04).
@ $D1E8 label=Reset_Game_CopyCharacter_Loop
  $D1E8,$02 Stash the length and the source on the stack.
  $D1EA,$02 Copy the values into the record.
  $D1EC,$05 Skip the name in the next record.
  $D1F1,$02 Restore the source and the length from the stack.
  $D1F3,$01 Decrease the characters counter by one.
  $D1F4,$02 Jump back to #R$D1E8 until all four characters are ready.
N $D1F6 Load the first character. Alexandre is the only one who starts with an
. item, which is the helicopter key (#N$43).
  $D1F6,$03 Call #R$DCB6.
  $D1F9,$02 Copy the record to #R$E3C3.
  $D1FB,$05 Write #N$01 to *#R$E3D8.
  $D200,$03 Call #R$DCCD.
N $D203 Set up the interrupts. Filling the whole table with the same byte means
. that it doesn't matter which entry gets used.
  $D203,$03 Point #REGhl at #R$FE00.
  $D206,$03 Set a counter in #REGb of #N($00), which is #N$0100 bytes, and set
. #REGc to #N$FD.
@ $D209 label=Reset_Game_FillVectorTable_Loop
  $D209,$01 Write #N$FD to the table.
  $D20A,$01 Move on to the next byte.
  $D20B,$02 Decrease the byte counter by one and loop back to #R$D209 until the
. table is full.
  $D20D,$01 Write one more, as an address uses two bytes.
  $D20E,$05 Write the opcode for a jump to *#R$FDFD.
  $D213,$06 Write #R$DBA6 as the address to jump to.
  $D219,$04 Point the interrupt register at #R$FE00.
  $D21D,$02 Set interrupt mode 2.
  $D21F,$05 Write #N$01 to *#R$E413 to show the pointer.
  $D224,$01 Enable interrupts.
  $D225,$01 Return.

c $D226 Set Room Colours
@ $D226 label=Set_Room_Colours
D $D226 Works out if the current room is lit, from the time of day, #R$DFD1, the
. object being used and any other characters who are in the room. Stores the
. attribute in #R$E3D3.
  $D226,$02 Set #REGc to #N$01 for daytime.
N $D228 It is daytime from 06:00 until 22:00.
  $D228,$07 Jump to #R$D233 if the hour in *#R$E3C2 is before #N$06.
  $D22F,$04 Jump to #R$D234 if the hour is before #N$22.
N $D233 It is night.
@ $D233 label=Set_Room_Colours_Night
  $D233,$01 Set #REGc to #N$00.
N $D234 Find out how the room is lit.
@ $D234 label=Set_Room_Colours_TestType
  $D234,$06 Fetch the current room from the map using *#R$E3CD.
  $D23A,$04 Fetch the flags for the room from #R$DFD1.
  $D23E,$02 Set the colours in #REGe to #COLOUR($3F), which stands for a fully
. lit room.
  $D240,$03 Move the type of lighting into bits 0-1.
  $D243,$02,b$01 Keep only bits 0-1.
  $D245,$04 Jump to #R$D29E for type #N($01), as the room is always lit.
  $D249,$04 Jump to #R$D253 if this isn't type #N$02.
  $D24D,$04 Jump to #R$D29E if it is daytime, as this type is only lit by the
. sun.
  $D251,$02 Jump to #R$D269.
N $D253 The next type is only lit by the power.
@ $D253 label=Set_Room_Colours_TestPower
  $D253,$04 Jump to #R$D25F if this isn't type #N$03.
  $D257,$06 Jump to #R$D29E if *#R$E402 is set.
  $D25D,$02 Jump to #R$D269.
N $D25F This leaves type #N($00), which is lit by either the sun or the power.
@ $D25F label=Set_Room_Colours_TestEither
  $D25F,$06 Jump to #R$D29E if *#R$E402 is set.
  $D265,$04 Jump to #R$D29E if it is daytime.
N $D269 The room is dark, unless the character is using a light. There are two
. of these, and each one has its own colour.
@ $D269 label=Set_Room_Colours_TestLight
  $D269,$02 Set the colours to #COLOUR$09.
  $D26B,$07 Jump to #R$D27A if *#R$E3E4 is the torch (#N$0C).
  $D272,$02 Set the colours to #N($00), for no light.
  $D274,$04 Jump to #R$D27A if *#R$E3E4 isn't the binoculars (#N$18).
  $D278,$02 Set the colours to #COLOUR$12.
N $D27A Add the light from any other characters who are in the room.
@ $D27A label=Set_Room_Colours_TestOthers
  $D27A,$03 Point #REGhl at #R$E427, in the first record.
  $D27D,$02 Set the character number in #REGd to #N$00.
@ $D27F label=Set_Room_Colours_TestOthers_Loop
  $D27F,$06 Jump to #R$D294 if this is the current character in *#R$E3E6.
  $D285,$06 Jump to #R$D294 if this character isn't in the same room.
  $D28B,$02 Fetch the colours which were last used by this character.
  $D28D,$04 Jump to #R$D293 if they are for a fully lit room.
  $D291,$02 Merge them into the colours in #REGe.
N $D293 Go back to the current room in this record.
@ $D293 label=Set_Room_Colours_RestorePointer
  $D293,$01 Decrease #REGhl by one.
N $D294 Move on to the next character.
@ $D294 label=Set_Room_Colours_NextCharacter
  $D294,$04 Add #N($0022,$04,$04) to #REGhl to point at the next record.
  $D298,$01 Increase the character number by one.
  $D299,$05 Jump back to #R$D27F until all four characters have been tested.
N $D29E The colours have been chosen.
@ $D29E label=Set_Room_Colours_Store
  $D29E,$04 Write them to *#R$E3D3.
  $D2A2,$01 Return.

c $D2A3 Test Zombie Appears
@ $D2A3 label=Test_Zombie_Appears
D $D2A3 Decides if a zombie (or a punk) should appear in the current room. Once
. all of the zombies have been cleared, this also moves the game on to the next
. stage.
R $D2A3 O:F The carry flag is set if one has appeared
N $D2A3 Until all three of the doors are blocked, more zombies will always get
. in.
  $D2A3,$07 Jump to #R$D2AF if *#R$E40A is #N$07.
  $D2AA,$05 Write #N$10 to *#R$E403.
N $D2AF There can only be one zombie at a time, and some rooms are always safe.
@ $D2AF label=Test_Zombie_Appears_TestRoom
  $D2AF,$05 Return if *#R$E3E1 is not #N($00), as there is already a zombie
. here.
  $D2B4,$03 Fetch *#R$E3D2.
  $D2B7,$03 Return if this is the cold store (room #N$0B), where
. bodies are disposed of.
  $D2BA,$03 Return if this is the first truck cab (room #N$4B).
  $D2BD,$03 Return if this is the helicopter cockpit (room #N$4C).
  $D2C0,$03 Return if this is the second truck cab (room #N$50).
  $D2C3,$03 Return if this is the third truck cab (room #N$51).
  $D2C6,$03 Return if this is the roof with the helicopter (room #N$3E).
  $D2C9,$03 Return if this is the way to the roof (room #N$3D).
N $D2CC Zombies never run out in rooms #N$40 to #N($4A), which are outside.
  $D2CC,$04 Jump to #R$D2D4 if the room is less than #N$40.
  $D2D0,$04 Jump to #R$D32A if the room is less than #N$4B.
N $D2D4 Inside, only so many of them will appear.
@ $D2D4 label=Test_Zombie_Appears_TestCountdown
  $D2D4,$06 Jump to #R$D32A if *#R$E403 is not #N$00.
N $D2DA There are no more to come, so test if all of the bodies have been
. removed from the building.
  $D2DA,$03 Point #REGhl at #R$F507 (#N$21).
  $D2DD,$02 Set a counter in #REGb for the #N$0A bodies in the first group.
  $D2DF,$02 Set a counter in #REGc for the #N$02 groups of bodies.
@ $D2E1 label=Test_Zombie_Appears_TestBody_Loop
  $D2E1,$01 Fetch the location of the body.
  $D2E2,$04 Jump to #R$D323 if it is being held, or is inside something.
  $D2E6,$02 Jump to #R$D2EC if it isn't being used, or has been disposed of.
  $D2E8,$04 Jump to #R$D323 if it is in a room which is less than #N($40), as
. this is still inside.
N $D2EC Carry on with the next body.
@ $D2EC label=Test_Zombie_Appears_NextBody
  $D2EC,$05 Move on to the next object using #R$D959.
  $D2F1,$02 Decrease the bodies counter by one and loop back to #R$D2E1 until
. the group is finished.
  $D2F3,$03 Point #REGhl at #R$F62D (#N$4B).
  $D2F6,$02 Set a counter in #REGb for the #N$24 bodies in the second group.
  $D2F8,$01 Decrease the groups counter by one.
  $D2F9,$02 Jump back to #R$D2E1 if there is another group to test.
N $D2FB The building is clear, so move on to the next stage.
  $D2FB,$07 Jump to #R$D325 if *#R$E408 is not #N$00.
  $D302,$01 Increase *#R$E408 by one.
N $D303 All of the zombies are gone, but now the punks arrive. They get in by
. opening one of the blocked doors.
  $D303,$05 Write #N$05 to *#R$E40A, which opens the main entrance again.
  $D308,$05 Write #N$20 to *#R$F584, to lock it again.
  $D30D,$06 Write #N$4D and #N$41 to *#R$DEEA and *#R$DEEB.
  $D313,$05 Write #N$4E to *#R$DEEC.
  $D318,$05 Write #N$13 to *#R$DFE3.
  $D31D,$06 Write #R$DEEA to *#R$E080.
N $D323 Nothing has appeared.
@ $D323 label=Test_Zombie_Appears_None
  $D323,$01 Reset the carry flag.
  $D324,$01 Return.
N $D325 The building was already clear of zombies, so this time it was the
. punks.
@ $D325 label=Test_Zombie_Appears_TestPunks
  $D325,$03 Return if the stage is not #N($01), as the punks have already been
. cleared.
N $D328 Move on to the last stage, where the player has to escape.
  $D328,$01 Increase *#R$E408 by one.
  $D329,$01 Return.
N $D32A A zombie can appear here, but not too soon after the last one.
@ $D32A label=Test_Zombie_Appears_TestDelay
  $D32A,$06 Return if *#R$E3E3 is not #N($00), as it is too soon.
N $D330 Here it comes!
  $D330,$02 Write #N$28 to *#R$E3E3.
  $D332,$08 Decrease *#R$E403 by one, unless it is already #N$00.
N $D33A Set up the zombie.
@ $D33A label=Test_Zombie_Appears_Create
  $D33A,$05 Write #N$E0 to *#R$E3E1.
  $D33F,$05 Write #N$78 to *#R$E3E2.
  $D344,$01 Set the carry flag to show that a zombie has appeared.
  $D345,$01 Return.

c $D346 Decrease Encounter Delay
@ $D346 label=Decrease_Encounter_Delay
D $D346 Takes one from #R$E3E3, unless it is already #N$00.
  $D346,$02 Stash #REGaf and #REGhl on the stack.
  $D348,$07 Jump to #R$D350 if *#R$E3E3 is already #N$00.
  $D34F,$01 Decrease it by one.
N $D350 Nothing else is changed by this routine.
@ $D350 label=Decrease_Encounter_Delay_Return
  $D350,$02 Restore #REGhl and #REGaf from the stack.
  $D352,$01 Return.

c $D353 Scroll Message
@ $D353 label=Scroll_Message
D $D353 Scrolls the message at the bottom of the screen by one pixel, and prints
. the next character of it when one is needed.
  $D353,$06 Jump to #R$D374 if *#R$E407 shows that part of a character is still
. to be scrolled.
  $D359,$04 Fetch the next character of the message using *#R$E405.
  $D35D,$02 Return if this is the terminator (which has bit 7 set), as there is
. nothing left to show.
N $D35F A message which ends with #N$00 is followed by the blank one, to clear
. it from the screen.
  $D35F,$02 Jump to #R$D365 if this is a character.
  $D361,$03 Point #REGhl at #R$E10B.
  $D364,$01 Fetch the first character of it.
N $D365 Print the character just past the right-hand end of the message area.
. The INK and PAPER are both #INK$00 there, so it can't be seen until it scrolls
. to the left.
@ $D365 label=Scroll_Message_PrintCharacter
  $D365,$04 Move on to the next character, and write the pointer back to
. *#R$E405.
  $D369,$03 Point #REGde at #N$5050 (screen buffer).
  $D36C,$03 Call #R$DC9B.
  $D36F,$05 Write #N$08 to *#R$E407.
N $D374 Move the whole message to the left by one pixel.
@ $D374 label=Scroll_Message_ScrollPixel
  $D374,$07 Decrease *#R$E407 by one.
  $D37B,$03 Point #REGhl at #N$5050 (screen buffer).
  $D37E,$02 Set a counter in #REGc for the #N$08 rows.
@ $D380 label=Scroll_Message_Row
  $D380,$01 Stash the screen position on the stack.
  $D381,$02 Set a counter in #REGb for the #N$0B bytes in each row.
@ $D383 label=Scroll_Message_Byte_Loop
  $D383,$02 Rotate the byte to the left, using the pixel from the byte before
. it.
  $D385,$01 Move left by one byte.
  $D386,$02 Decrease the byte counter by one and loop back to #R$D383 until the
. row is done.
  $D388,$01 Restore the screen position from the stack.
  $D389,$03 Call #R$D826 to move down one row.
  $D38C,$01 Decrease the row counter by one.
  $D38D,$02 Jump back to #R$D380 until every row is done.
  $D38F,$01 Return.

c $D390 Display Portraits
@ $D390 label=Display_Portraits
D $D390 Draws the portraits of all four characters. Does nothing if the pointer
. is near the top of the screen.
  $D390,$03 Fetch *#R$E3EC.
  $D393,$03 Return if it is less than #N($20), as the pointer is over the
. portraits and they shouldn't be damaged.
N $D396 Draw the four portraits from left to right.
  $D396,$04 Point #REGiy at #R$E430, in the first record.
  $D39A,$03 Point #REGde at #N$4003 (screen buffer).
  $D39D,$03 Point #REGhl at #R$5B00.
  $D3A0,$02 Set a counter in #REGb for the #N$04 portraits.
@ $D3A2 label=Display_Portraits_Loop
  $D3A2,$01 Stash the portraits counter on the stack.
  $D3A3,$03 Call #R$D3B7.
  $D3A6,$05 Point #REGiy at the next record.
  $D3AB,$04 Point #REGhl at the next portrait.
  $D3AF,$04 Move right by #N$04 bytes on the screen.
  $D3B3,$01 Restore the portraits counter from the stack.
  $D3B4,$02 Decrease the portraits counter by one and loop back to #R$D3A2 until
. all four have been drawn.
  $D3B6,$01 Return.

c $D3B7 Display Portrait
@ $D3B7 label=Display_Portrait
D $D3B7 Draws one portrait, which gets shorter as the character gets weaker.
. #R$E4A0 or #R$E820 is drawn if the character is dead.
R $D3B7 DE Screen buffer address
R $D3B7 HL Pointer to the portrait graphic
R $D3B7 IY Pointer into the character record
  $D3B7,$02 Stash the screen position and the portrait pointer on the stack.
  $D3B9,$06 Jump to #R$D3D9 if the character is still alive.
N $D3BF The character is dead, so test how they died.
  $D3BF,$07 Fetch the current room of the character from the map.
  $D3C6,$04 Jump to #R$D3D2 if this isn't the crowd of zombies (room #N$4F).
  $D3CA,$04 Move the portrait pointer from #R$5B00 to the same place in #R$E820.
  $D3CE,$02 Set a height of #N$20.
  $D3D0,$02 Jump to #R$D3F6.
N $D3D2 They died inside the building.
@ $D3D2 label=Display_Portrait_Cross
  $D3D2,$03 Point #REGhl at #R$E4A0.
  $D3D5,$02 Set a height of #N$20.
  $D3D7,$02 Jump to #R$D3F6.
N $D3D9 The height of the portrait shows how strong the character is, with the
. top of it going first.
@ $D3D9 label=Display_Portrait_TestHeight
  $D3D9,$04 Work out the height from the stamina level, by adding #N$09 and
. dividing by #N$02.
  $D3DD,$01 Stash the height on the stack.
  $D3DE,$02 Subtract #N$20 for a full portrait.
  $D3E0,$02 Jump to #R$D3F4 if there is nothing missing.
  $D3E2,$03 Set a counter in #REGc for the number of rows to clear.
N $D3E5 Clear the rows above the portrait.
@ $D3E5 label=Display_Portrait_ClearRow
  $D3E5,$01 Stash the screen position on the stack.
  $D3E6,$02 Set a counter in #REGb for the #N$04 bytes in each row.
  $D3E8,$01 Set #REGa to #N$00 for clearing the row.
@ $D3E9 label=Display_Portrait_ClearByte_Loop
  $D3E9,$01 Clear one byte.
  $D3EA,$01 Move right by one byte.
  $D3EB,$02 Decrease the byte counter by one and loop back to #R$D3E9 until the
. row is clear.
  $D3ED,$01 Restore the screen position from the stack.
  $D3EE,$03 Call #R$D847 to move down one row.
  $D3F1,$01 Decrease the row counter by one.
  $D3F2,$02 Jump back to #R$D3E5 until all of the missing rows are clear.
N $D3F4 Draw what is left of the portrait below them.
@ $D3F4 label=Display_Portrait_SetHeight
  $D3F4,$02 Restore the height from the stack into #REGb.
N $D3F6 All three types of portrait are drawn here.
@ $D3F6 label=Display_Portrait_Draw
  $D3F6,$02 Set a width of #N$04.
  $D3F8,$03 Call #R$DC6C.
  $D3FB,$02 Restore the portrait pointer and the screen position from the stack.
  $D3FD,$01 Return.

c $D3FE Update Characters
@ $D3FE label=Update_Characters
D $D3FE Chooses the next hint, moves any characters who are following the
. current one, and changes the status levels of all four characters.
  $D3FE,$03 Point #REGhl at *#R$E409.
  $D401,$04 Jump to #R$D408 if the timer has reached #N$00.
  $D405,$01 Decrease the timer by one.
  $D406,$02 Jump to #R$D476.
N $D408 The timer has finished, so start it again.
@ $D408 label=Update_Characters_ResetTimer
  $D408,$02 Write #N$46 to *#R$E409.
  $D40A,$08 Decrease *#R$E3E3 by one, unless it is already #N$00.
N $D412 Only show a hint if there isn't another message on the screen.
@ $D412 label=Update_Characters_TestHints
  $D412,$08 Jump to #R$D476 if the message at *#R$E405 has not finished.
N $D41A Putting the video cassette (#N$11) into the video recorder (#N$30) and
. closing it gives the player a hint, but takes an hour. This only works once.
  $D41A,$07 Jump to #R$D44E if *#R$E3D2 isn't the hi-fi shop (room #N$1D).
  $D421,$07 Jump to #R$D44E if the video cassette (#N$11) isn't inside the video
. recorder (#N$30).
  $D428,$07 Jump to #R$D44E if the video recorder (#N$30) is open.
  $D42F,$03 Point #REGhl at #R$F57D.
  $D432,$05 Jump to #R$D44E if this has already been done.
  $D437,$02 Reset bit 7 of the flags for the television screen (#N$31), so that
. it is no longer drawn.
  $D439,$03 Write a non-zero value to *#R$E416 to draw the room again.
  $D43C,$07 Add one hour to *#R$E3C2.
  $D443,$04 Jump to #R$D448 if it isn't midnight.
  $D447,$01 Set the hour to #N$00.
N $D448 Store the new time.
@ $D448 label=Update_Characters_SetHour
  $D448,$01 Write the hour to *#R$E3C2.
  $D449,$03 Point #REGhl at #R$E31A.
  $D44C,$02 Jump to #R$D473.
N $D44E The other hints come from using an object.
@ $D44E label=Update_Characters_TestObjectHints
  $D44E,$07 Jump to #R$D45A if *#R$E3E4 isn't the book (#N$1F).
  $D455,$03 Point #REGhl at #R$E2E8.
  $D458,$02 Jump to #R$D473.
N $D45A The walkie-talkie (#N$10) tells the player what to do next.
@ $D45A label=Update_Characters_TestStageHints
  $D45A,$04 Jump to #R$D476 if *#R$E3E4 isn't the walkie-talkie (#N$10).
  $D45E,$03 Point #REGhl at #R$E288.
  $D461,$06 Jump to #R$D473 if *#R$E408 is #N$00.
  $D467,$03 Point #REGhl at #R$E29B.
  $D46A,$03 Jump to #R$D473 if the stage is #N$01.
  $D46D,$03 Jump to #R$D476 if the stage isn't #N$02.
  $D470,$03 Point #REGhl at #R$E2AC.
N $D473 Show the hint that was chosen.
@ $D473 label=Update_Characters_ShowHint
  $D473,$03 Write the message pointer to *#R$E405.
N $D476 Each character is loaded in turn, updated and then saved again.
@ $D476 label=Update_Characters_AllCharacters
  $D476,$03 Call #R$DCCD.
  $D479,$04 Stash the current character number from *#R$E3E6 on the stack.
  $D47D,$01 Wait for the next interrupt.
  $D47E,$02 Start with character #N$03.
@ $D480 label=Update_Characters_Loop
  $D480,$01 Stash the character number on the stack.
  $D481,$03 Write it to *#R$E3E6.
  $D484,$03 Call #R$DCB6.
  $D487,$02 Copy the record to #R$E3C3.
N $D489 Test if this character is waiting for someone else to help them climb
. up.
  $D489,$0C Jump to #R$D4B6 if *#R$E3CD isn't the same as *#R$E40B.
  $D495,$04 Increase *#R$E3CF by one.
  $D499,$06 Copy *#R$E40D to *#R$E3CD.
  $D49F,$06 Copy the column and the row from *#R$E40F to *#R$E3D0.
  $D4A5,$0B Copy the first #N$09 characters of their name to the start of
. #R$E327.
  $D4B0,$06 Write #R$E327 to *#R$E405.
N $D4B6 The status levels only change when the timer reaches #N$00.
@ $D4B6 label=Update_Characters_TestStatus
  $D4B6,$03 Point #REGde at *#R$E3DA.
  $D4B9,$06 Jump to #R$D4D3 if *#R$E409 is not #N$00.
  $D4BF,$05 Jump to #R$D4C9 if the health level is #N$1E or more.
  $D4C4,$01 Point #REGde at *#R$E3DB.
  $D4C5,$03 Call #R$DA4C.
  $D4C8,$01 Point #REGde back at *#R$E3DA.
N $D4C9 Using the first aid kit (#N$16) raises the health level.
@ $D4C9 label=Update_Characters_TestHealing
  $D4C9,$07 Jump to #R$D4D3 if *#R$E3E4 isn't the first aid kit (#N$16).
  $D4D0,$03 Call #R$DA52.
N $D4D3 The character dies if any of the three status levels are #N$00.
@ $D4D3 label=Update_Characters_TestDead
  $D4D3,$04 Jump to #R$D4E2 if the health level is #N$00.
  $D4D7,$05 Jump to #R$D4E2 if the food level is #N$00.
  $D4DC,$06 Jump to #R$D4EC if the stamina level isn't #N$00.
N $D4E2 The character is dead, so clear the others to match.
@ $D4E2 label=Update_Characters_Dead
  $D4E2,$0A Write #N$00 to;
. #LIST
. { *#R$E3DB }
. { *#R$E3DA }
. { *#R$E3D9 }
. LIST#
N $D4EC Save this character, and move on to the next.
@ $D4EC label=Update_Characters_Next
  $D4EC,$03 Call #R$DCCD.
  $D4EF,$01 Restore the character number from the stack.
  $D4F0,$01 Decrease it by one.
  $D4F1,$03 Jump back to #R$D480 until all four characters have been updated.
N $D4F4 Go back to the character who the player was using.
  $D4F4,$04 Restore the current character number from the stack and write it to
. *#R$E3E6.
  $D4F8,$03 Call #R$DCB6.
  $D4FB,$02 Copy the record to #R$E3C3.
  $D4FD,$03 Write an address which isn't on the map to *#R$E40B, so that nobody
. else climbs up.
  $D500,$01 Return.

b $D501 Linked Rooms
@ $D501 label=Table_LinkedRooms
D $D501 The rooms which are only reached using #R$E064, as they are not in
. #R$DE81.
  $D501,$01 Room #N(#PEEK(#PC)).
@ $D502 label=LinkedRoom_SecondTruckCab
  $D502,$01 Room #N(#PEEK(#PC)).
@ $D503 label=LinkedRoom_ThirdTruckCab
  $D503,$01 Room #N(#PEEK(#PC)).
@ $D504 label=LinkedRoom_HelicopterCockpit
  $D504,$01 Room #N(#PEEK(#PC)).

c $D505 Find Room Link
@ $D505 label=Find_Room_Link
D $D505 Looks in #R$E064 for a link from the current room to a room which is
. somewhere else on the map.
R $D505 C Direction
R $D505 HL Pointer to the current room on the map
R $D505 O:HL Pointer to the new room
R $D505 O:C #N$00 if there is a link
  $D505,$03 Point #REGde at #R$E064.
@ $D508 label=Find_Room_Link_Loop
  $D508,$01 Fetch the direction from the table.
  $D509,$02 Return if this is the terminator, as there are no more links.
N $D50B Test if this link is for the current room and direction.
  $D50B,$03 Jump to #R$D529 if this is a different direction.
  $D50E,$01 Move on to the room number.
  $D50F,$04 Jump to #R$D52A if this is a different room.
  $D513,$01 Move on to the pointer to the flags.
  $D514,$01 Stash the place on the map on the stack.
  $D515,$05 Fetch the pointer to the flags.
  $D51A,$01 Move on to the pointer to the new room.
  $D51B,$01 Fetch the flags of the object.
  $D51C,$01 Restore the place on the map from the stack.
  $D51D,$04 Jump to #R$D52D if the object is closed.
N $D521 The way is open, so move the character to the new room.
  $D521,$05 Fetch the pointer to the new room.
  $D526,$02 Set the direction to #N($00), as the move is finished.
  $D528,$01 Return.
N $D529 The direction was wrong, so skip the room number as well.
@ $D529 label=Find_Room_Link_SkipRoom
  $D529,$01 Skip the direction.
N $D52A Skip the rest of this link.
@ $D52A label=Find_Room_Link_SkipFlags
  $D52A,$03 Skip the room number and the pointer to the flags.
N $D52D The new room is the last part of each link.
@ $D52D label=Find_Room_Link_SkipDestination
  $D52D,$02 Skip the pointer to the new room.
  $D52F,$02 Jump back to #R$D508.

c $D531 Change Control Method
@ $D531 label=Change_Control_Method
D $D531 Moves on to the next control method when "J" is pressed. Only works when
. no message is being shown.
  $D531,$06 Return if the character at *#R$E405 isn't the terminator, as there
. is still a message on the screen.
N $D537 Test if "J" is being pressed.
  $D537,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $D53B,$02,b$01 Keep only bit 3 ("J").
  $D53D,$01 Return if "J" isn't being pressed.
N $D53E Move on to the next control method, and show its name.
  $D53E,$05 Fetch *#R$E3E8 and increase it by one.
  $D543,$02,b$01 Keep only bits 0-1, so that it goes back to #N$00 after #N$03.
  $D545,$01 Write the control method back to *#R$E3E8.
  $D546,$04 Create an offset from the control method (two bytes for each) in
. #REGde.
  $D54A,$08 Fetch the address of the name from #R$E14C.
  $D552,$03 Write it to *#R$E405.
  $D555,$01 Return.

c $D556 Display Message And Wait
@ $D556 label=Display_Message_And_Wait
D $D556 Waits for the current message to finish, then repeats a new one until
. ENTER is pressed.
R $D556 HL Pointer to the message
  $D556,$09 Jump back to #R$D556 until the message at *#R$E405 has finished.
N $D55F Show the new message. This also repeats it whenever it finishes.
@ $D55F label=Display_Message_And_Wait_Show
  $D55F,$03 Write the message pointer to *#R$E405.
N $D562 The message is scrolled by the interrupts, so just wait for ENTER to be
. pressed.
@ $D562 label=Display_Message_And_Wait_Loop
  $D562,$09 Jump back to #R$D55F if the message has finished.
  $D56B,$04 Read from the keyboard;
. #TABLE(default,centre,centre,centre,centre,centre,centre)
. { =h,r2 Port Number | =h,c5 Bit }
. { =h 0 | =h 1 | =h 2 | =h 3 | =h 4 }
. { #N$BF | ENTER | L | K | J | H }
. TABLE#
  $D56F,$02,b$01 Keep only bit 0 (ENTER).
  $D571,$02 Jump back to #R$D562 if ENTER isn't being pressed.
  $D573,$01 Return.

c $D574 Display Game Won
@ $D574 label=Display_Game_Won
D $D574 Slides the picture down off the play area, waits for the message to
. finish and then starts a new game.
  $D574,$04 Write #N$00 to *#R$E413 to hide the pointer.
  $D578,$01 Wait for the next interrupt.
  $D579,$02 Set a counter in #REGc of #N$4F rows to slide the picture down.
  $D57B,$03 Point #REGde at #N$40A1 (screen buffer).
N $D57E Slide the picture down by one row, with a short delay each time.
@ $D57E label=Display_Game_Won_Row
  $D57E,$02 Stash the row counter and the screen position on the stack.
  $D580,$01 Wait for the next interrupt.
  $D581,$03 Set a counter in #REGhl of #N$0800 for the delay.
@ $D584 label=Display_Game_Won_Delay_Loop
  $D584,$01 Decrease the delay counter by one.
  $D585,$04 Jump back to #R$D584 until the delay counter is zero.
N $D589 Clear the row at the top of the picture, as nothing else will be drawn
. there.
  $D589,$02 Copy the screen position into #REGhl.
  $D58B,$02 Set a counter in #REGb for the #N$05 groups of #N$04 bytes.
@ $D58D label=Display_Game_Won_ClearRow_Loop
  $D58D,$09 Clear #N$04 bytes.
  $D596,$02 Decrease the counter by one and loop back to #R$D58D until the row
. is clear.
N $D598 Draw the rest of the picture below it.
  $D598,$03 Point #REGhl at #R$EA20.
  $D59B,$01 Set a counter in #REGa for the number of rows left.
@ $D59C label=Display_Game_Won_CopyRow_Loop
  $D59C,$01 Stash the rows left on the stack.
  $D59D,$03 Call #R$D847 to move down one row.
  $D5A0,$01 Stash the screen position on the stack.
  $D5A1,$28 Copy one row of #N$14 bytes to the screen.
  $D5C9,$02 Restore the screen position and the rows left from the stack.
  $D5CB,$01 Decrease the rows left by one.
  $D5CC,$02 Jump back to #R$D59C until the picture has been drawn.
N $D5CE Start one row lower the next time.
  $D5CE,$01 Restore the screen position from the stack.
  $D5CF,$03 Call #R$D847 to move down one row.
  $D5D2,$01 Restore the row counter from the stack.
  $D5D3,$01 Decrease the row counter by one.
  $D5D4,$02 Jump back to #R$D57E until the picture has gone.
N $D5D6 Give the player time to read the message.
@ $D5D6 label=Display_Game_Won_Wait_Loop
  $D5D6,$08 Jump back to #R$D5D6 until the message at *#R$E405 has finished.
  $D5DE,$03 Jump to #R$C686.

b $D5E1 Sound Effects Data
@ $D5E1 label=Table_SoundEffects
D $D5E1 Four bytes for each of the sounds played by #R$D60D: the number of
. steps, the change in pitch for each step, the length of a step and the
. starting pitch.
  $D5E1,$04 #N$00: Click.
  $D5E5,$04 #N$01: Zombie Attack.
  $D5E9,$04 #N$02: Turn Key.
  $D5ED,$04 #N$03: Move Truck.
  $D5F1,$04 #N$04: Eat Or Drink.
  $D5F5,$04 #N$05: Electric Shock.
  $D5F9,$04 #N$06: Hit Zombie.
  $D5FD,$04 #N$07: Gunshot.
  $D601,$04 #N$08: Dispose Of Body.
  $D605,$04 #N$09: Press Button.
  $D609,$04 #N$0A: Open Or Close.

c $D60D Play Sound
@ $D60D label=Play_Sound
D $D60D Plays one of the sounds from #R$D5E1.
R $D60D A Sound number
  $D60D,$03 Stash #REGbc, #REGde and #REGhl on the stack.
  $D610,$02 Create an offset from the sound number (four bytes for each).
  $D612,$06 Add it to #R$D5E1 using #R$D959.
  $D618,$02 Fetch the number of steps into #REGd.
  $D61A,$02 Fetch the change in pitch into #REGe.
  $D61C,$02 Fetch the length of each step into #REGc.
  $D61E,$01 Fetch the starting pitch into #REGb.
  $D61F,$02 Copy the pitch into #REGl and the length into #REGh, so that they
. can be reused for each step.
@ $D621 label=Play_Sound_Step
  $D621,$01 Set a counter in #REGc for the length of the step.
  $D622,$01 Start with the border as #INK$00 and the speaker off.
@ $D623 label=Play_Sound_Pulse
  $D623,$02,b$01 Flip the speaker bit.
  $D625,$02 Send this to the speaker.
  $D627,$01 Set a counter in #REGb from the pitch.
@ $D628 label=Play_Sound_Delay_Loop
  $D628,$02 Waste some time.
  $D62A,$02 Decrease the pitch counter by one and loop back to #R$D628 until it
. reaches zero.
  $D62C,$01 Decrease the length counter by one.
  $D62D,$02 Jump back to #R$D623 until the step is finished.
  $D62F,$03 Add the change in pitch, ready for the next step.
  $D632,$01 Decrease the steps counter by one.
  $D633,$02 Jump back to #R$D621 until the sound is finished.
  $D635,$03 Restore #REGhl, #REGde and #REGbc from the stack.
  $D638,$01 Return.

c $D639 Draw Room Outline
@ $D639 label=Draw_Room_Outline
D $D639 Draws all of the lines for a room.
R $D639 HL Pointer to the outline data
  $D639,$04 Fetch the texture level and write it to *#R$E3F8.
  $D63D,$01 Move on to the first position.
  $D63E,$05 Write #N$FF to *#R$E3BC, which is a solid line.
  $D643,$04 Write #N$00 to *#R$E3FA.
  $D647,$07 Write #N$1234 to *#R$E3F6. Every room starts with the same seed, so
. it looks the same each time.
  $D64E,$01 Fetch the vertical starting position into #REGd.
@ $D64F label=Draw_Room_Outline_StartPosition
  $D64F,$01 Move on to the horizontal position.
  $D650,$01 Fetch it into #REGe.
  $D651,$01 Move on to the next pair of co-ordinates.
@ $D652 label=Draw_Room_Outline_NextLine
  $D652,$04 Fetch the end of the line into #REGbc.
  $D656,$03 Call #R$D67B.
  $D659,$02 The next line starts from where this one finished.
N $D65B Find out what is next.
@ $D65B label=Draw_Room_Outline_TestCode
  $D65B,$01 Fetch the next byte.
  $D65C,$04 Jump to #R$D67A if this is the terminator.
  $D660,$04 Jump to #R$D66D if this changes the line pattern.
  $D664,$04 Jump back to #R$D652 if this is another pair of co-ordinates.
N $D668 Bit 7 is set, so this is a new place to start from.
  $D668,$02,b$01 Keep only bits 0-6, which is the vertical position.
  $D66A,$01 Copy it into #REGd.
  $D66B,$02 Jump back to #R$D64F.
N $D66D Change to a new line pattern, which also turns off the texture for the
. rest of the room.
@ $D66D label=Draw_Room_Outline_SetPattern
  $D66D,$02 Fetch the new pattern.
  $D66F,$01 Move on to the next byte.
  $D670,$03 Write the pattern to *#R$E3BC.
  $D673,$05 Write #N$01 to *#R$E3FA.
  $D678,$02 Jump back to #R$D65B.
N $D67A All of the lines have been drawn.
@ $D67A label=Draw_Room_Outline_Return
  $D67A,$01 Return.

c $D67B Draw Line
@ $D67B label=Draw_Line
D $D67B Draws a line between two points.
R $D67B D Vertical position of the first point
R $D67B E Horizontal position of the first point
R $D67B B Vertical position of the second point
R $D67B C Horizontal position of the second point
  $D67B,$05 Stash #REGbc, #REGde, #REGhl and #REGix on the stack.
  $D680,$07 Write #N$00 to;
. #LIST
. { *#R$E3F1 }
. { *#R$E3F2 }
. LIST#
  $D687,$03 Call #R$D6E7.
N $D68A Work out the width of the line, and if it goes to the left.
  $D68A,$02 Subtract the first horizontal position from the second.
  $D68C,$02 Jump to #R$D693 if the line goes to the right.
  $D68E,$02 Make the width positive.
  $D690,$03 Write a non-zero value to *#R$E3F1.
N $D693 Both ends of the line are drawn, so include one more.
@ $D693 label=Draw_Line_SetWidth
  $D693,$01 Increase the width by one.
  $D694,$03 Write it to *#R$E3F4.
  $D697,$01 Keep a copy in #REGe.
N $D698 Do the same for the height.
  $D698,$02 Subtract the first vertical position from the second.
  $D69A,$02 Jump to #R$D6A1 if the line goes down.
  $D69C,$02 Make the height positive.
  $D69E,$03 Write a non-zero value to *#R$E3F2.
N $D6A1 Include one more here too.
@ $D6A1 label=Draw_Line_SetHeight
  $D6A1,$01 Increase the height by one.
  $D6A2,$03 Write it to *#R$E3F5.
  $D6A5,$01 Keep a copy in #REGb.
  $D6A6,$07 Add the width and the height together and write the result to
. *#R$E3F9.
N $D6AD Work out the slope, which is how far to move vertically for each pixel
. across. The whole part is in the high byte.
  $D6AD,$02 Set the low byte of the height to #N$00.
  $D6AF,$01 Fetch the width.
  $D6B0,$03 Call #R$D84D.
  $D6B3,$03 Set the vertical distance in #REGde to #N($0000,$04,$04).
  $D6B6,$04 Point #REGix at *#R$E3F4.
N $D6BA Draw the pixels in this column.
@ $D6BA label=Draw_Line_Column
  $D6BA,$03 Call #R$D749.
  $D6BD,$06 Add the slope to the vertical distance.
  $D6C3,$02 Jump to #R$D6D9 if it hasn't reached a whole pixel yet.
@ $D6C5 label=Draw_Line_VerticalStep
  $D6C5,$04 Decrease the height which is left to draw by one.
  $D6C9,$02 Jump to #R$D6E1 if the line is finished.
  $D6CB,$03 Write the height back to *#R$E3F5.
  $D6CE,$03 Call #R$D810.
  $D6D1,$01 Take one whole pixel from the vertical distance.
  $D6D2,$02 Jump to #R$D6D9 if there are none left for this column.
  $D6D4,$03 Call #R$D749.
  $D6D7,$02 Jump back to #R$D6C5.
N $D6D9 Move across to the next column.
@ $D6D9 label=Draw_Line_HorizontalStep
  $D6D9,$03 Call #R$D7F6.
  $D6DC,$03 Decrease the width which is left to draw by one.
  $D6DF,$02 Jump back to #R$D6BA until the line is finished.
N $D6E1 The line has been drawn.
@ $D6E1 label=Draw_Line_Return
  $D6E1,$05 Restore #REGix, #REGhl, #REGde and #REGbc from the stack.
  $D6E6,$01 Return.

c $D6E7 Get Buffer Address
@ $D6E7 label=Get_Buffer_Address
D $D6E7 Converts a position in the play area to an address in #R$EA20, or to a
. screen address when #R$E404 is not set.
R $D6E7 D Vertical position
R $D6E7 E Horizontal position
R $D6E7 O:HL Address
  $D6E7,$06 Jump to #R$D71B if *#R$E404 shows that this is being drawn on the
. screen.
  $D6ED,$02 Stash #REGbc and #REGde on the stack.
N $D6EF Each row of the buffer is #N$14 bytes, so multiply the vertical position
. by #N$04 and by #N$10 and add them together.
  $D6EF,$03 Copy the vertical position into #REGhl.
  $D6F2,$04 Multiply it by #N($04), and keep a copy in #REGbc.
  $D6F6,$02 Multiply it by another #N$04.
  $D6F8,$01 Add the two together.
N $D6F9 Add the byte which the horizontal position is in.
  $D6F9,$07 Divide the horizontal position by #N$08.
  $D700,$04 Add it to the offset.
  $D704,$04 Add #R$EA20 to the offset.
N $D708 Find the pixel inside the byte.
  $D708,$01 Fetch the horizontal position.
  $D709,$02,b$01 Keep only bits 0-2.
  $D70B,$01 Keep the address in #REGde while the mask is fetched.
  $D70C,$08 Fetch the bit for this pixel from #R$E3B4.
  $D714,$03 Write it to *#R$E3F3.
  $D717,$01 Exchange the address back into #REGhl.
  $D718,$02 Restore #REGde and #REGbc from the stack.
  $D71A,$01 Return.

c $D71B Get Screen Address
@ $D71B label=Get_Screen_Address
D $D71B Converts a position in the play area to a screen buffer address.
R $D71B D Vertical position
R $D71B E Horizontal position
R $D71B O:HL Screen buffer address
  $D71B,$01 Stash the position on the stack.
  $D71C,$03 Add #N$08 to the horizontal position, as this is where the play area
. starts.
  $D71F,$06 Divide it by #N$08 to get the column.
  $D725,$01 Store the column in #REGl.
  $D726,$01 Fetch the original horizontal position.
  $D727,$02,b$01 Keep only bits 0-2.
  $D729,$01 Store this in #REGe.
  $D72A,$04 Add #N$28 to the vertical position, as this is where the play area
. starts.
N $D72E Convert the vertical position into the high byte of the screen address.
  $D72E,$06 Move bits 6-7 into bits 3-4.
  $D734,$02,b$01 Keep only bits 3-7.
  $D736,$02 Add the high byte of the start of the screen buffer.
  $D738,$01 Store this in #REGh.
  $D739,$01 Fetch the vertical position.
  $D73A,$02,b$01 Keep only bits 0-2.
  $D73C,$02 Add this to the high byte.
N $D73E The rest of the vertical position goes into the low byte.
  $D73E,$01 Fetch the vertical position.
  $D73F,$02,b$01 Keep only bits 3-5.
  $D741,$02 Move these into bits 5-7.
  $D743,$02 Add this to the low byte.
  $D745,$02 These two instructions have no effect.
  $D747,$01 Restore the position from the stack.
  $D748,$01 Return.

c $D749 Draw Line Pixel
@ $D749 label=Draw_Line_Pixel
D $D749 Draws the next pixel of a line, if the line pattern allows it. Longer
. lines also get some random pixels beside them for texture.
R $D749 HL Address to draw to
  $D749,$07 Rotate *#R$E3BC to the left, and write it back.
  $D750,$01 Return if there is a gap in the line here.
N $D751 Make a new random number.
  $D751,$01 Stash #REGde on the stack.
  $D752,$04 Fetch *#R$E3F6.
  $D756,$0A Mix up the two bytes to get the next number.
  $D760,$04 Write it back to *#R$E3F6.
  $D764,$05 Merge the pixel from *#R$E3F3 into the byte in the buffer.
N $D769 Use the random number to see if an extra pixel is needed.
  $D769,$03 Fetch the low byte of *#R$E3F6.
  $D76C,$01 Keep a copy in #REGd, for choosing the direction.
  $D76D,$02,b$01 Keep only bits 0-3.
  $D76F,$01 Store this in #REGe.
  $D770,$06 Jump to #R$D7F4 if *#R$E3FA is set.
  $D776,$07 Jump to #R$D7F4 if *#R$E3F9 is less than #N($32), as short lines are
. left clean.
  $D77D,$07 Jump to #R$D7F4 if *#R$E3BC isn't a solid line.
  $D784,$06 Jump to #R$D7F4 if the random number is higher than *#R$E3F8.
N $D78A Bits 6-7 of the random number choose which side of the line to draw on.
. Each one steps over, draws a pixel and then steps back. The texture level is
. changed while this happens, as the call can also add its own extra pixels.
  $D78A,$04 Jump to #R$D7C2 if bit 7 is set.
  $D78E,$04 Jump to #R$D7AA if bit 6 is set.
  $D792,$03 Call #R$D81D.
  $D795,$04 Stash *#R$E3F8 on the stack.
  $D799,$05 Write #N$0B to *#R$E3F8.
  $D79E,$03 Call #R$D749.
  $D7A1,$04 Restore *#R$E3F8 from the stack.
  $D7A5,$03 Call #R$D816.
  $D7A8,$02 Jump to #R$D7F4.
N $D7AA Draw a pixel below the line.
@ $D7AA label=Draw_Line_Pixel_Below
  $D7AA,$03 Call #R$D816.
  $D7AD,$04 Stash *#R$E3F8 on the stack.
  $D7B1,$05 Write #N$0B to *#R$E3F8.
  $D7B6,$03 Call #R$D749.
  $D7B9,$04 Restore *#R$E3F8 from the stack.
  $D7BD,$03 Call #R$D81D.
  $D7C0,$02 Jump to #R$D7F4.
N $D7C2 The pixel goes to one side instead.
@ $D7C2 label=Draw_Line_Pixel_TestSide
  $D7C2,$04 Jump to #R$D7DE if bit 6 is set.
  $D7C6,$03 Call #R$D7FC.
  $D7C9,$04 Stash *#R$E3F8 on the stack.
  $D7CD,$05 Write #N$0B to *#R$E3F8.
  $D7D2,$03 Call #R$D749.
  $D7D5,$04 Restore *#R$E3F8 from the stack.
  $D7D9,$03 Call #R$D806.
  $D7DC,$02 Jump to #R$D7F4.
N $D7DE Draw a pixel to the left of the line.
@ $D7DE label=Draw_Line_Pixel_Left
  $D7DE,$03 Call #R$D806.
  $D7E1,$04 Stash *#R$E3F8 on the stack.
  $D7E5,$05 Write #N$0B to *#R$E3F8.
  $D7EA,$03 Call #R$D749.
  $D7ED,$04 Restore *#R$E3F8 from the stack.
  $D7F1,$03 Call #R$D7FC.
N $D7F4 The position is back on the line again.
@ $D7F4 label=Draw_Line_Pixel_Return
  $D7F4,$01 Restore #REGde from the stack.
  $D7F5,$01 Return.

c $D7F6 Step Line Horizontally
@ $D7F6 label=Step_Line_Horizontally
D $D7F6 Moves one pixel to the left or the right, using the direction of the
. current line.
R $D7F6 HL Buffer address
R $D7F6 O:HL Updated buffer address
  $D7F6,$06 Jump to #R$D806 if *#R$E3F1 shows that the line goes to the left.
E $D7F6 Continue on to #R$D7FC.

c $D7FC Step Pixel Right
@ $D7FC label=Step_Pixel_Right
D $D7FC Moves the pixel mask one pixel to the right.
R $D7FC HL Buffer address
R $D7FC O:HL Updated buffer address
  $D7FC,$07 Rotate *#R$E3F3 to the right.
  $D803,$01 Return if this is still inside the same byte.
  $D804,$01 Move right by one byte.
  $D805,$01 Return.

c $D806 Step Pixel Left
@ $D806 label=Step_Pixel_Left
D $D806 Moves the pixel mask one pixel to the left.
R $D806 HL Buffer address
R $D806 O:HL Updated buffer address
  $D806,$07 Rotate *#R$E3F3 to the left.
  $D80D,$01 Return if this is still inside the same byte.
  $D80E,$01 Move left by one byte.
  $D80F,$01 Return.

c $D810 Step Line Vertically
@ $D810 label=Step_Line_Vertically
D $D810 Moves one row up or down, using the direction of the current line.
R $D810 HL Buffer address
R $D810 O:HL Updated buffer address
  $D810,$06 Jump to #R$D81D if *#R$E3F2 shows that the line goes up.
E $D810 Continue on to #R$D816.

c $D816 Step Buffer Row Down
@ $D816 label=Step_Buffer_Row_Down
D $D816 Moves down one row in #R$EA20, where each row is #N$14 bytes.
R $D816 HL Buffer address
R $D816 O:HL Updated buffer address
  $D816,$04 Add #N$14 to the low byte of the address.
  $D81A,$01 Return if the high byte doesn't need to change.
  $D81B,$01 Increase the high byte by one.
  $D81C,$01 Return.

c $D81D Step Buffer Row Up
@ $D81D label=Step_Buffer_Row_Up
D $D81D Moves up one row in #R$EA20.
R $D81D HL Buffer address
R $D81D O:HL Updated buffer address
  $D81D,$08 Subtract #N$14 from the address.
  $D825,$01 Return.

c $D826 Step Screen Row Down
@ $D826 label=Step_Screen_Row_Down
D $D826 Moves down one pixel row on the screen.
R $D826 HL Screen buffer address
R $D826 O:HL Updated screen buffer address
  $D826,$01 Move down one pixel row.
  $D827,$01 Fetch the high byte of the address.
  $D828,$02,b$01 Keep only bits 0-2.
  $D82A,$01 Return if this is still in the same character row.
N $D82B Move on to the next character row.
  $D82B,$04 Add #N$20 to the low byte of the address.
  $D82F,$01 Return if this has moved into the next third of the screen.
  $D830,$04 Subtract #N$08 from the high byte, to stay in the same third of the
. screen.
  $D834,$01 Return.

c $D835 Step Drawing Row Down
@ $D835 label=Step_Drawing_Row_Down
D $D835 Moves down one row, either in #R$EA20 or on the screen, using #R$E404.
R $D835 DE Address
R $D835 O:DE Updated address
  $D835,$06 Jump to #R$D847 if *#R$E404 shows that this is being drawn on the
. screen.
  $D83B,$01 Exchange the address into #REGhl.
  $D83C,$03 Call #R$D816.
  $D83F,$01 Exchange the address back into #REGde.
  $D840,$01 Return.

u $D841
D $D841 The same as #R$D81D, but for the address in #REGde.
R $D841 DE Buffer address
R $D841 O:DE Updated buffer address
C $D841,$01 Exchange the address into #REGhl.
C $D842,$03 Call #R$D81D.
C $D845,$01 Exchange the address back into #REGde.
C $D846,$01 Return.

c $D847 Step Screen Row Down From Destination
@ $D847 label=Step_ScreenRowDown_Destination
D $D847 The same as #R$D826, but for the address in #REGde.
R $D847 DE Screen buffer address
R $D847 O:DE Updated screen buffer address
  $D847,$01 Exchange the address into #REGhl.
  $D848,$03 Call #R$D826.
  $D84B,$01 Exchange the address back into #REGde.
  $D84C,$01 Return.

c $D84D Divide Number
@ $D84D label=Divide_Number
D $D84D Divides a 16-bit number by an 8-bit number.
R $D84D BC Number to divide
R $D84D A Number to divide by
R $D84D O:BC Result
  $D84D,$02 Stash #REGde and #REGhl on the stack.
  $D84F,$03 Copy the number to divide by into #REGde.
  $D852,$03 Set the remainder in #REGhl to #N($0000,$04,$04).
  $D855,$02 Set a counter in #REGa for all #N$10 bits.
@ $D857 label=Divide_Number_Loop
  $D857,$08 Move the next bit of the number into the remainder.
  $D85F,$01 Set the lowest bit of the result, in case the subtraction works.
  $D860,$03 Subtract the number to divide by from the remainder.
  $D863,$02 Jump to #R$D868 if it was large enough.
  $D865,$01 Reset the lowest bit of the result, as it wasn't.
  $D866,$02 Put the remainder back to what it was.
N $D868 Carry on with the next bit.
@ $D868 label=Divide_Number_NextBit
  $D868,$01 Decrease the bit counter by one.
  $D869,$02 Jump back to #R$D857 until every bit is done.
  $D86B,$02 Restore #REGhl and #REGde from the stack.
  $D86D,$01 Return.

b $D86E Control Methods
@ $D86E label=Table_ControlMethods
D $D86E The ports to read for each control method, as used by #R$D8B8. The first
. byte is used to flip the bits. After that there are three bytes each for up,
. down, left, right and fire: the low byte of the port, the high byte and the
. bit to test.
N $D86E Keys.
  $D86E,$01 Flips the bits.
  $D86F,$0F,$03
N $D87E Kempston joystick.
  $D87E,$01 Flips the bits.
  $D87F,$0F,$03
N $D88E Sinclair joystick.
  $D88E,$01 Flips the bits.
  $D88F,$0F,$03
N $D89E Cursor joystick.
  $D89E,$01 Flips the bits.
  $D89F,$0F,$03

b $D8AE Control Handlers
@ $D8AE label=Table_ControlHandlers
D $D8AE The routines for up, down, left, right and fire.
W $D8AE,$0A,$02

c $D8B8 Read Controls
@ $D8B8 label=Read_Controls
D $D8B8 Reads the current control method, and moves the pointer.
  $D8B8,$04 Write #N$00 to *#R$E3E7.
  $D8BC,$06 Copy *#R$E3ED to *#R$E3EF.
N $D8C2 Find the entry for the current control method.
  $D8C2,$0A Create an offset from *#R$E3E8 (#N$10 bytes for each) in #REGde.
  $D8CC,$04 Add it to #R$D86E.
  $D8D0,$01 Fetch the byte which is used to flip the bits into #REGe.
  $D8D1,$01 Move on to the first port.
  $D8D2,$04 Point #REGix at #R$D8AE.
  $D8D6,$04 Fetch the pointer position from *#R$E3EB.
  $D8DA,$02 Set a counter in #REGd for the #N$05 controls.
N $D8DC The port number is written straight into the instruction which reads it.
@ $D8DC label=Read_Controls_Loop
  $D8DC,$01 Fetch the low byte of the port.
  $D8DD,$01 Move on to the high byte.
  $D8DE,$03 Write the low byte of the port to *#R$D8E3(#N$D8E4).
  $D8E1,$01 Fetch the high byte of the port.
  $D8E2,$01 Move on to the bit to test.
  $D8E3,$02 Read from the port.
  $D8E5,$01 Flip the bits if this control method needs it, so that they are
. always zero when pressed.
  $D8E6,$01 Keep only the bit for this control.
  $D8E7,$01 Move on to the next control.
  $D8E8,$04 Stash the counter, the table pointer and the handler pointer on the
. stack.
  $D8EC,$03 Call #R$D911 if this control is being pressed.
  $D8EF,$04 Restore the handler pointer, the table pointer and the counter from
. the stack.
  $D8F3,$04 Move on to the next handler.
  $D8F7,$01 Decrease the counter by one.
  $D8F8,$02 Jump back to #R$D8DC until all five controls have been read.
N $D8FA Store the new position, and work out where it is on the screen.
  $D8FA,$04 Write the pointer position to *#R$E3EB.
  $D8FE,$04 Fetch it again into #REGde.
  $D902,$08 Make the position relative to the top left of the play area, as
. #R$D71B adds this back on.
  $D90A,$03 Call #R$D71B.
  $D90D,$03 Write the screen address to *#R$E3ED.
  $D910,$01 Return.

c $D911 Run Control Handler
@ $D911 label=Run_Control_Handler
D $D911 Jumps to one of the routines in #R$D8AE.
R $D911 IX Pointer to the entry in the table
  $D911,$06 Fetch the address of the routine.
  $D917,$01 Stash it on the stack, so that returning will jump to it.
  $D918,$01 Return.

c $D919 Move Pointer Up
@ $D919 label=Move_Pointer_Up
D $D919 Moves the pointer up by three pixels.
R $D919 B Vertical position
R $D919 C Horizontal position
R $D919 O:B Updated vertical position
  $D919,$04 Return if the vertical position is less than #N($03), as the pointer
. is at the top of the screen.
  $D91D,$03 Move up by #N$03 pixels.
  $D920,$01 Return.

c $D921 Move Pointer Down
@ $D921 label=Move_Pointer_Down
D $D921 Moves the pointer down by three pixels.
R $D921 B Vertical position
R $D921 C Horizontal position
R $D921 O:B Updated vertical position
  $D921,$04 Return if the vertical position is #N$AD or more, as the pointer is
. at the bottom of the screen.
  $D925,$03 Move down by #N$03 pixels.
  $D928,$01 Return.

c $D929 Move Pointer Left
@ $D929 label=Move_Pointer_Left
D $D929 Moves the pointer left by three pixels.
R $D929 B Vertical position
R $D929 C Horizontal position
R $D929 O:C Updated horizontal position
  $D929,$04 Return if the horizontal position is less than #N($03), as the
. pointer is at the left of the screen.
  $D92D,$03 Move left by #N$03 pixels.
  $D930,$01 Return.

c $D931 Move Pointer Right
@ $D931 label=Move_Pointer_Right
D $D931 Moves the pointer right by three pixels.
R $D931 B Vertical position
R $D931 C Horizontal position
R $D931 O:C Updated horizontal position
  $D931,$04 Return if the horizontal position is #N$ED or more, as the pointer
. is at the right of the screen.
  $D935,$03 Move right by #N$03 pixels.
  $D938,$01 Return.

c $D939 Set Fire Pressed
@ $D939 label=Set_Fire_Pressed
D $D939 Sets #R$E3E7 to show that fire has been pressed.
  $D939,$05 Write #N$FF to *#R$E3E7.
  $D93E,$01 Return.

u $D93F
D $D93F This is never reached, as #R$D939 has already returned.
C $D93F,$01 Return.

c $D940 Save Pointer Background
@ $D940 label=Save_Pointer_Background
D $D940 Copies the part of the screen which is about to be covered by the
. pointer to #R$E384.
  $D940,$03 Fetch the screen position of the pointer from *#R$E3ED.
  $D943,$03 Point #REGde at #R$E384.
  $D946,$02 Set a counter in #REGb for the #N$10 rows of the pointer.
@ $D948 label=Save_Pointer_Background_Loop
  $D948,$01 Stash the row counter on the stack.
  $D949,$06 Copy #N$03 bytes from the screen.
  $D94F,$03 Move back to the start of the row.
  $D952,$03 Call #R$D826 to move down one row.
  $D955,$01 Restore the row counter from the stack.
  $D956,$02 Decrease the row counter by one and loop back to #R$D948 until every
. row is saved.
  $D958,$01 Return.

c $D959 Add Offset
@ $D959 label=Add_Offset
D $D959 Adds a small number to an address.
R $D959 A Number to add
R $D959 HL Address
R $D959 O:HL Updated address
  $D959,$02 Add the number to the low byte of the address.
  $D95B,$01 Return if the high byte doesn't need to change.
  $D95C,$01 Increase the high byte by one.
  $D95D,$01 Return.

u $D95E
D $D95E The same as #R$D959, but for an address in #REGde.
R $D95E A Number to add
R $D95E DE Address
R $D95E O:DE Updated address
C $D95E,$02 Add the number to the low byte of the address.
C $D960,$01 Return if the high byte doesn't need to change.
C $D961,$01 Increase the high byte by one.
C $D962,$01 Return.

c $D963 Update Pointer
@ $D963 label=Update_Pointer
D $D963 Removes the pointer and draws it again at its new position. The message
. is also scrolled here if the pointer is in the lower part of the screen.
  $D963,$03 Call #R$DC4A.
  $D966,$08 Call #R$D353 if *#R$E3EC is #N$50 or more. The pointer is off the
. screen here, so it can't be damaged by the message.
E $D963 Continue on to #R$D96E.

c $D96E Draw Pointer
@ $D96E label=Draw_Pointer
D $D96E Draws the pointer on the screen, after saving what is underneath it. If
. there is a zombie then this is the target when a gun is being used, or
. otherwise the hand.
  $D96E,$06 Copy *#R$E3ED to *#R$E3EF.
  $D974,$05 Return if *#R$E413 is #N($00), as the pointer is hidden.
  $D979,$03 Call #R$D940.
  $D97C,$05 Write #N$01 to *#R$E412.
  $D981,$02 Set a counter in #REGb for the #N$10 rows of the pointer.
N $D983 Choose which pointer to draw.
  $D983,$03 Fetch *#R$E3DF.
  $D986,$06 Jump to #R$D99D if *#R$E3E1 shows that there is no zombie.
  $D98C,$03 Point #REGhl at #R$E024.
  $D98F,$07 Jump to #R$D99D if *#R$E3E4 is less than #N($09), as this isn't a
. gun.
  $D996,$04 Jump to #R$D99D if it is #N$0C or more, as this isn't a gun either.
  $D99A,$03 Point #REGhl at #R$DE01.
N $D99D The graphic has been chosen.
@ $D99D label=Draw_Pointer_SetPosition
  $D99D,$04 Fetch the screen position from *#R$E3ED.
N $D9A1 Collect both halves of the row in the shadow registers, with a third
. byte for when it is shifted.
@ $D9A1 label=Draw_Pointer_Row
  $D9A1,$04 Fetch the first mask byte into #REGb'.
  $D9A5,$04 Fetch the first pixel byte into #REGh'.
  $D9A9,$03 Set the third mask byte in #REGe' to #N$FF and the third pixel byte
. in #REGd' to #N$00.
  $D9AC,$01 Switch back to the normal registers.
  $D9AD,$05 Fetch the second mask byte into #REGc'.
  $D9B2,$05 Fetch the second pixel byte into #REGl'.
N $D9B7 Shift the row to the right, so that the pointer can move by less than
. one character square.
  $D9B7,$03 Fetch *#R$E3EB.
  $D9BA,$02,b$01 Keep only bits 0-2.
  $D9BC,$02 Jump to #R$D9CF if there is nothing to shift.
@ $D9BE label=Draw_Pointer_Shift_Loop
  $D9BE,$07 Shift the mask to the right by one pixel, adding a set bit on the
. left.
  $D9C5,$07 Shift the pixels to the right by one pixel, adding a reset bit on
. the left.
  $D9CC,$01 Decrease the shift counter by one.
  $D9CD,$02 Jump back to #R$D9BE until the row is in the right place.
N $D9CF Draw all three bytes. The mask cuts a hole in what is on the screen, and
. then the pixels are merged into it.
@ $D9CF label=Draw_Pointer_DrawRow
  $D9CF,$07 Draw the first byte.
  $D9D6,$01 Move right by one byte.
  $D9D7,$06 Draw the second byte.
  $D9DD,$01 Move right by one byte.
  $D9DE,$06 Draw the third byte.
  $D9E4,$02 Move back to the start of the row.
  $D9E6,$03 Call #R$D847 to move down one row.
  $D9E9,$02 Decrease the row counter by one and loop back to #R$D9A1 until the
. pointer is drawn.
  $D9EB,$01 Return.

b $D9EC Status Bar Addresses
@ $D9EC label=Table_StatusBarAddresses
D $D9EC Where each of the three status bars is on the screen.
W $D9EC,$06,$02

c $D9F2 Display Status Bars
@ $D9F2 label=Display_Status_Bars
D $D9F2 Draws each of the three status bars, but only if its value has changed
. since the last time.
  $D9F2,$03 Point #REGde at *#R$E3D9.
  $D9F5,$03 Point #REGhl at *#R$E095.
  $D9F8,$04 Point #REGix at #R$D9EC.
  $D9FC,$02 Set a counter in #REGb for the #N$03 status bars.
@ $D9FE label=Display_Status_Bars_Loop
  $D9FE,$04 Jump to #R$DA43 if the status level hasn't changed since it was last
. drawn.
  $DA02,$03 Stash the counter and both pointers on the stack.
  $DA05,$01 Store the new status level, so that it isn't drawn again next time.
N $DA06 Remove the pointer first, in case it is over the status bar.
  $DA06,$01 Stash the status level on the stack.
  $DA07,$01 Disable interrupts.
  $DA08,$03 Call #R$DC4A.
  $DA0B,$01 Restore the status level from the stack.
  $DA0C,$06 Fetch the screen position of the status bar.
  $DA12,$02 Set a counter in #REGc for the #N$04 rows of the status bar.
@ $DA14 label=Display_Status_Bars_Row
  $DA14,$01 Stash the status level on the stack.
  $DA15,$02 Stash the screen position on the stack twice.
  $DA17,$02 Set a counter in #REGb for the #N$07 bytes in each row.
@ $DA19 label=Display_Status_Bars_ClearByte_Loop
  $DA19,$02 Clear one byte.
  $DA1B,$01 Move right by one byte.
  $DA1C,$02 Decrease the byte counter by one and loop back to #R$DA19 until the
. row is clear.
  $DA1E,$01 Restore the screen position from the stack.
N $DA1F Draw as many whole bytes as possible.
@ $DA1F label=Display_Status_Bars_WholeByte_Loop
  $DA1F,$04 Jump to #R$DA2A if there are less than #N$08 pixels left.
  $DA23,$02 Subtract #N$08 from the pixels.
  $DA25,$02 Fill the whole byte.
  $DA27,$01 Move right by one byte.
  $DA28,$02 Jump back to #R$DA1F.
N $DA2A Draw whatever is left over.
@ $DA2A label=Display_Status_Bars_TestPart
  $DA2A,$03 Jump to #R$DA34 if there is nothing left.
  $DA2D,$01 Set a counter in #REGb for the pixels which are left.
  $DA2E,$01 Start with an empty byte.
@ $DA2F label=Display_Status_Bars_Pixel_Loop
  $DA2F,$02 Add one more pixel from the left.
  $DA31,$02 Decrease the pixel counter by one and loop back to #R$DA2F until
. they have all been added.
  $DA33,$01 Write the byte to the screen.
N $DA34 Carry on with the next row.
@ $DA34 label=Display_Status_Bars_NextRow
  $DA34,$01 Restore the screen position from the stack.
  $DA35,$03 Call #R$D826 to move down one row.
  $DA38,$01 Restore the status level from the stack.
  $DA39,$01 Decrease the row counter by one.
  $DA3A,$02 Jump back to #R$DA14 until the status bar is drawn.
  $DA3C,$03 Call #R$D96E.
  $DA3F,$01 Enable interrupts.
  $DA40,$03 Restore both pointers and the counter from the stack.
N $DA43 Move on to the next status bar.
@ $DA43 label=Display_Status_Bars_Next
  $DA43,$02 Move both pointers on to the next status level.
  $DA45,$04 Move on to the next screen position.
  $DA49,$02 Decrease the counter by one and loop back to #R$D9FE until all three
. have been tested.
  $DA4B,$01 Return.

c $DA4C Decrease Status Level
@ $DA4C label=Decrease_Status_Level
D $DA4C Takes one from a status level, unless it is already #N$00.
R $DA4C DE Pointer to the status level
  $DA4C,$01 Fetch the status level.
  $DA4D,$02 Return if it is #N($00), as there is nothing left to take.
  $DA4F,$02 Decrease the status level by one.
  $DA51,$01 Return.

c $DA52 Increase Status Level
@ $DA52 label=Increase_Status_Level
D $DA52 Adds one to a status level, up to a maximum of #N$37.
R $DA52 DE Pointer to the status level
  $DA52,$01 Fetch the status level.
  $DA53,$03 Return if it is #N($37), as it is already full.
  $DA56,$02 Increase the status level by one.
  $DA58,$01 Return.

c $DA59 Display Clock
@ $DA59 label=Display_Clock
D $DA59 Prints the time whenever the seconds have changed. The colon flashes.
  $DA59,$04 Copy *#R$E3FE into #REGc.
  $DA5D,$05 Return if it is the same as *#R$E3C0, as the clock hasn't changed.
  $DA62,$03 Write the new value to *#R$E3FE.
  $DA65,$03 Point #REGhl at *#R$E3C2.
  $DA68,$02 Set a counter in #REGb for the #N$02 parts of the clock.
  $DA6A,$03 Point #REGde at #N$48D9 (screen buffer).
N $DA6D Each part is two digits, with one in each half of the byte.
@ $DA6D label=Display_Clock_Loop
  $DA6D,$02 Fetch the hours or the minutes, and keep a copy in #REGc.
  $DA6F,$04 Move the first digit into bits 0-3.
  $DA73,$02,b$01 Keep only bits 0-3.
  $DA75,$02,b$01 Convert the digit into a character.
  $DA77,$03 Call #R$DC9B.
  $DA7A,$01 Move right by one character.
  $DA7B,$01 Fetch the copy again for the second digit.
  $DA7C,$02,b$01 Keep only bits 0-3.
  $DA7E,$02,b$01 Convert the digit into a character.
  $DA80,$03 Call #R$DC9B.
  $DA83,$01 Decrease the counter by one.
  $DA84,$02 Jump to #R$DA9B if both parts have been printed.
N $DA86 Print the colon, or a space to make it flash.
  $DA86,$01 Move right by one character.
  $DA87,$03 Fetch *#R$E3C0.
  $DA8A,$02,b$01 Keep only bit 4.
  $DA8C,$02 Jump to #R$DA92 if this isn't set.
  $DA8E,$02 Set the character to a colon.
  $DA90,$02 Jump to #R$DA94.
N $DA92 The colon is off.
@ $DA92 label=Display_Clock_Space
  $DA92,$02 Set the character to a space.
N $DA94 Print whichever was chosen.
@ $DA94 label=Display_Clock_PrintSeparator
  $DA94,$03 Call #R$DC9B.
  $DA97,$01 Move right by one character.
  $DA98,$01 Move on to the minutes, which are stored just before the hours.
  $DA99,$02 Jump back to #R$DA6D.
N $DA9B The clock has been printed.
@ $DA9B label=Display_Clock_Return
  $DA9B,$01 Return.

c $DA9C Update Clock
@ $DA9C label=Update_Clock
D $DA9C Moves the clock on by one interrupt. Does nothing while the game is
. paused.
  $DA9C,$05 Return if *#R$E414 is not #N($00), as the game is paused.
  $DAA1,$04 Decrease *#R$E3BF by one.
  $DAA5,$01 Return if it hasn't reached #N$00.
N $DAA6 This happens on every fourth interrupt.
  $DAA6,$02 Write #N$04 to *#R$E3BF.
  $DAA8,$02 Decrease *#R$E3C0 by one.
  $DAAA,$01 Return if it hasn't reached #N$00.
N $DAAB One minute of game time has passed. This takes just under five seconds.
  $DAAB,$02 Write #N$3C to *#R$E3C0.
  $DAAD,$06 Add one to *#R$E3C1.
  $DAB3,$03 Return if the minutes are not #N($60), as the hour hasn't changed.
N $DAB6 Start the next hour.
  $DAB6,$02 Write #N$00 to *#R$E3C1.
  $DAB8,$06 Add one to *#R$E3C2.
  $DABE,$03 Return if the hours are not #N($24), as it isn't midnight.
  $DAC1,$02 Write #N$00 to *#R$E3C2.
  $DAC3,$01 Return.

c $DAC4 Draw Room
@ $DAC4 label=Draw_Room
D $DAC4 Draws the outline of a room, then the tiles and finally any objects
. which are in it.
R $DAC4 A Room number
  $DAC4,$01 Stash the room number on the stack.
  $DAC5,$01 Copy the room number into #REGc.
  $DAC6,$04 Create an offset from the room number (two bytes for each) in
. #REGde.
  $DACA,$08 Fetch the offset of the outline from #R$6000. Rooms are numbered
. from #N($01), so this starts from two bytes before the table.
  $DAD2,$04 Add #R$60A6 to get the address of the outline.
  $DAD6,$01 Stash the room number on the stack.
  $DAD7,$03 Call #R$D639.
  $DADA,$01 Restore the room number from the stack.
N $DADB Find the tiles for this room, by counting the terminators before it.
  $DADB,$03 Point #REGhl at #R$C274.
  $DADE,$01 Set a counter in #REGe from the room number.
@ $DADF label=Draw_Room_FindTiles
  $DADF,$01 Decrease the room counter by one.
  $DAE0,$02 Jump to #R$DAEC if this is the right room.
@ $DAE2 label=Draw_Room_FindTiles_Loop
  $DAE2,$01 Fetch the tile number.
  $DAE3,$01 Move on to the next byte.
  $DAE4,$04 Jump back to #R$DADF if this is the terminator.
  $DAE8,$02 Skip the position of the tile.
  $DAEA,$02 Jump back to #R$DAE2.
N $DAEC Draw all of the tiles in the room.
@ $DAEC label=Draw_Room_NextTile
  $DAEC,$01 Fetch the tile number.
  $DAED,$04 Jump to #R$DB27 if this is the terminator.
  $DAF1,$01 Copy the tile number into #REGc.
  $DAF2,$02 Fetch the horizontal position into #REGe.
  $DAF4,$02 Fetch the vertical position into #REGd.
  $DAF6,$02 Move on to the next tile, and stash the pointer on the stack.
  $DAF8,$03 Call #R$D6E7.
  $DAFB,$01 Stash the address on the stack.
  $DAFC,$03 Copy the tile number into #REGbc and stash it on the stack.
  $DAFF,$03 Set the length of #R$9A78 in #REGde, as the heights come straight
. after the widths.
  $DB02,$05 Fetch the width of the tile from #R$9A78.
  $DB07,$02 Fetch the height of the tile from #R$9B59.
  $DB09,$03 Point #REGhl at #R$98B6.
  $DB0C,$01 Restore the tile number from the stack.
  $DB0D,$05 Fetch the offset of the tile, using two bytes for each.
  $DB12,$04 Add #R$9C3A to get the address of the tile.
  $DB16,$01 Restore the address to draw to from the stack.
N $DB17 Copy the tile into the room.
@ $DB17 label=Draw_Room_TileRow_Loop
  $DB17,$02 Stash the size and the address on the stack.
  $DB19,$04 Copy one row of the tile.
  $DB1D,$02 Restore the address and the size from the stack.
  $DB1F,$03 Call #R$D835 to move down one row.
  $DB22,$02 Decrease the row counter by one and loop back to #R$DB17 until the
. tile is drawn.
  $DB24,$01 Restore the tiles pointer from the stack.
  $DB25,$02 Jump back to #R$DAEC.
N $DB27 Draw all of the objects which are in the room.
@ $DB27 label=Draw_Room_Objects
  $DB27,$04 Write #N$00 to *#R$E3FC.
  $DB2B,$02 Restore the room number from the stack into #REGc.
  $DB2D,$03 Point #REGhl at #R$F420.
  $DB30,$02 Set the object number in #REGb to #N$00.
@ $DB32 label=Draw_Room_Objects_Loop
  $DB32,$02 Stash the object number, the room number and the object pointer on
. the stack.
  $DB34,$05 Call #R$DB5A if the object is in this room.
  $DB39,$01 Restore the object pointer from the stack.
  $DB3A,$04 Add #N($0007,$04,$04) to move on to the next object.
  $DB3E,$01 Restore the object number and the room number from the stack.
  $DB3F,$01 Increase the object number by one.
  $DB40,$05 Jump back to #R$DB32 until all #N$6F objects have been tested.
  $DB45,$01 Return.

c $DB46 Draw Held Object
@ $DB46 label=Draw_Held_Object
D $DB46 Draws the held object. The object number is also stored in #R$E3FD if
. the object is an open container.
R $DB46 HL Pointer to the object data
R $DB46 B Object number
  $DB46,$01 Stash the object pointer on the stack.
  $DB47,$03 Copy the object pointer into #REGix (using the stack).
  $DB4A,$03 Fetch the flags of the object.
  $DB4D,$02,b$01 Keep only bits 4 and 7, which are for a container and for being
. open.
  $DB4F,$04 Jump to #R$DB57 if this isn't an open container.
  $DB53,$04 Write the object number to *#R$E3FD.
N $DB57 It's drawn in the same way as any other object.
@ $DB57 label=Draw_Held_Object_Draw
  $DB57,$01 Restore the object pointer from the stack.
  $DB58,$02 Jump to #R$DB6C.

c $DB5A Draw Room Object
@ $DB5A label=Draw_Room_Object
D $DB5A Draws an object which is in the room. The object number is also stored
. in #R$E3FC if the object is an open container.
R $DB5A HL Pointer to the object data
R $DB5A B Object number
  $DB5A,$01 Stash the object pointer on the stack.
  $DB5B,$03 Copy the object pointer into #REGix (using the stack).
  $DB5E,$03 Fetch the flags of the object.
  $DB61,$02,b$01 Keep only bits 4 and 7, which are for a container and for being
. open.
  $DB63,$04 Jump to #R$DB6B if this isn't an open container.
  $DB67,$04 Write the object number to *#R$E3FC.
N $DB6B It's drawn in the same way as any other object.
@ $DB6B label=Draw_Room_Object_Draw
  $DB6B,$01 Restore the object pointer from the stack.
E $DB5A Continue on to #R$DB6C.

c $DB6C Draw Object
@ $DB6C label=Draw_Object
D $DB6C Draws an object, if it is visible.
R $DB6C HL Pointer to the object data
  $DB6C,$01 Move on to the size of the object.
  $DB6D,$02 Stash the size on the stack.
  $DB6F,$04 Fetch the offset of the graphic into #REGde.
  $DB73,$02 Move on to the position, and stash the offset on the stack.
  $DB75,$03 Fetch the horizontal position into #REGe and the vertical position
. into #REGd.
  $DB78,$01 Move on to the flags.
  $DB79,$04 Jump to #R$DB80 if bit 7 shows that the object is visible.
  $DB7D,$02 Remove the offset and the size from the stack.
  $DB7F,$01 Return.
N $DB80 The object can be seen.
@ $DB80 label=Draw_Object_Visible
  $DB80,$03 Copy the pointer to the flags into #REGix (using the stack).
  $DB83,$03 Call #R$D6E7.
  $DB86,$01 Exchange the address to draw to into #REGde.
  $DB87,$01 Restore the offset of the graphic from the stack.
  $DB88,$04 Add #R$F730 to get the address of the graphic.
  $DB8C,$02 Restore the size from the stack, and keep a copy in #REGc.
  $DB8E,$02,b$01 Keep only bits 0-3, which is the height in characters.
  $DB90,$04 Multiply it by #N$08 to get the height in rows.
  $DB94,$08 Move the width into bits 0-3 of #REGc.
N $DB9C Objects which can be picked up are merged with the background, and all
. of the others replace it.
  $DB9C,$07 Jump to #R$DC5E if bit 6 of the flags is not set.
  $DBA3,$03 Jump to #R$DC7F.

c $DBA6 Handler: Interrupt
@ $DBA6 label=Handler_Interrupt
D $DBA6 Runs on every interrupt. Updates the pointer, the clock and the message,
. and reads the controls. The order depends on how far down the screen the
. pointer is.
  $DBA6,$0C Stash all of the registers on the stack, except for #REGaf'.
  $DBB2,$05 Compare *#R$E3EC with #N$50.
  $DBB7,$01 Stash the result on the stack.
  $DBB8,$02 Jump to #R$DBBD if the pointer is in the lower part of the screen.
N $DBBA The pointer is high up, so move it straight away.
  $DBBA,$03 Call #R$D963.
N $DBBD The clock runs all of the time.
@ $DBBD label=Handler_Interrupt_UpdateClock
  $DBBD,$03 Call #R$DA9C.
  $DBC0,$03 Call #R$DA59.
  $DBC3,$01 Restore the result from the stack.
  $DBC4,$02 Jump to #R$DBC9 if the pointer has already been moved.
  $DBC6,$03 Call #R$D963.
N $DBC9 The rest can be done at any time.
@ $DBC9 label=Handler_Interrupt_Finish
  $DBC9,$03 Call #R$DA59.
  $DBCC,$08 Call #R$D353 if *#R$E3EC is less than #N($50), as #R$D963 only does
. this when the pointer is lower down.
  $DBD4,$03 Call #R$D8B8.
  $DBD7,$01 Enable interrupts.
  $DBD8,$0C Restore all of the registers from the stack.
  $DBE4,$02 Return.

c $DBE6 Update Zombie Attack
@ $DBE6 label=Update_Zombie_Attack
D $DBE6 Counts down to the next attack while there is a zombie in the room. An
. attack lowers the food and health levels by five.
  $DBE6,$05 Return if *#R$E3E1 is #N($00), as there is no zombie.
  $DBEB,$07 Jump to #R$DC0A if *#R$E3E2 is not #N$00.
N $DBF2 The zombie attacks!
  $DBF2,$02 Set a counter in #REGb of #N$05.
@ $DBF4 label=Update_Zombie_Attack_Loop
  $DBF4,$03 Point #REGde at *#R$E3DA.
  $DBF7,$03 Call #R$DA4C.
  $DBFA,$03 Point #REGde at *#R$E3D9.
  $DBFD,$03 Call #R$DA4C.
  $DC00,$02 Decrease the counter by one and loop back to #R$DBF4 until both have
. been lowered by #N$05.
N $DC02 #HTML(#AUDIO0(zombie-attack.wav)(#INCLUDE(ZombieAttack)))
  $DC02,$05 Play the "zombie attack" sound (#N$01) using #R$D60D.
  $DC07,$02 Write #N$32 to *#R$E3E2, so that the next attack comes sooner than
. the first one.
  $DC09,$01 Return.
N $DC0A It isn't time for the next attack yet.
N $DC0A See #POKE(immunity,Immunity).
@ $DC0A label=Update_Zombie_Attack_Decrease
  $DC0A,$01 Take one from the time left until the next attack.
  $DC0B,$01 Return.

c $DC0C Draw Zombie
@ $DC0C label=Draw_Zombie
D $DC0C Draws the zombie (or the punk, once all of the zombies have been
. cleared) into #R$EA20.
  $DC0C,$05 Return if *#R$E3E1 is #N($00), as there is no zombie.
N $DC11 Choose between the two graphics.
  $DC11,$04 Point #REGix at the mask at #R$E6A0.
  $DC15,$03 Point #REGhl at the pixels at #R$E520.
  $DC18,$06 Jump to #R$DC25 if *#R$E408 is not #N($00), as only the punks are
. left.
  $DC1E,$04 Point #REGix at the mask at #R$F120.
  $DC22,$03 Point #REGhl at the pixels at #R$F2A0.
N $DC25 The zombie is always in the same place.
@ $DC25 label=Draw_Zombie_SetPosition
  $DC25,$02 Set a counter in #REGc for the #N$30 rows of the zombie.
  $DC27,$03 Point #REGde at #R$EA20(#N$ECA7).
@ $DC2A label=Draw_Zombie_Row
  $DC2A,$01 Stash the buffer position on the stack.
  $DC2B,$02 Set a counter in #REGb for the #N$08 bytes in each row.
@ $DC2D label=Draw_Zombie_Byte_Loop
  $DC2D,$01 Stash the counters on the stack.
  $DC2E,$04 Fetch the mask, and keep a copy in #REGb.
  $DC32,$02 Keep the part of the background which is around the zombie.
  $DC34,$01 Store this in #REGc.
  $DC35,$01 Fetch the mask again.
  $DC36,$02,b$01 Flip all of the bits.
  $DC38,$01 Keep only the pixels which are inside the zombie.
  $DC39,$01 Merge the two together.
  $DC3A,$01 Write the result to the buffer.
  $DC3B,$04 Move on to the next byte of the buffer, the mask and the pixels.
  $DC3F,$01 Restore the counters from the stack.
  $DC40,$02 Decrease the byte counter by one and loop back to #R$DC2D until the
. row is drawn.
  $DC42,$01 Restore the buffer position from the stack.
  $DC43,$03 Call #R$D835 to move down one row.
  $DC46,$01 Decrease the row counter by one.
  $DC47,$02 Jump back to #R$DC2A until the zombie is drawn.
  $DC49,$01 Return.

c $DC4A Restore Pointer Background
@ $DC4A label=Restore_Pointer_Background
D $DC4A Removes the pointer by putting back the part of the screen it covers.
  $DC4A,$05 Return if *#R$E412 is #N($00), as the pointer isn't on the screen.
  $DC4F,$04 Write #N$00 to *#R$E412.
  $DC53,$03 Point #REGhl at #R$E384.
  $DC56,$04 Fetch the screen position from *#R$E3EF.
  $DC5A,$04 Set a width of #N$03 and a height of #N$10.
N $DC5E Objects are also drawn from here, when they replace the background.
@ $DC5E label=Draw_Replaced_Graphic
  $DC5E,$02 Stash the size and the address on the stack.
  $DC60,$04 Copy one row.
  $DC64,$02 Restore the address and the size from the stack.
  $DC66,$03 Call #R$D835 to move down one row.
  $DC69,$02 Decrease the row counter by one and loop back to #R$DC5E until every
. row is drawn.
  $DC6B,$01 Return.

c $DC6C Draw Inverted Graphic
@ $DC6C label=Draw_Inverted_Graphic
D $DC6C Copies a graphic to the screen with all of its bits flipped.
R $DC6C HL Pointer to the graphic
R $DC6C DE Screen buffer address
R $DC6C B Height
R $DC6C C Width in bytes
  $DC6C,$02 Stash the size and the screen position on the stack.
@ $DC6E label=Draw_Inverted_Graphic_Byte_Loop
  $DC6E,$01 Fetch a byte of the graphic.
  $DC6F,$02,b$01 Flip all of the bits.
  $DC71,$01 Write it to the screen.
  $DC72,$02 Move on to the next byte.
  $DC74,$01 Decrease the byte counter by one.
  $DC75,$02 Jump back to #R$DC6E until the row is drawn.
  $DC77,$02 Restore the screen position and the size from the stack.
  $DC79,$03 Call #R$D847 to move down one row.
  $DC7C,$02 Decrease the row counter by one and loop back to #R$DC6C until every
. row is drawn.
  $DC7E,$01 Return.

c $DC7F Draw Merged Graphic
@ $DC7F label=Draw_Merged_Graphic
D $DC7F Draws a graphic over the top of what is already there.
R $DC7F HL Pointer to the graphic
R $DC7F DE Address to draw to
R $DC7F B Height
R $DC7F C Width in bytes
  $DC7F,$02 Stash the size and the address on the stack.
@ $DC81 label=Draw_Merged_Graphic_Byte_Loop
  $DC81,$03 Merge a byte of the graphic with the background.
  $DC84,$02 Move on to the next byte.
  $DC86,$01 Decrease the byte counter by one.
  $DC87,$02 Jump back to #R$DC81 until the row is drawn.
  $DC89,$02 Restore the address and the size from the stack.
  $DC8B,$03 Call #R$D835 to move down one row.
  $DC8E,$02 Decrease the row counter by one and loop back to #R$DC7F until every
. row is drawn.
  $DC90,$01 Return.

c $DC91 Print String
@ $DC91 label=Print_String
D $DC91 Prints text on the screen until it reaches a zero byte.
R $DC91 HL Pointer to the text
R $DC91 DE Screen buffer address
  $DC91,$01 Fetch a character.
  $DC92,$02 Return if this is the terminator, as it is the end of the text.
  $DC94,$03 Call #R$DC9B.
  $DC97,$01 Move right by one character.
  $DC98,$01 Move on to the next character.
  $DC99,$02 Jump back to #R$DC91.

c $DC9B Print Character
@ $DC9B label=Print_Character
D $DC9B Prints one character in a bold version of the ROM font.
R $DC9B A Character to print
R $DC9B DE Screen buffer address
  $DC9B,$03 Stash #REGbc, #REGde and #REGhl on the stack.
  $DC9E,$06 Multiply the character by #N$08.
  $DCA4,$04 Add #SKOOLKID$3D00(CHARACTER SET), less the #N$0100 bytes for the
. #N$20 characters which aren't in the font.
  $DCA8,$02 Set a counter in #REGb for the #N$08 rows of the character.
@ $DCAA label=Print_Character_Loop
  $DCAA,$03 Fetch a row of the character, and merge it with a copy which is one
. pixel to the right to make it bold.
  $DCAD,$01 Write it to the screen.
  $DCAE,$02 Move on to the next row.
  $DCB0,$02 Decrease the row counter by one and loop back to #R$DCAA until the
. character is printed.
  $DCB2,$03 Restore #REGhl, #REGde and #REGbc from the stack.
  $DCB5,$01 Return.

c $DCB6 Get Character Record
@ $DCB6 label=Get_Character_Record
D $DCB6 Finds the record of the current character, ready for it to be copied to
. or from #R$E3C3.
R $DCB6 O:HL Pointer to the record
R $DCB6 O:DE Pointer to the current character data
R $DCB6 O:BC Length of the record
  $DCB6,$03 Fetch *#R$E3E6.
  $DCB9,$03 Point #REGhl at #R$E418.
  $DCBC,$01 Set a counter in #REGb from the character number.
  $DCBD,$03 Jump to #R$DCC6 if this is the first character.
  $DCC0,$03 Set the length of each record in #REGde to #N($0022,$04,$04).
@ $DCC3 label=Get_Character_Record_Loop
  $DCC3,$01 Move on to the next record.
  $DCC4,$02 Decrease the counter by one and loop back to #R$DCC3 until this is
. the right record.
N $DCC6 The record has been found.
@ $DCC6 label=Get_Character_Record_Return
  $DCC6,$03 Point #REGde at #R$E3C3.
  $DCC9,$03 Set the length in #REGbc to #N($0022,$04,$04).
  $DCCC,$01 Return.

c $DCCD Save Character
@ $DCCD label=Save_Character
D $DCCD Copies the current character data back to its record.
  $DCCD,$03 Call #R$DCB6.
  $DCD0,$01 Exchange the two pointers, to copy in the other direction.
  $DCD1,$02 Copy the current character data to the record.
  $DCD3,$01 Return.

c $DCD4 Load Character
@ $DCD4 label=Load_Character
D $DCD4 Copies the record of the current character to #R$E3C3, and then updates
. the name, the held object and the portrait on the control panel.
  $DCD4,$03 Call #R$DCB6.
  $DCD7,$02 Copy the record to #R$E3C3.
N $DCD9 Print the name of the character.
  $DCD9,$03 Point #REGhl at #R$E3C3.
  $DCDC,$03 Point #REGde at #N$4016 (screen buffer).
  $DCDF,$03 Call #R$DC91.
  $DCE2,$04 Write #N$00 to *#R$E3FD.
N $DCE6 Look for something that the character is holding, starting with the last
. one which was shown.
  $DCE6,$03 Fetch *#R$E3D4.
  $DCE9,$04 Copy *#R$E3D6 into #REGb.
  $DCED,$06 Convert *#R$E3E6 into the location for objects which the character
. is holding, and keep it in #REGc.
  $DCF3,$02 Set a counter in #REGe of #N($02), so that every object is searched
. even when starting part of the way through.
@ $DCF5 label=Load_Character_FindObject_Loop
  $DCF5,$04 Jump to #R$DD0D if the character isn't holding this object.
  $DCF9,$03 Write the object pointer to *#R$E3D4.
  $DCFC,$04 Write the object number to *#R$E3D6.
  $DD00,$01 Wait for the next interrupt.
  $DD01,$02 Stash the object number and the object pointer on the stack.
  $DD03,$03 Call #R$DDDA.
  $DD06,$02 Restore the object pointer and the object number from the stack.
  $DD08,$03 Call #R$DB46.
  $DD0B,$02 Jump to #R$DD2B.
N $DD0D Try the next object.
@ $DD0D label=Load_Character_NextObject
  $DD0D,$05 Move on to the next object using #R$D959.
  $DD12,$01 Increase the object number by one.
  $DD13,$05 Jump back to #R$DCF5 if this isn't the end of the objects.
  $DD18,$03 Point #REGhl at #R$F420.
  $DD1B,$02 Set the object number to #N$00.
  $DD1D,$01 Decrease the counter by one.
  $DD1E,$02 Jump back to #R$DCF5 to search from the beginning, but only once.
N $DD20 The character isn't holding anything.
  $DD20,$03 Write #R$F420 to *#R$E3D4.
  $DD23,$04 Write #N$00 to *#R$E3D6.
  $DD27,$01 Wait for the next interrupt.
  $DD28,$03 Call #R$DDDA.
N $DD2B Show what is inside the container, if there is one.
@ $DD2B label=Load_Character_DisplayContainer
  $DD2B,$03 Call #R$DD7D.
  $DD2E,$05 Return if *#R$E3E5 is not #N($00), as only the objects have changed.
N $DD33 Draw the portrait of the current character on the control panel.
  $DD33,$04 Copy *#R$E3E6 into #REGd.
  $DD37,$03 Point #REGhl at #R$5B00.
  $DD3A,$06 Jump to #R$DD4E if the character is alive.
  $DD40,$04 Fetch the current room from the map using *#R$E3CD.
  $DD44,$03 Point #REGhl at #R$E4A0.
  $DD47,$04 Jump to #R$DD55 if the character didn't die by leaving the building.
  $DD4B,$03 Point #REGhl at #R$E820.
N $DD4E Find the portrait for this character.
@ $DD4E label=Load_Character_FindPortrait
  $DD4E,$06 Create an offset from the character number (#N$80 bytes for each) in
. #REGde.
  $DD54,$01 Add it to the pointer.
N $DD55 Draw it next to the held object.
@ $DD55 label=Load_Character_DrawPortrait
  $DD55,$03 Point #REGde at #N$4056 (screen buffer).
  $DD58,$03 Set a height of #N$20 and a width of #N$04.
  $DD5B,$03 Call #R$DC6C.
  $DD5E,$01 Return.

u $DD5F
  $DD5F,$1E

c $DD7D Display Container Object
@ $DD7D label=Display_Container_Object
D $DD7D Draws the current object from inside the open container, if there is
. one.
  $DD7D,$03 Point #REGhl at #N$5035 (screen buffer).
  $DD80,$02 Set the byte to write to #N$00.
  $DD82,$03 Set a height of #N$20 and a width of #N$04.
  $DD85,$03 Call #R$DDF2 to clear what was there before.
N $DD88 An open container which is being held is used before one in the room.
  $DD88,$06 Jump to #R$DD94 if *#R$E3FD is set.
  $DD8E,$06 Jump to #R$DDCE if *#R$E3FC shows that there isn't one in the room
. either.
N $DD94 Look for something inside the container, starting with the last one
. which was shown.
@ $DD94 label=Display_Container_Object_FindObject
  $DD94,$02,b$01 Set bit 7 of the container number.
  $DD96,$01 Copy the location into #REGc.
  $DD97,$03 Fetch *#R$E3DC.
  $DD9A,$02 Set a counter in #REGe of #N($02), so that every object is searched
. even when starting part of the way through.
  $DD9C,$04 Copy *#R$E3DE into #REGb.
@ $DDA0 label=Display_Container_Object_Loop
  $DDA0,$04 Jump to #R$DDB4 if this object isn't in the container.
  $DDA4,$03 Write the object pointer to *#R$E3DC.
  $DDA7,$04 Write the object number to *#R$E3DE.
  $DDAB,$04 These four instructions have no effect.
  $DDAF,$03 Call #R$DB6C.
  $DDB2,$01 Enable interrupts.
  $DDB3,$01 Return.
N $DDB4 Try the next object.
@ $DDB4 label=Display_Container_Object_Next
  $DDB4,$05 Move on to the next object using #R$D959.
  $DDB9,$01 Increase the object number by one.
  $DDBA,$05 Jump back to #R$DDA0 if this isn't the end of the objects.
  $DDBF,$03 Point #REGhl at #R$F420.
  $DDC2,$02 Set the object number to #N$00.
  $DDC4,$01 Decrease the counter by one.
  $DDC5,$02 Jump back to #R$DDA0 to search from the beginning, but only once.
N $DDC7 The container is empty.
  $DDC7,$04 Write #N$00 to *#R$E3DE.
  $DDCB,$03 Write #R$F420 to *#R$E3DC.
N $DDCE There is nothing else to draw.
@ $DDCE label=Display_Container_Object_Return
  $DDCE,$01 Return.

u $DDCF
D $DDCF Waits for just over a millisecond.
C $DDCF,$01 Stash #REGbc on the stack.
C $DDD0,$03 Set counters in #REGb to loop once, and #REGc to loop
. #N($0100,$04,$04) times.
C $DDD3,$03 Decrease the inner counter by one and loop back to #R$DDD3 until it
. is #N$00.
C $DDD6,$02 Decrease the outer counter by one and loop back to #R$DDD3 until it
. is #N$00.
C $DDD8,$01 Restore #REGbc from the stack.
C $DDD9,$01 Return.

c $DDDA Clear Held Object
@ $DDDA label=Clear_Held_Object
D $DDDA Clears the part of the control panel where the held object is shown.
  $DDDA,$03 Point #REGhl at #N$425C (screen buffer).
  $DDDD,$02 Set a counter in #REGb for the #N$1D rows.
  $DDDF,$02 Set #REGe to #N$00 for the middle of each row.
@ $DDE1 label=Clear_Held_Object_Loop
  $DDE1,$01 Stash the screen position on the stack.
  $DDE2,$02 Draw the left edge of the box.
  $DDE4,$04 Clear the two bytes in the middle.
  $DDE8,$03 Draw the right edge of the box.
  $DDEB,$01 Restore the screen position from the stack.
  $DDEC,$03 Call #R$D826 to move down one row.
  $DDEF,$02 Decrease the row counter by one and loop back to #R$DDE1 until the
. box is clear.
  $DDF1,$01 Return.

c $DDF2 Fill Screen Area
@ $DDF2 label=Fill_Screen_Area
D $DDF2 Fills part of the screen with a single byte.
R $DDF2 HL Screen buffer address
R $DDF2 E Byte to write
R $DDF2 B Height
R $DDF2 C Width in bytes
  $DDF2,$02 Stash the size and the screen position on the stack.
@ $DDF4 label=Fill_Screen_Area_Loop
  $DDF4,$01 Write the byte to the screen.
  $DDF5,$01 Move right by one byte.
  $DDF6,$01 Decrease the width counter by one.
  $DDF7,$02 Jump back to #R$DDF4 until the row is done.
  $DDF9,$01 Restore the screen position from the stack.
  $DDFA,$03 Call #R$D826 to move down one row.
  $DDFD,$01 Restore the size from the stack.
  $DDFE,$02 Decrease the row counter by one and loop back to #R$DDF2 until every
. row is done.
  $DE00,$01 Return.

b $DE01 Graphics: Target Pointer
@ $DE01 label=Graphics_TargetPointer
D $DE01 The pointer when there is a zombie to shoot at. Each row is two pairs of
. mask and pixel bytes.
  $DE01,$40,$04 #UDGARRAY$02,$38,$04,$04,mask=$02($DE02-$DE24-$02-$20:$DE01-$DE23-$02-$20)(pointer-target)

b $DE41 Graphics: Arrow Pointer
@ $DE41 label=Graphics_ArrowPointer
D $DE41 The normal pointer. Each row is two pairs of mask and pixel bytes.
  $DE41,$40,$04 #UDGARRAY$02,$38,$04,$04,mask=$02($DE42-$DE64-$02-$20:$DE41-$DE63-$02-$20)(pointer-arrow)

b $DE81 Building Map
@ $DE81 label=BuildingMap
D $DE81 The room number at each position in the building, or #N$00 if there is
. no room. There are six levels, with seven rows of eight rooms in each one. The
. game changes this as doors are blocked. See the #LINK(Locations)(Locations)
. page.
N $DE81 Basement.
  $DE81,$38,$08
N $DEB9 First level.
@ $DEB9 label=Map_ThirdTruck
  $DEB9,$01 Third truck (room #N$53).
  $DEBA,$01
@ $DEBB label=Map_FirstLevelLift
  $DEBB,$01 Lift (room #N$3F).
  $DEBC,$05
@ $DEC1 label=Map_LeftEntrance
  $DEC1,$01 Left entrance (room #N$40).
  $DEC2,$07
  $DEC9,$04
@ $DECD label=Map_RightEntrance
  $DECD,$01 Right entrance (room #N$42).
@ $DECE label=Map_SecondTruck
  $DECE,$01 Second truck (room #N$52).
  $DECF,$02
  $DED1,$18,$08
  $DEE9,$01
@ $DEEA label=Map_FirstTruck
  $DEEA,$01 First truck (room #N$4D).
@ $DEEB label=Map_MainEntrance
  $DEEB,$01 Main entrance (room #N$41).
@ $DEEC label=Map_PunksVan
  $DEEC,$01 Outside (room #N$49), until the van (room #N$4E) arrives.
  $DEED,$04
N $DEF1 Second level.
  $DEF1,$38,$08
N $DF29 Third level.
  $DF29,$38,$08
N $DF61 Fourth level.
  $DF61,$38,$08
N $DF99 Top level.
  $DF99,$20,$08
  $DFB9,$04
@ $DFBD label=Map_Roof
  $DFBD,$01 Roof (room #N$3E).
  $DFBE,$03
  $DFC1,$10,$08

b $DFD1 Room Flags
@ $DFD1 label=Table_RoomFlags
D $DFD1 One byte for each room (starting from room #N$01). Bits 0-5 are set when
. there is no way out of the room in that direction, and bits 6-7 are the type
. of lighting.
. #TABLE(default,centre,centre)
. { =h Bit | =h Direction }
. { 0 | Up the stairs }
. { 1 | Down the stairs }
. { 2 | Left }
. { 3 | Forwards }
. { 4 | Right }
. { 5 | Backwards }
. TABLE#
  $DFD1,$01,b$01 Room #N$01: Basement stairs. Exits: up the stairs and left. Lit
. by the power.
  $DFD2,$01,b$01 Room #N$02: Basement corridor. Exits: forwards and right. Lit
. by the power.
  $DFD3,$01,b$01 Room #N$03: Basement corridor. Exits: forwards and backwards.
. Lit by the power.
  $DFD4,$01,b$01 Room #N$04: Basement corridor. Exits: forwards, right and
. backwards. Lit by the power.
  $DFD5,$01,b$01 Room #N$05: Basement corridor. Exits: forwards and backwards.
. Lit by the power.
  $DFD6,$01,b$01 Room #N$06: Basement corridor. Exits: right and backwards. Lit
. by the power.
  $DFD7,$01,b$01 Room #N$07: Basement corridor. Exits: left and right. Lit by
. the power.
  $DFD8,$01,b$01 Room #N$08: Basement lift. Exits: left, forwards and right. Lit
. by the power.
  $DFD9,$01,b$01 Room #N$09: Basement corridor. Exits: left and right. Lit by
. the power.
  $DFDA,$01,b$01 Room #N$0A: Basement corridor. Exits: left, right and
. backwards. Lit by the power.
  $DFDB,$01,b$01 Room #N$0B: Cold store. Exits: left. Always lit.
  $DFDC,$01,b$01 Room #N$0C: Basement corridor. Exits: forwards and backwards.
. Lit by the power.
  $DFDD,$01,b$01 Room #N$0D: Basement corridor. Exits: forwards and backwards.
. Lit by the power.
  $DFDE,$01,b$01 Room #N$0E: Basement corridor. Exits: left and forwards. Lit by
. the power.
  $DFDF,$01,b$01 Room #N$0F: Basement corridor. Exits: right. Lit by the power.
  $DFE0,$01,b$01 Room #N$10: Basement corridor. Exits: left and right. Lit by
. the power.
  $DFE1,$01,b$01 Room #N$11: Fuse box. Exits: left. Lit by the power.
  $DFE2,$01,b$01 Room #N$12: Stairs to the basement. Exits: down the stairs and
. right. Lit during the day, or by the power.
@ $DFE3 label=RoomFlags_MainEntranceCorridor
  $DFE3,$01,b$01 Room #N$13: First level corridor. Exits: left, forwards and
. backwards. Lit during the day, or by the power.
  $DFE4,$01,b$01 Room #N$14: Food shop. Exits: forwards. Lit during the day, or
. by the power.
  $DFE5,$01,b$01 Room #N$15: Bookshop. Exits: right. Lit during the day, or by
. the power.
  $DFE6,$01,b$01 Room #N$16: First level corridor. Exits: left, forwards, right
. and backwards. Lit during the day, or by the power.
  $DFE7,$01,b$01 Room #N$17: First level corridor. Exits: left, right and
. backwards. Lit during the day, or by the power.
  $DFE8,$01,b$01 Room #N$18: First level corridor. Exits: left and right. Lit
. during the day, or by the power.
  $DFE9,$01,b$01 Room #N$19: First level escalator. Exits: up the stairs and
. left. Lit during the day, or by the power.
  $DFEA,$01,b$01 Room #N$1A: Plant shop. Exits: right. Lit during the day, or by
. the power.
  $DFEB,$01,b$01 Room #N$1B: First level corridor. Exits: left, forwards and
. backwards. Lit during the day, or by the power.
  $DFEC,$01,b$01 Room #N$1C: Optician. Exits: forwards. Lit during the day, or
. by the power.
  $DFED,$01,b$01 Room #N$1D: Hi-fi shop. Exits: right. Lit during the day, or by
. the power.
  $DFEE,$01,b$01 Room #N$1E: First level corridor. Exits: left, forwards, right
. and backwards. Lit during the day, or by the power.
@ $DFEF label=RoomFlags_RightEntranceCorridor
  $DFEF,$01,b$01 Room #N$1F: First level corridor. Exits: left, right and
. backwards. Lit during the day, or by the power.
@ $DFF0 label=RoomFlags_LeftEntranceCorridor
  $DFF0,$01,b$01 Room #N$20: First level corridor. Exits: left and right. Lit
. during the day, or by the power.
  $DFF1,$01,b$01 Room #N$21: First level lift. Exits: left, forwards, right and
. backwards. Lit during the day, or by the power.
  $DFF2,$01,b$01 Room #N$22: Furniture shop. Exits: left. Lit during the day, or
. by the power.
  $DFF3,$01,b$01 Room #N$23: Restaurant. Exits: left and right. Lit during the
. day, or by the power.
  $DFF4,$01,b$01 Room #N$24: Second level lift. Exits: left, forwards and
. backwards. Lit during the day, or by the power.
  $DFF5,$01,b$01 Room #N$25: Second level corridor. Exits: forwards, right and
. backwards. Lit during the day, or by the power.
  $DFF6,$01,b$01 Room #N$26: Hardware shop. Exits: left and right. Lit during
. the day, or by the power.
  $DFF7,$01,b$01 Room #N$27: Computer shop. Exits: right. Lit during the day, or
. by the power.
  $DFF8,$01,b$01 Room #N$28: Second level corridor. Exits: left, forwards, right
. and backwards. Lit during the day, or by the power.
  $DFF9,$01,b$01 Room #N$29: Gun shop. Exits: left. Lit during the day, or by
. the power.
  $DFFA,$01,b$01 Room #N$2A: Second level corridor. Exits: forwards, right and
. backwards. Lit during the day, or by the power.
  $DFFB,$01,b$01 Room #N$2B: Second level corridor. Exits: left and right. Lit
. during the day, or by the power.
  $DFFC,$01,b$01 Room #N$2C: Second level corridor. Exits: left, right and
. backwards. Lit during the day, or by the power.
  $DFFD,$01,b$01 Room #N$2D: Second level escalator. Exits: up the stairs, down
. the stairs and left. Lit during the day, or by the power.
  $DFFE,$01,b$01 Room #N$2E: Balcony. Exits: forwards. Lit during the day.
  $DFFF,$01,b$01 Room #N$2F: Office. Exits: forwards. Lit during the day, or by
. the power.
  $E000,$01,b$01 Room #N$30: Video shop. Exits: right. Lit during the day, or by
. the power.
  $E001,$01,b$01 Room #N$31: Third level lift. Exits: left, forwards and
. backwards. Lit during the day, or by the power.
  $E002,$01,b$01 Room #N$32: Third level corridor. Exits: forwards, right and
. backwards. Lit during the day, or by the power.
  $E003,$01,b$01 Room #N$33: Pharmacy. Exits: left. Lit during the day, or by
. the power.
  $E004,$01,b$01 Room #N$34: Third level corridor. Exits: forwards and
. backwards. Lit during the day, or by the power.
  $E005,$01,b$01 Room #N$35: Sports shop. Exits: right. Lit during the day, or
. by the power.
  $E006,$01,b$01 Room #N$36: Third level corridor. Exits: left, forwards and
. right. Lit during the day, or by the power.
  $E007,$01,b$01 Room #N$37: Third level corridor. Exits: left, right and
. backwards. Lit during the day, or by the power.
  $E008,$01,b$01 Room #N$38: Third level corridor. Exits: left and right. Lit
. during the day, or by the power.
  $E009,$01,b$01 Room #N$39: Third level escalator. Exits: up the stairs, down
. the stairs and left. Lit during the day, or by the power.
  $E00A,$01,b$01 Room #N$3A: Electronics shop. Exits: forwards. Lit during the
. day, or by the power.
  $E00B,$01,b$01 Room #N$3B: Control room. Exits: forwards. Always lit.
  $E00C,$01,b$01 Room #N$3C: Fourth level escalator. Exits: up the stairs and
. down the stairs. Lit during the day, or by the power.
  $E00D,$01,b$01 Room #N$3D: Way to the roof. Exits: down the stairs and left.
. Lit during the day, or by the power.
  $E00E,$01,b$01 Room #N$3E: Roof. Exits: right. Lit during the day.
  $E00F,$01,b$01 Room #N$3F: Lift. Exits: backwards. Always lit.
  $E010,$01,b$01 Room #N$40: Left entrance. Exits: left, forwards, right and
. backwards. Lit during the day.
  $E011,$01,b$01 Room #N$41: Main entrance. Exits: left, forwards, right and
. backwards. Lit during the day.
  $E012,$01,b$01 Room #N$42: Right entrance. Exits: left, forwards and right.
. Lit during the day.
  $E013,$01,b$01 Room #N$43: Outside. Exits: left, forwards, right and
. backwards. Lit during the day.
  $E014,$01,b$01 Room #N$44: Outside. Exits: left, forwards, right and
. backwards. Lit during the day.
  $E015,$01,b$01 Room #N$45: Outside. Exits: forwards, right and backwards. Lit
. during the day.
  $E016,$01,b$01 Room #N$46: Outside. Exits: forwards and backwards. Lit during
. the day.
  $E017,$01,b$01 Room #N$47: Outside. Exits: left, right and backwards. Lit
. during the day.
  $E018,$01,b$01 Room #N$48: Outside. Exits: forwards, right and backwards. Lit
. during the day.
  $E019,$01,b$01 Room #N$49: Outside. Exits: left, right and backwards. Lit
. during the day.
  $E01A,$01,b$01 Room #N$4A: Outside. Exits: left, forwards and backwards. Lit
. during the day.
  $E01B,$01,b$01 Room #N$4B: First truck cab. No exits. Always lit.
  $E01C,$01,b$01 Room #N$4C: Helicopter cockpit. No exits. Always lit.
  $E01D,$01,b$01 Room #N$4D: First truck. Exits: left, right and backwards. Lit
. during the day.
  $E01E,$01,b$01 Room #N$4E: Van. Exits: left and right. Lit during the day.
  $E01F,$01,b$01 Room #N$4F: Crowd of zombies. Exits: left and right. Always
. lit.
  $E020,$01,b$01 Room #N$50: Second truck cab. No exits. Always lit.
  $E021,$01,b$01 Room #N$51: Third truck cab. No exits. Always lit.
@ $E022 label=RoomFlags_SecondTruck
  $E022,$01,b$01 Room #N$52: Second truck. Exits: left and right. Lit during the
. day.
  $E023,$01,b$01 Room #N$53: Third truck. Exits: left, forwards and backwards.
. Lit during the day.

b $E024 Graphics: Hand Pointer
@ $E024 label=Graphics_HandPointer
D $E024 The pointer when holding an object to put down, or when there is a
. zombie and no gun is being used. Each row is two pairs of mask and pixel
. bytes.
  $E024,$40,$04 #UDGARRAY$02,$38,$04,$04,mask=$02($E025-$E047-$02-$20:$E024-$E046-$02-$20)(pointer-hand)

b $E064 Room Links
@ $E064 label=Table_RoomLinks
D $E064 Links between rooms which are not next to each other on the map. Each
. entry is the direction, the room number, a pointer to the flags of the object
. which has to be open, and a pointer to the new room.
N $E064 From the first truck (room #N$4D) to the first truck cab (room #N$4B),
. using the first truck door (#N$00).
  $E064,$01 Direction: up or forwards.
  $E065,$01 Room #N$4D.
W $E066,$02 Flags: #R$F426.
W $E068,$02 New room: #R$D501.
N $E06A From the second truck (room #N$52) to the second truck cab (room #N$50),
. using the second truck door (#N$44).
  $E06A,$01 Direction: up or forwards.
  $E06B,$01 Room #N$52.
W $E06C,$02 Flags: #R$F602.
W $E06E,$02 New room: #R$D502.
N $E070 From the third truck (room #N$53) to the third truck cab (room #N$51),
. using the third truck door (#N$45).
  $E070,$01 Direction: up or forwards.
  $E071,$01 Room #N$53.
W $E072,$02 Flags: #R$F609.
W $E074,$02 New room: #R$D503.
N $E076 From the roof (room #N$3E) to the helicopter cockpit (room #N$4C), using
. the helicopter door (#N$01).
  $E076,$01 Direction: up or forwards.
  $E077,$01 Room #N$3E.
W $E078,$02 Flags: #R$F42D.
W $E07A,$02 New room: #R$D504.
N $E07C From the first truck cab (room #N$4B) to the first truck (room #N$4D),
. using the first truck door (#N$00).
  $E07C,$01 Direction: right.
  $E07D,$01 Room #N$4B.
W $E07E,$02 Flags: #R$F426.
@ $E080 label=RoomLink_FirstTruck
W $E080,$02 New room: #R$DEEA.
N $E082 From the second truck cab (room #N$50) to the second truck (room #N$52),
. using the second truck door (#N$44).
  $E082,$01 Direction: right.
  $E083,$01 Room #N$50.
W $E084,$02 Flags: #R$F602.
@ $E086 label=RoomLink_SecondTruck
W $E086,$02 New room: #R$DECE.
N $E088 From the third truck cab (room #N$51) to the third truck (room #N$53),
. using the third truck door (#N$45).
  $E088,$01 Direction: right.
  $E089,$01 Room #N$51.
W $E08A,$02 Flags: #R$F609.
@ $E08C label=RoomLink_ThirdTruck
W $E08C,$02 New room: #R$DEB9.
N $E08E From the helicopter cockpit (room #N$4C) to the roof (room #N$3E), using
. the helicopter door (#N$01).
  $E08E,$01 Direction: right.
  $E08F,$01 Room #N$4C.
W $E090,$02 Flags: #R$F42D.
W $E092,$02 New room: #R$DFBD.
  $E094,$01 Terminator.

g $E095 Displayed Status Levels
@ $E095 label=DisplayedStatusLevels
D $E095 The three status levels as they were last drawn by #R$D9F2.
  $E095,$03

g $E098 Dead Room
@ $E098 label=DeadRoom
D $E098 The room which characters are sent to when they step out of the
. building. It is also used when the game is won.
  $E098,$01

t $E099 Messaging: Introduction
@ $E099 label=Messaging_Introduction
  $E099,$71 "#STR(#PC,$04,$25)#CHR$26#STR(#PC+$26,$04,$4B)".
B $E10A,$01 Terminator.

t $E10B Messaging: Blank
@ $E10B label=Messaging_Blank
D $E10B Clears the message area.
  $E10B,$0C "#STR(#PC,$04,$0C)".
B $E117,$01 Terminator.

t $E118 Messaging: Keys
@ $E118 label=Messaging_Keys
  $E118,$19 "#STR(#PC,$04,$19)".
B $E131,$01 Terminator.

t $E132 Messaging: Kempston
@ $E132 label=Messaging_Kempston
  $E132,$09 "#STR(#PC,$04,$09)".
B $E13B,$01 Terminator.

t $E13C Messaging: Sinclair
@ $E13C label=Messaging_Sinclair
  $E13C,$08 "#STR(#PC,$04,$08)".
B $E144,$01 Terminator.

t $E145 Messaging: Cursor
@ $E145 label=Messaging_Cursor
  $E145,$06 "#STR(#PC,$04,$06)".
B $E14B,$01 Terminator.

b $E14C Control Method Messages
@ $E14C label=Table_ControlMethodMessages
D $E14C The name of each control method.
W $E14C,$08,$02

b $E154 Lift Level Messages
@ $E154 label=Table_LiftLevelMessages
D $E154 The name of each level that the lift stops at.
W $E154,$0A,$02

t $E15E Messaging: Basement
@ $E15E label=Messaging_Basement
  $E15E,$08 "#STR(#PC,$04,$08)".
B $E166,$01 Terminator.

t $E167 Messaging: First Level
@ $E167 label=Messaging_FirstLevel
  $E167,$09 "#STR(#PC,$04,$09)".
B $E170,$01 Terminator.

t $E171 Messaging: Second Level
@ $E171 label=Messaging_SecondLevel
  $E171,$09 "#STR(#PC,$04,$09)".
B $E17A,$01 Terminator.

t $E17B Messaging: Third Level
@ $E17B label=Messaging_ThirdLevel
  $E17B,$09 "#STR(#PC,$04,$09)".
B $E184,$01 Terminator.

t $E185 Messaging: Fourth Level
@ $E185 label=Messaging_FourthLevel
  $E185,$09 "#STR(#PC,$04,$09)".
B $E18E,$01 Terminator.

t $E18F Messaging: You Have Won
@ $E18F label=Messaging_YouHaveWon
  $E18F,$0D "#STR(#PC,$04,$0D)".
B $E19C,$01 Terminator.

t $E19D Messaging: You Need The Key
@ $E19D label=Messaging_YouNeedTheKey
  $E19D,$10 "#STR(#PC,$04,$10)".
B $E1AD,$01 Terminator.

t $E1AE Messaging: Out Of Fuel
@ $E1AE label=Messaging_OutOfFuel
  $E1AE,$0B "#STR(#PC,$04,$0B)".
B $E1B9,$01 Terminator.

t $E1BA Messaging: Dispose Of Punks
@ $E1BA label=Messaging_DisposeOfPunks
  $E1BA,$1A "#STR(#PC,$04,$1A)".
B $E1D4,$01 Terminator.

t $E1D5 Messaging: You Have Lost
@ $E1D5 label=Messaging_YouHaveLost
  $E1D5,$1A "#STR(#PC,$04,$1A)".
B $E1EF,$01 Terminator.

t $E1F0 Messaging: Container Filled
@ $E1F0 label=Messaging_ContainerFilled
  $E1F0,$10 "#STR(#PC,$04,$10)".
B $E200,$01 Terminator.

t $E201 Messaging: Fuel Tank Full
@ $E201 label=Messaging_FuelTankFull
  $E201,$0E "#STR(#PC,$04,$0E)".
B $E20F,$01 Terminator.

t $E210 Messaging: Paused
@ $E210 label=Messaging_Paused
  $E210,$14 "#STR(#PC,$04,$14)".
B $E224,$01 Terminator.

t $E225 Messaging: Press Record
@ $E225 label=Messaging_PressRecord
  $E225,$17 "#STR(#PC,$04,$17)".
B $E23C,$01 Terminator.

t $E23D Messaging: Press Play
@ $E23D label=Messaging_PressPlay
  $E23D,$15 "#STR(#PC,$04,$15)".
B $E252,$01 Terminator.

t $E253 Messaging: No Fuel
@ $E253 label=Messaging_NoFuel
D $E253 This message is never used.
  $E253,$08 "#STR(#PC,$04,$08)".
B $E25B,$01 Terminator.

t $E25C Messaging: Permission Refused
@ $E25C label=Messaging_PermissionRefused
D $E25C This message is never used.
  $E25C,$2B "#STR(#PC,$04,$2B)".
B $E287,$01 Terminator.

t $E288 Messaging: Clear The Zombies
@ $E288 label=Messaging_ClearTheZombies
  $E288,$12 "#STR(#PC,$04,$12)".
B $E29A,$01 Terminator.

t $E29B Messaging: Clear The Punks
@ $E29B label=Messaging_ClearThePunks
  $E29B,$10 "#STR(#PC,$04,$10)".
B $E2AB,$01 Terminator.

t $E2AC Messaging: Refuel And Get Out
@ $E2AC label=Messaging_RefuelAndGetOut
  $E2AC,$13 "#STR(#PC,$04,$13)".
B $E2BF,$01 Terminator.

t $E2C0 Messaging: Press Enter For New Game
@ $E2C0 label=Messaging_PressEnterForNewGame
  $E2C0,$27 "#STR(#PC,$04,$27)".
B $E2E7,$01 Terminator.

t $E2E8 Messaging: Freeze Zombies
@ $E2E8 label=Messaging_FreezeZombies
  $E2E8,$0F "#STR(#PC,$04,$0F)".
B $E2F7,$01 Terminator.

t $E2F8 Messaging: Replace Fuse
@ $E2F8 label=Messaging_ReplaceFuse
  $E2F8,$21 "#STR(#PC,$04,$21)".
B $E319,$01 Terminator.

t $E31A Messaging: Shoot Brain
@ $E31A label=Messaging_ShootBrain
  $E31A,$0C "#STR(#PC,$04,$0C)".
B $E326,$01 Terminator.

t $E327 Messaging: Climbs Up
@ $E327 label=Messaging_ClimbsUp
D $E327 The name of the character is written over the spaces at the start.
  $E327,$13 "#STR(#PC,$04,$13)".
B $E33A,$01 Terminator.

t $E33B Messaging: Corpse Disposed
@ $E33B label=Messaging_CorpseDisposed
  $E33B,$0F "#STR(#PC,$04,$0F)".
B $E34A,$01 Terminator.

t $E34B Messaging: Door Now Blocked
@ $E34B label=Messaging_DoorNowBlocked
  $E34B,$10 "#STR(#PC,$04,$10)".
B $E35B,$01 Terminator.

t $E35C Messaging: Dispose Of All Zombies
@ $E35C label=Messaging_DisposeOfAllZombies
D $E35C This message is never used.
  $E35C,$27 "#STR(#PC,$04,$27)".
B $E383,$01 Terminator.

g $E384 Pointer Background
@ $E384 label=PointerBackground
D $E384 What is underneath the pointer, saved by #R$D940.
  $E384,$30,$03

b $E3B4 Pixel Masks
@ $E3B4 label=Table_PixelMasks
D $E3B4 The bit for each of the eight pixels in a byte.
  $E3B4,$08,b$01

g $E3BC Line Pattern
@ $E3BC label=LinePattern
D $E3BC Which pixels of a line are drawn. It is rotated for each pixel.
  $E3BC,$01

g $E3BD Lift Level
@ $E3BD label=LiftLevel
D $E3BD The level which the lift is on.
  $E3BD,$01

g $E3BE Fourth Level Access
@ $E3BE label=FourthLevelAccess
D $E3BE Set to #N$04 once a character has left the lift while holding the lift
. keys (#N$1D). Until then, nobody can leave the lift on the fourth level.
  $E3BE,$01

g $E3BF Clock Interrupts
@ $E3BF label=ClockInterrupts
D $E3BF Counts the interrupts in part of a second.
  $E3BF,$01

g $E3C0 Clock Ticks
@ $E3C0 label=ClockTicks
D $E3C0 Counts down to the next minute.
  $E3C0,$01

g $E3C1 Clock Minutes
@ $E3C1 label=ClockMinutes
D $E3C1 The minutes, in Binary Coded Decimal (BCD).
  $E3C1,$01

g $E3C2 Clock Hours
@ $E3C2 label=ClockHours
D $E3C2 The hours, in Binary Coded Decimal (BCD). The game is lost at #N$10.
  $E3C2,$01

g $E3C3 Current Character Name
@ $E3C3 label=CurrentCharacterName
D $E3C3 The start of the current character data, which is copied from #R$E418 by
. #R$DCD4. All of the variables up to #R$E3E4 are part of it.
  $E3C3,$0A

g $E3CD Current Map Pointer
@ $E3CD label=CurrentMapPointer
D $E3CD Points to the room in #R$DE81 which the character is in.
W $E3CD,$02

g $E3CF Current Map Level
@ $E3CF label=CurrentMapLevel
D $E3CF The level which the character is on.
  $E3CF,$01

g $E3D0 Current Map Column
@ $E3D0 label=CurrentMapColumn
D $E3D0 The column on the map which the character is in.
  $E3D0,$01

g $E3D1 Current Map Row
@ $E3D1 label=CurrentMapRow
D $E3D1 The row on the map which the character is in.
  $E3D1,$01

g $E3D2 Current Room
@ $E3D2 label=CurrentRoom
D $E3D2 The number of the room which the character is in.
  $E3D2,$01

g $E3D3 Current Room Attribute
@ $E3D3 label=CurrentRoomAttribute
D $E3D3 The colours for the room. This is #N$00 if the room is dark.
  $E3D3,$01

g $E3D4 Held Object Pointer
@ $E3D4 label=HeldObjectPointer
D $E3D4 Points to the object in #R$F420 which is shown as being held.
W $E3D4,$02

g $E3D6 Held Object
@ $E3D6 label=HeldObject
D $E3D6 The number of the object which is shown as being held.
  $E3D6,$01
  $E3D7,$01 Unused.

g $E3D8 Items Carried
@ $E3D8 label=ItemsCarried
D $E3D8 How many items the character is carrying. The most is #N$04.
  $E3D8,$01

g $E3D9 Food Level
@ $E3D9 label=FoodLevel
D $E3D9 The first status bar, which is marked "F". Zombie attacks lower this,
. and eating raises it. The character dies when it reaches #N$00.
  $E3D9,$01

g $E3DA Health Level
@ $E3DA label=HealthLevel
D $E3DA The second status bar, which is marked "H". Zombie attacks and electric
. shocks lower this, and the first aid kit raises it. The character is dead when
. it reaches #N$00.
  $E3DA,$01

g $E3DB Stamina Level
@ $E3DB label=StaminaLevel
D $E3DB The third status bar, which is marked "S". This only goes down over time
. while *#R$E3DA is less than #N($1E), and drinking raises it. The character
. dies when it reaches #N$00.
  $E3DB,$01

g $E3DC Container Object Pointer
@ $E3DC label=ContainerObjectPointer
D $E3DC Points to the object in #R$F420 which is shown in the container.
W $E3DC,$02

g $E3DE Container Object
@ $E3DE label=ContainerObject
D $E3DE The number of the object which is shown in the container.
  $E3DE,$01

g $E3DF Pointer Graphic
@ $E3DF label=PointerGraphic
D $E3DF Points to the graphic for the pointer.
W $E3DF,$02

g $E3E1 Zombie Strength
@ $E3E1 label=ZombieStrength
D $E3E1 The strength which the zombie has left, or #N$00 if there isn't one.
  $E3E1,$01

g $E3E2 Zombie Attack Timer
@ $E3E2 label=ZombieAttackTimer
D $E3E2 Counts down to the next attack.
  $E3E2,$01

g $E3E3 Encounter Delay
@ $E3E3 label=EncounterDelay
D $E3E3 Counts down to when a zombie can next appear.
  $E3E3,$01

g $E3E4 Equipped Object
@ $E3E4 label=EquippedObject
D $E3E4 The number of the object which the character is using.
  $E3E4,$01

g $E3E5 Panel Update Flag
@ $E3E5 label=PanelUpdateFlag
D $E3E5 Set when only the held objects need to be drawn by #R$DCD4.
  $E3E5,$01

g $E3E6 Current Character
@ $E3E6 label=CurrentCharacter
D $E3E6 The number of the current character (#N$00-#N$03).
  $E3E6,$01

g $E3E7 Fire Flag
@ $E3E7 label=FireFlag
D $E3E7 Set when fire is pressed.
  $E3E7,$01

g $E3E8 Control Method
@ $E3E8 label=ControlMethod
D $E3E8 The number of the current control method (#N$00-#N$03).
  $E3E8,$01

u $E3E9
  $E3E9,$02

g $E3EB Pointer Horizontal Position
@ $E3EB label=PointerHorizontalPosition
D $E3EB Where the pointer is across the screen.
  $E3EB,$01

g $E3EC Pointer Vertical Position
@ $E3EC label=PointerVerticalPosition
D $E3EC Where the pointer is down the screen.
  $E3EC,$01

g $E3ED Pointer Screen Address
@ $E3ED label=PointerScreenAddress
D $E3ED Where the pointer is drawn.
W $E3ED,$02

g $E3EF Previous Pointer Screen Address
@ $E3EF label=PreviousPointerScreenAddress
D $E3EF Where the pointer was last drawn.
W $E3EF,$02

g $E3F1 Line Horizontal Direction
@ $E3F1 label=LineHorizontalDirection
D $E3F1 Set when the line is being drawn to the left.
  $E3F1,$01

g $E3F2 Line Vertical Direction
@ $E3F2 label=LineVerticalDirection
D $E3F2 Set when the line is being drawn upwards.
  $E3F2,$01

g $E3F3 Line Pixel Mask
@ $E3F3 label=LinePixelMask
D $E3F3 The bit for the current pixel of the line.
  $E3F3,$01

g $E3F4 Line Width
@ $E3F4 label=LineWidth
D $E3F4 How far the line goes across.
  $E3F4,$01

g $E3F5 Line Height
@ $E3F5 label=LineHeight
D $E3F5 How far the line goes up or down.
  $E3F5,$01

g $E3F6 Line Random Seed
@ $E3F6 label=LineRandomSeed
D $E3F6 Used by #R$D749 to choose which pixels to add.
W $E3F6,$02

g $E3F8 Line Texture Level
@ $E3F8 label=LineTextureLevel
D $E3F8 How likely it is for extra pixels to be drawn.
  $E3F8,$01

g $E3F9 Line Length
@ $E3F9 label=LineLength
D $E3F9 The width and the height of the line added together.
  $E3F9,$01

g $E3FA Line Pattern Flag
@ $E3FA label=LinePatternFlag
D $E3FA Set when the line has its own pattern, which stops the extra pixels.
  $E3FA,$01

g $E3FB Fire Held Flag
@ $E3FB label=FireHeldFlag
D $E3FB Set while fire is held down, so that it only counts once.
  $E3FB,$01

g $E3FC Room Container
@ $E3FC label=RoomContainer
D $E3FC The number of the open container in the room.
  $E3FC,$01

g $E3FD Held Container
@ $E3FD label=HeldContainer
D $E3FD The number of the open container which is being held.
  $E3FD,$01

g $E3FE Displayed Clock Ticks
@ $E3FE label=DisplayedClockTicks
D $E3FE The value of #R$E3C0 when the clock was last printed.
  $E3FE,$01

g $E3FF Put Down Flag
@ $E3FF label=PutDownFlag
D $E3FF Set when the next press of fire puts down the held object.
  $E3FF,$01

g $E400 Lift Map Pointer
@ $E400 label=LiftMapPointer
D $E400 Points to the room in #R$DE81 which the lift is at.
W $E400,$02

g $E402 Power Flag
@ $E402 label=PowerFlag
D $E402 Set when the power switch (#N$37) is used while the fuse (#N$17) is
. inside the fuse box (#N$05).
  $E402,$01

g $E403 Encounter Countdown
@ $E403 label=EncounterCountdown
D $E403 How many more encounters there are before the game checks if all of the
. zombies are cleared.
  $E403,$01

g $E404 Draw To Buffer Flag
@ $E404 label=DrawToBufferFlag
D $E404 Set when drawing to #R$EA20 instead of the screen.
  $E404,$01

g $E405 Message Pointer
@ $E405 label=MessagePointer
D $E405 Points to the next character of the message.
W $E405,$02

g $E407 Message Scroll Counter
@ $E407 label=MessageScrollCounter
D $E407 How many pixels are left to scroll before the next character.
  $E407,$01

g $E408 Game Stage
@ $E408 label=GameStage
D $E408 This is #N$00 for clearing the zombies, #N$01 for the punks, #N$02 for
. the escape and #N$03 when the game is won.
  $E408,$01

g $E409 Character Update Timer
@ $E409 label=CharacterUpdateTimer
D $E409 Counts down to when #R$D3FE next changes the status levels.
  $E409,$01

g $E40A Blocked Doors
@ $E40A label=BlockedDoors
D $E40A One bit for each of the three doors which have been blocked.
  $E40A,$01

g $E40B Followed From Pointer
@ $E40B label=FollowedFromPointer
D $E40B The room which characters are followed from.
W $E40B,$02

g $E40D Followed To Pointer
@ $E40D label=FollowedToPointer
D $E40D The room which the characters are moved to.
W $E40D,$02

g $E40F Followed To Position
@ $E40F label=FollowedToPosition
D $E40F The column and row of the room which the characters are moved to.
W $E40F,$02

g $E411 Dead Characters
@ $E411 label=DeadCharacters
D $E411 How many characters have died. The game is lost at #N$04.
  $E411,$01

g $E412 Pointer Drawn Flag
@ $E412 label=PointerDrawnFlag
D $E412 Set while the pointer is on the screen.
  $E412,$01

g $E413 Pointer Enabled Flag
@ $E413 label=PointerEnabledFlag
D $E413 Set when the pointer should be drawn.
  $E413,$01

g $E414 Paused Flag
@ $E414 label=PausedFlag
D $E414 Set while the game is paused, which stops the clock.
  $E414,$01

g $E415 Previous Character
@ $E415 label=PreviousCharacter
D $E415 The last character, in case the new one is dead.
  $E415,$01

g $E416 Redraw Flag
@ $E416 label=RedrawFlag
D $E416 Set when the room needs to be drawn again.
  $E416,$01

u $E417
  $E417,$01

g $E418 Character Records
@ $E418 label=CharacterRecords
D $E418 The data for each of the four characters, in the same order as #R$E3C3.
T $E418,$09 "#STR(#PC,$04,$09)".
  $E421,$01
@ $E422 label=Alexandre_Status
  $E422,$05 The start of the values which are reset for each new game.
@ $E427 label=Alexandre_CurrentRoom
  $E427,$01 The current room.
  $E428,$08
@ $E430 label=Alexandre_StaminaLevel
  $E430,$01 The stamina level.
  $E431,$09
T $E43A,$09 "#STR(#PC,$04,$09)".
  $E443,$19,$08
T $E45C,$09 "#STR(#PC,$04,$09)".
  $E465,$19,$08
T $E47E,$09 "#STR(#PC,$04,$09)".
  $E487,$19,$08

b $E4A0 Graphics: Cross
@ $E4A0 label=Graphics_Cross
D $E4A0 Shown instead of the portrait of a character who has died. All of the
. bits are flipped when this is drawn.
  $E4A0,$80,$04 #UDGARRAY$04,$05,$04,$04($E4A0-$E503-$01-$20)(cross)

b $E520 Graphics: Punk
@ $E520 label=Graphics_Punk
D $E520 Drawn by #R$DC0C using the mask at #R$E6A0.
  $E520,$0180,$08 #UDGARRAY$08,$38,$04,$08($E520-$E667-$01-$40)(punk)

b $E6A0 Graphics: Punk Mask
@ $E6A0 label=Graphics_PunkMask
D $E6A0 The mask for #R$E520.
  $E6A0,$0180,$08 #UDGARRAY$08,$38,$04,$08($E6A0-$E7E7-$01-$40)(punk-mask)

b $E820 Graphics: Dead Portraits
@ $E820 label=Graphics_DeadPortraits
D $E820 Shown instead of the portraits of characters who have died by stepping
. out of the building. All of the bits are flipped when these are drawn.
  $E820,$80,$04 #UDGARRAY$04,$05,$04,$04($E820-$E883-$01-$20)(dead-portrait-1)
  $E8A0,$80,$04 #UDGARRAY$04,$05,$04,$04($E8A0-$E903-$01-$20)(dead-portrait-2)
  $E920,$80,$04 #UDGARRAY$04,$05,$04,$04($E920-$E983-$01-$20)(dead-portrait-3)
  $E9A0,$80,$04 #UDGARRAY$04,$05,$04,$04($E9A0-$EA03-$01-$20)(dead-portrait-4)

g $EA20 Room Buffer
@ $EA20 label=RoomBuffer
D $EA20 The play area is built here by #R$DAC4, and copied to the screen by
. #R$D0C7. There are #N$50 rows of #N$14 bytes.
  $EA20,$0640,$14

u $F060
  $F060,$C0

b $F120 Graphics: Zombie Mask
@ $F120 label=Graphics_ZombieMask
D $F120 The mask for #R$F2A0.
  $F120,$0180,$08 #UDGARRAY$08,$38,$04,$08($F120-$F267-$01-$40)(zombie-mask)

b $F2A0 Graphics: Zombie
@ $F2A0 label=Graphics_Zombie
D $F2A0 Drawn by #R$DC0C using the mask at #R$F120.
  $F2A0,$0180,$08 #UDGARRAY$08,$38,$04,$08($F2A0-$F3E7-$01-$40)(zombie)

g $F420 Objects
@ $F420 label=Objects
D $F420 There are #N$6F objects, with seven bytes for each one: the location,
. the size (the width in bytes is in the high nibble and the height in
. characters is in the low nibble), the offset of the graphic from #R$F730 (two
. bytes), the horizontal and vertical position, and the flags. The location is a
. room number, or #N$FC-#N$FF for each character, or an object number with bit 7
. set for inside a container. It is #N$00 for the bodies, as they aren't
. anywhere yet.
N $F420 The flags are:
. #TABLE(default,centre,centre)
. { =h Bit | =h Meaning }
. { 0 | Unlocked (ignitions) or full (jerry can) }
. { 4 | Container }
. { 5 | Can be opened or switched on }
. { 6 | Can be picked up }
. { 7 | Visible or open }
. TABLE#
  $F420,$06 #N$00: First truck door. Location: first truck (room #N$4D).
. Position: #N($60),#N$20. Can be opened.
. #UDGARRAY$02,$38,$04,$02($F730-$F761-$01-$10)(truck-door)
@ $F426 label=Object_FirstTruckDoor_Flags
  $F426,$01,b$01 Flags.
  $F427,$06 #N$01: Helicopter door. Location: roof (room #N$3E). Position:
. #N($30),#N$20. Can be opened.
. #UDGARRAY$02,$38,$04,$02($F770-$F7A1-$01-$10)(helicopter-door)
@ $F42D label=Object_HelicopterDoor_Flags
  $F42D,$01,b$01 Flags.
  $F42E,$06 #N$02: Helicopter fuel cap. Location: roof (room #N$3E). Position:
. #N($20),#N$20. Can be opened.
. #UDGARRAY$02,$38,$04,$02($F7B0-$F7C1-$01-$10)(fuel-cap)
@ $F434 label=Object_HelicopterFuelCap_Flags
  $F434,$01,b$01 Flags.
  $F435,$06 #N$03: Restaurant window. Location: restaurant (room #N$23).
. Position: #N($10),#N$10. Can be opened.
. #UDGARRAY$02,$38,$04,$02($F7D0-$F801-$01-$10)(restaurant-window)
@ $F43B label=Object_RestaurantWindow_Flags
  $F43B,$01,b$01 Flags.
  $F43C,$06 #N$04: Hardware shop window. Location: hardware shop (room #N$26).
. Position: #N($80),#N$10. Can be opened.
. #UDGARRAY$02,$38,$04,$02($F810-$F841-$01-$10)(hardware-window)
@ $F442 label=Object_HardwareShopWindow_Flags
  $F442,$01,b$01 Flags.
  $F443,$07 #N$05: Fuse box. Location: fuse box (room #N$11). Position:
. #N($70),#N$10. Can be opened. Container.
. #UDGARRAY$02,$38,$04,$02($F850-$F861-$01-$10)(fuse-box)
  $F44A,$07 #N$06: Medicine cabinet. Location: pharmacy (room #N$33). Position:
. #N($50),#N$10. Can be opened. Container.
. #UDGARRAY$02,$38,$04,$02($F870-$F881-$01-$10)(medicine-cabinet)
  $F451,$07 #N$07: Cupboard. Location: third level corridor (room #N$34).
. Position: #N($10),#N$20. Can be opened. Container.
. #UDGARRAY$02,$38,$04,$02($F890-$F8C1-$01-$10)(cupboard)
  $F458,$07 #N$08: Tool drawer. Location: hardware shop (room #N$26). Position:
. #N($90),#N$30. Can be opened. Container.
. #UDGARRAY$02,$38,$04,$02($F8D0-$F8E1-$01-$10)(tool-drawer)
  $F45F,$07 #N$09: Rifle. Location: gun shop (room #N$29). Position:
. #N($30),#N$10. Can be picked up.
. #UDGARRAY$04,$38,$04,$04($F8F0-$F913-$01-$20)(rifle)
  $F466,$07 #N$0A: Pistol. Location: gun shop (room #N$29). Position:
. #N($50),#N$10. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($F930-$F941-$01-$10)(pistol)
  $F46D,$07 #N$0B: Revolver. Location: gun shop (room #N$29). Position:
. #N($60),#N$10. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($F950-$F961-$01-$10)(revolver)
  $F474,$07 #N$0C: Torch. Inside the tool drawer (#N$08). Can be picked up.
. #UDGARRAY$02,$38,$04,$02($F970-$F981-$01-$10)(torch)
  $F47B,$07 #N$0D: Hammer. Inside the tool drawer (#N$08). Can be picked up.
. #UDGARRAY$02,$38,$04,$02($F990-$F9A1-$01-$10)(hammer)
  $F482,$07 #N$0E: Sledgehammer. Inside the tool drawer (#N$08). Can be picked
. up.
. #UDGARRAY$04,$38,$04,$04($F9B0-$F9D3-$01-$20)(sledgehammer)
  $F489,$07 #N$0F: Shopping trolley. Location: first level corridor (room
. #N$17). Position: #N($50),#N$30. Can be picked up. Container.
. #UDGARRAY$04,$38,$04,$04($F9F0-$FA13-$01-$20)(shopping-trolley)
  $F490,$07 #N$10: Walkie-talkie. Location: office (room #N$2F). Position:
. #N($30),#N$40. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FA30-$FA41-$01-$10)(walkie-talkie)
@ $F497 label=Object_VideoCassette
  $F497,$07 #N$11: Video cassette. Location: video shop (room #N$30). Position:
. #N($60),#N$40. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FA50-$FA61-$01-$10)(video-cassette)
  $F49E,$07 #N$12: Hose. Location: plant shop (room #N$1A). Position:
. #N($40),#N$30. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FA70-$FA81-$01-$10)(hose)
  $F4A5,$07 #N$13: Gloves. Inside the cupboard (#N$07). Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FA90-$FAA1-$01-$10)(gloves)
@ $F4AC label=Object_JerryCan
  $F4AC,$06 #N$14: Jerry can. Inside the cupboard (#N$07). Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FAB0-$FAC1-$01-$10)(jerry-can)
@ $F4B2 label=Object_JerryCan_Flags
  $F4B2,$01,b$01 Flags.
  $F4B3,$07 #N$15: Cage trolley. Location: basement corridor (room #N$0F).
. Position: #N($40),#N$30. Can be picked up. Container.
. #UDGARRAY$04,$38,$04,$04($FAD0-$FAF3-$01-$20)(cage-trolley)
  $F4BA,$07 #N$16: First aid kit. Inside the medicine cabinet (#N$06). Can be
. picked up.
. #UDGARRAY$02,$38,$04,$02($FB10-$FB21-$01-$10)(first-aid-kit)
@ $F4C1 label=Object_Fuse
  $F4C1,$07 #N$17: Fuse. Location: electronics shop (room #N$3A). Position:
. #N($50),#N$30. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FB30-$FB41-$01-$10)(fuse)
  $F4C8,$07 #N$18: Binoculars. Location: optician (room #N$1C). Position:
. #N($08),#N$20. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FB50-$FB61-$01-$10)(binoculars)
@ $F4CF label=Object_AlexandresBody
  $F4CF,$07 #N$19: Alexandre's body.
  $F4D6,$07 #N$1A: Sylvie's body.
  $F4DD,$07 #N$1B: Yannick's body.
  $F4E4,$07 #N$1C: Patrick's body.
  $F4EB,$07 #N$1D: Lift keys. Location: office (room #N$2F). Position:
. #N($60),#N$30. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FBB0-$FBC1-$01-$10)(lift-keys)
@ $F4F2 label=Object_Rope
  $F4F2,$07 #N$1E: Rope. Location: sports shop (room #N$35). Position:
. #N($30),#N$40. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FBD0-$FBE1-$01-$10)(rope)
  $F4F9,$07 #N$1F: Book. Location: bookshop (room #N$15). Position:
. #N($40),#N$40. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FBF0-$FC01-$01-$10)(book)
  $F500,$07 #N$20: Screwdriver. Inside the tool drawer (#N$08). Can be picked
. up.
. #UDGARRAY$02,$38,$04,$02($FC10-$FC21-$01-$10)(screwdriver)
@ $F507 label=Object_FirstZombieBody
  $F507,$07 #N$21: Zombie body.
  $F50E,$07 #N$22: Zombie body.
  $F515,$07 #N$23: Zombie body.
  $F51C,$07 #N$24: Zombie body.
  $F523,$07 #N$25: Zombie body.
  $F52A,$07 #N$26: Zombie body.
  $F531,$07 #N$27: Zombie body.
  $F538,$07 #N$28: Zombie body.
  $F53F,$07 #N$29: Zombie body.
  $F546,$07 #N$2A: Zombie body.
@ $F54D label=Object_FirstTruckKey
  $F54D,$07 #N$2B: First truck key. Location: control room (room #N$3B).
. Position: #N($30),#N$40. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FC70-$FC81-$01-$10)(truck-key)
@ $F554 label=Object_SecondTruckKey
  $F554,$07 #N$2C: Second truck key. Location: control room (room #N$3B).
. Position: #N($60),#N$40. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FC70-$FC81-$01-$10)(truck-key)
@ $F55B label=Object_ThirdTruckKey
  $F55B,$07 #N$2D: Third truck key. Location: control room (room #N$3B).
. Position: #N($70),#N$40. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FC70-$FC81-$01-$10)(truck-key)
  $F562,$07 #N$2E: Bed. Location: furniture shop (room #N$22). Position:
. #N($30),#N$30.
. #UDGARRAY$04,$38,$04,$04($FC90-$FCB3-$01-$20)(bed)
  $F569,$07 #N$2F: Helicopter control stick. Location: helicopter cockpit (room
. #N$4C). Position: #N($38),#N$40.
. #UDGARRAY$04,$38,$04,$04($FC90-$FCB3-$01-$20)(bed)
  $F570,$06 #N$30: Video recorder. Location: hi-fi shop (room #N$1D). Position:
. #N($20),#N$20. Can be opened. Container.
. #UDGARRAY$04,$38,$04,$04($FCD0-$FCF3-$01-$20)(video-recorder)
@ $F576 label=Object_VideoRecorder_Flags
  $F576,$01,b$01 Flags.
  $F577,$06 #N$31: Television screen. Location: hi-fi shop (room #N$1D).
. Position: #N($20),#N$12. Can be switched on.
. #UDGARRAY$04,$38,$04,$04($FD10-$FD33-$01-$20)(television-screen)
@ $F57D label=Object_TelevisionScreen_Flags
  $F57D,$01,b$01 Flags.
  $F57E,$06 #N$32: First truck ignition. Location: first truck cab (room #N$4B).
. Position: #N($60),#N$30.
. #UDGARRAY$02,$38,$04,$02($FD50-$FD61-$01-$10)(truck-ignition)
@ $F584 label=Object_FirstTruckIgnition_Flags
  $F584,$01,b$01 Flags.
  $F585,$06 #N$33: Second truck ignition. Location: second truck cab (room
. #N$50). Position: #N($60),#N$30.
. #UDGARRAY$02,$38,$04,$02($FD50-$FD61-$01-$10)(truck-ignition)
@ $F58B label=Object_SecondTruckIgnition_Flags
  $F58B,$01,b$01 Flags.
  $F58C,$06 #N$34: Third truck ignition. Location: third truck cab (room #N$51).
. Position: #N($60),#N$30.
. #UDGARRAY$02,$38,$04,$02($FD50-$FD61-$01-$10)(truck-ignition)
@ $F592 label=Object_ThirdTruckIgnition_Flags
  $F592,$01,b$01 Flags.
  $F593,$06 #N$35: Helicopter fuel gauge. Location: helicopter cockpit (room
. #N$4C). Position: #N($20),#N$30.
. #UDGARRAY$02,$38,$04,$02($FD70-$FD81-$01-$10)(fuel-gauge)
@ $F599 label=Object_HelicopterFuelGauge_Flags
  $F599,$01,b$01 Flags.
  $F59A,$06 #N$36: Van fuel cap. Location: van (room #N$4E). Position:
. #N($70),#N$20. Can be opened.
. #UDGARRAY$02,$38,$04,$02($FDD0-$FDE1-$01-$10)(van-fuel-cap)
@ $F5A0 label=Object_VanFuelCap_Flags
  $F5A0,$01,b$01 Flags.
  $F5A1,$06 #N$37: Power switch. Location: control room (room #N$3B). Position:
. #N($80),#N$30.
. #UDGARRAY$02,$38,$04,$02($FD90-$FDA1-$01-$10)(power-switch)
@ $F5A7 label=Object_PowerSwitch_Flags
  $F5A7,$01,b$01 Flags.
  $F5A8,$07 #N$38: Basement lift button. Location: basement lift (room #N$08).
. Position: #N($28),#N$10.
  $F5AF,$07 #N$39: First level lift button. Location: first level lift (room
. #N$21). Position: #N($28),#N$10.
  $F5B6,$07 #N$3A: Second level lift button. Location: second level lift (room
. #N$24). Position: #N($28),#N$10.
  $F5BD,$07 #N$3B: Third level lift button. Location: third level lift (room
. #N$31). Position: #N($28),#N$10.
  $F5C4,$07 #N$3C: Fourth level lift button. Location: control room (room
. #N$3B). Position: #N($28),#N$10.
  $F5CB,$07 #N$3D: Lift sign. Location: lift (room #N$3F). Position:
. #N($80),#N$10.
  $F5D2,$07 #N$3E: Computer. Location: computer shop (room #N$27). Position:
. #N($60),#N$10.
  $F5D9,$07 #N$3F: Hanging meat. Location: food shop (room #N$14). Position:
. #N($80),#N$00.
  $F5E0,$07 #N$40: Bottles. Location: food shop (room #N$14). Position:
. #N($00),#N$10.
  $F5E7,$07 #N$41: Restaurant table drink. Location: restaurant (room #N$23).
. Position: #N($10),#N$30.
  $F5EE,$07 #N$42: Restaurant table food. Location: restaurant (room #N$23).
. Position: #N($20),#N$30.
@ $F5F5 label=Object_HelicopterKey
  $F5F5,$07 #N$43: Helicopter key. Held by Alexandre. Can be picked up.
. #UDGARRAY$02,$38,$04,$02($FDB0-$FDC1-$01-$10)(helicopter-key)
  $F5FC,$06 #N$44: Second truck door. Location: second truck (room #N$52).
. Position: #N($60),#N$20. Can be opened.
. #UDGARRAY$02,$38,$04,$02($F730-$F761-$01-$10)(truck-door)
@ $F602 label=Object_SecondTruckDoor_Flags
  $F602,$01,b$01 Flags.
  $F603,$06 #N$45: Third truck door. Location: third truck (room #N$53).
. Position: #N($60),#N$20. Can be opened.
. #UDGARRAY$02,$38,$04,$02($F730-$F761-$01-$10)(truck-door)
@ $F609 label=Object_ThirdTruckDoor_Flags
  $F609,$01,b$01 Flags.
  $F60A,$07 #N$46: First truck pedal. Location: first truck cab (room #N$4B).
. Position: #N($38),#N$48.
  $F611,$07 #N$47: Second truck pedal. Location: second truck cab (room #N$50).
. Position: #N($38),#N$48.
  $F618,$07 #N$48: Third truck pedal. Location: third truck cab (room #N$51).
. Position: #N($38),#N$48.
  $F61F,$07 #N$49: Lift up button. Location: lift (room #N$3F). Position:
. #N($00),#N$08.
  $F626,$07 #N$4A: Lift down button. Location: lift (room #N$3F). Position:
. #N($00),#N$18.
@ $F62D label=Object_EleventhZombieBody
  $F62D,$07 #N$4B: Zombie body.
  $F634,$07 #N$4C: Zombie body.
  $F63B,$07 #N$4D: Zombie body.
  $F642,$07 #N$4E: Zombie body.
  $F649,$07 #N$4F: Zombie body.
  $F650,$07 #N$50: Zombie body.
  $F657,$07 #N$51: Zombie body.
  $F65E,$07 #N$52: Zombie body.
  $F665,$07 #N$53: Zombie body.
  $F66C,$07 #N$54: Zombie body.
  $F673,$07 #N$55: Zombie body.
  $F67A,$07 #N$56: Zombie body.
  $F681,$07 #N$57: Zombie body.
  $F688,$07 #N$58: Zombie body.
  $F68F,$07 #N$59: Zombie body.
  $F696,$07 #N$5A: Zombie body.
  $F69D,$07 #N$5B: Zombie body.
  $F6A4,$07 #N$5C: Zombie body.
  $F6AB,$07 #N$5D: Zombie body.
  $F6B2,$07 #N$5E: Zombie body.
  $F6B9,$07 #N$5F: Zombie body.
  $F6C0,$07 #N$60: Zombie body.
  $F6C7,$07 #N$61: Zombie body.
  $F6CE,$07 #N$62: Zombie body.
  $F6D5,$07 #N$63: Zombie body.
  $F6DC,$07 #N$64: Zombie body.
  $F6E3,$07 #N$65: Zombie body.
  $F6EA,$07 #N$66: Zombie body.
  $F6F1,$07 #N$67: Zombie body.
  $F6F8,$07 #N$68: Zombie body.
  $F6FF,$07 #N$69: Zombie body.
  $F706,$07 #N$6A: Zombie body.
  $F70D,$07 #N$6B: Zombie body.
  $F714,$07 #N$6C: Zombie body.
  $F71B,$07 #N$6D: Zombie body.
  $F722,$07 #N$6E: Zombie body.

u $F729
  $F729,$07

b $F730 Graphics: Objects
@ $F730 label=Graphics_Objects
D $F730 The graphics for #R$F420, found by adding an offset to this address.
  $F730,$40,$02 #UDGARRAY$02,$38,$04,$02($F730-$F761-$01-$10)(truck-door)
  $F770,$40,$02 #UDGARRAY$02,$38,$04,$02($F770-$F7A1-$01-$10)(helicopter-door)
  $F7B0,$20,$02 #UDGARRAY$02,$38,$04,$02($F7B0-$F7C1-$01-$10)(fuel-cap)
  $F7D0,$40,$02 #UDGARRAY$02,$38,$04,$02($F7D0-$F801-$01-$10)(restaurant-window)
  $F810,$40,$02 #UDGARRAY$02,$38,$04,$02($F810-$F841-$01-$10)(hardware-window)
  $F850,$20,$02 #UDGARRAY$02,$38,$04,$02($F850-$F861-$01-$10)(fuse-box)
  $F870,$20,$02 #UDGARRAY$02,$38,$04,$02($F870-$F881-$01-$10)(medicine-cabinet)
  $F890,$40,$02 #UDGARRAY$02,$38,$04,$02($F890-$F8C1-$01-$10)(cupboard)
  $F8D0,$20,$02 #UDGARRAY$02,$38,$04,$02($F8D0-$F8E1-$01-$10)(tool-drawer)
  $F8F0,$40,$04 #UDGARRAY$04,$38,$04,$04($F8F0-$F913-$01-$20)(rifle)
  $F930,$20,$02 #UDGARRAY$02,$38,$04,$02($F930-$F941-$01-$10)(pistol)
  $F950,$20,$02 #UDGARRAY$02,$38,$04,$02($F950-$F961-$01-$10)(revolver)
  $F970,$20,$02 #UDGARRAY$02,$38,$04,$02($F970-$F981-$01-$10)(torch)
  $F990,$20,$02 #UDGARRAY$02,$38,$04,$02($F990-$F9A1-$01-$10)(hammer)
  $F9B0,$40,$04 #UDGARRAY$04,$38,$04,$04($F9B0-$F9D3-$01-$20)(sledgehammer)
  $F9F0,$40,$04 #UDGARRAY$04,$38,$04,$04($F9F0-$FA13-$01-$20)(shopping-trolley)
  $FA30,$20,$02 #UDGARRAY$02,$38,$04,$02($FA30-$FA41-$01-$10)(walkie-talkie)
  $FA50,$20,$02 #UDGARRAY$02,$38,$04,$02($FA50-$FA61-$01-$10)(video-cassette)
  $FA70,$20,$02 #UDGARRAY$02,$38,$04,$02($FA70-$FA81-$01-$10)(hose)
  $FA90,$20,$02 #UDGARRAY$02,$38,$04,$02($FA90-$FAA1-$01-$10)(gloves)
  $FAB0,$20,$02 #UDGARRAY$02,$38,$04,$02($FAB0-$FAC1-$01-$10)(jerry-can)
  $FAD0,$40,$04 #UDGARRAY$04,$38,$04,$04($FAD0-$FAF3-$01-$20)(cage-trolley)
  $FB10,$20,$02 #UDGARRAY$02,$38,$04,$02($FB10-$FB21-$01-$10)(first-aid-kit)
  $FB30,$20,$02 #UDGARRAY$02,$38,$04,$02($FB30-$FB41-$01-$10)(fuse)
  $FB50,$20,$02 #UDGARRAY$02,$38,$04,$02($FB50-$FB61-$01-$10)(binoculars)
  $FB70,$40,$04 #UDGARRAY$04,$38,$04,$04($FB70-$FB93-$01-$20)(characters-body)
  $FBB0,$20,$02 #UDGARRAY$02,$38,$04,$02($FBB0-$FBC1-$01-$10)(lift-keys)
  $FBD0,$20,$02 #UDGARRAY$02,$38,$04,$02($FBD0-$FBE1-$01-$10)(rope)
  $FBF0,$20,$02 #UDGARRAY$02,$38,$04,$02($FBF0-$FC01-$01-$10)(book)
  $FC10,$20,$02 #UDGARRAY$02,$38,$04,$02($FC10-$FC21-$01-$10)(screwdriver)
  $FC30,$40,$04 #UDGARRAY$04,$38,$04,$04($FC30-$FC53-$01-$20)(zombie-body)
  $FC70,$20,$02 #UDGARRAY$02,$38,$04,$02($FC70-$FC81-$01-$10)(truck-key)
  $FC90,$40,$04 #UDGARRAY$04,$38,$04,$04($FC90-$FCB3-$01-$20)(bed)
  $FCD0,$40,$04 #UDGARRAY$04,$38,$04,$04($FCD0-$FCF3-$01-$20)(video-recorder)
  $FD10,$40,$04 #UDGARRAY$04,$38,$04,$04($FD10-$FD33-$01-$20)(television-screen)
  $FD50,$20,$02 #UDGARRAY$02,$38,$04,$02($FD50-$FD61-$01-$10)(truck-ignition)
  $FD70,$20,$02 #UDGARRAY$02,$38,$04,$02($FD70-$FD81-$01-$10)(fuel-gauge)
  $FD90,$20,$02 #UDGARRAY$02,$38,$04,$02($FD90-$FDA1-$01-$10)(power-switch)
  $FDB0,$20,$02 #UDGARRAY$02,$38,$04,$02($FDB0-$FDC1-$01-$10)(helicopter-key)
  $FDD0,$20,$02 #UDGARRAY$02,$38,$04,$02($FDD0-$FDE1-$01-$10)(van-fuel-cap)

u $FDF0
  $FDF0,$0D

g $FDFD Interrupt Jump
@ $FDFD label=InterruptJump
D $FDFD Holds a jump to #R$DBA6, written here by #R$D110.
  $FDFD,$03

g $FE00 Interrupt Vector Table
@ $FE00 label=InterruptVectorTable
D $FE00 Filled with #N$FD by #R$D110, so that every interrupt goes to #R$FDFD.
. This also overwrites the first byte of #R$FF00, which is not needed again.
  $FE00,$0100,$10

c $FF00 Load Game
@ $FF00 label=Load_Game
D $FF00 Loads the rest of the game from the tape. The first and the last block
. are both screens, and the one between them is the game.
.
. This is run by the one line of BASIC at the start of the tape:
.
. #HTML(<code>)10 CLEAR 24576: LOAD ""CODE : RANDOMIZE USR 65280#HTML(</code>)
  $FF00,$03 Set the stack pointer to #N$FFFF.
N $FF03 Load the #R$4000@loader(loading screen).
  $FF03,$04 Point #REGix at #N$4000 (screen buffer).
  $FF07,$03 Set the length in #REGde to #N$1B00.
  $FF0A,$03 Call #R$FF24.
N $FF0D Load the game itself.
  $FF0D,$04 Point #REGix at #R$6000.
  $FF11,$03 Set the length in #REGde to #N$9F00.
  $FF14,$03 Call #R$FF24.
N $FF17 Load #R$4000, which also has the portraits.
  $FF17,$04 Point #REGix at #N$4000 (screen buffer).
  $FF1B,$03 Set the length in #REGde to #N$1B00.
  $FF1E,$03 Call #R$FF24.
N $FF21 Everything has loaded, so start the game.
@ $FF21 label=Start_Game
  $FF21,$03 Jump to #R$C649.

c $FF24 Load Game Block
@ $FF24 label=Load_Game_Block
D $FF24 Loads a block of data from the tape, using #SKOOLKID$0562(LD-BYTES).
R $FF24 IX Address to load the data to
R $FF24 DE Length of the data
N $FF24 This does the same as the start of LD-BYTES in the ROM, but without the
. part which stops the program if BREAK is pressed.
  $FF24,$01 Set the carry flag to load the data, rather than verify it.
  $FF25,$02 Set #REGa to #N$FF for a data block.
  $FF27,$01 Reset the zero flag, as the ROM uses this to tell that it is waiting
. for the first byte.
  $FF28,$01 Exchange #REGaf with its shadow register.
  $FF29,$01 Restore the value of #REGd.
  $FF2A,$01 Disable interrupts.
  $FF2B,$04 Set the border to #INK($07), with the MIC output off.
  $FF2F,$03 Jump to #SKOOLKID$0562(LD-BYTES).

u $FF32
  $FF32,$CE
