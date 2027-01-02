; Copyright UbiSoft Ltd 1990, 2027 ArcadeGeek LTD.

> $4000 @start
> $4000 @remote=main:$FF00
b $4000 Loading Screen
@ $4000 org=$4000
@ $4000 label=LoadingScreen
D $4000 This is the first of the two screens which are loaded by
. #R$FF00@main(Load_Game). It is shown while the rest of the game loads, and is
. then replaced by the control panel.
N $4000 #UDGTABLE
. { =h Zombi Loading Screen. }
. { #SCR$02(loading) }
. UDGTABLE#
  $4000,$1800,$20 Pixels.
  $5800,$0300,$20 Attributes.

i $5B00
