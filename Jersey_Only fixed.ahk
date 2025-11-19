;20251118


#Include C:\Program Files\AutoHotkey\Lib\JSON.ahk ; Include JSON library
#NoEnv
#Persistent
SendMode Input

#SingleInstance
#Include <JSON>
FileRemoveDir, Jersey, 1

SetTitleMatchMode 2
SetFormat, float, 6.1
WinGetActiveTitle, winct
WinGet, active_winct, ID, A

;===================================================================================================================================

tailUrl := "100.100.108.127:8080"

getserver := "riding168.com"

; site_dd_mm_yy :=  "26-" A_MM "-" A_YYYY
site_dd_mm_yy := A_DD "-" A_MM "-" A_YYYY

citiKod := "3H"

overseaKod := "14H"
; overseaKod := "171H"
; overseaKod := "172H"
tkt_font := 9
odd_font := 15

combo_num =  ||1|2|3|4|5|6|7|8|9|10|11|12|13|14|

;=================================================================================================================================== Gui begin 

guiId := 14
total_hs_number = %guiId%

gui_xpos = 0

gui_ypos = 0

gui_height := 145
gui_width := 1300

Gui, %guiId%:Color, Black, Black
; Gui, %guiId%:Color, gray, ; Black
Gui, %guiId%:Margin, 0, 5

Gui, %guiId%:Font, s10 wbold, Arial
Gui, %guiId%:Add, Edit, cwhite  vsite_odd_venue +Center  w40 h22 x5 y3, 
Gui, %guiId%:Add, Edit, cwhite  vsite_date +Center  w40 h22 xp+42 yp+0, 
Gui, %guiId%:Add, Edit, cwhite  vsite_venue +Center  w40 hp+0 xp-42 yp+25, 3H
Gui, %guiId%:Add, Button, ge_xit +Center w40 h20 xp+42 yp+0, X
Gui, %guiId%:Add, Text, cwhite   +Center  w40 hp+0 xp-42 yp+27, Rc
Gui, %guiId%:Add, ComboBox, vsite_race +Center  w40 xp+40 yp-3, %combo_num%

Gui, %guiId%:Add, Radio, cwhite vhk_get_info_radio gget_hk_data +Center w55 hp+0 xp-40 yp+35, Start

Gui, %guiId%:Add, Button, grerun +Center w80 h20 xp+0 yp+28, NewGui

;=================================================================================================================================== gate

Gui, %guiId%:Font, s10 wbold, Arial
; xx_pos  := 5

first_xx_pos  := 150
xx_pos  := first_xx_pos
; yy_pos  := 30
yy_pos  := 3
xx_next_pos := 82

col_cntt = 1
loop, %total_hs_number%
    {
   ;  Gui, %guiId%:Add, Edit, x%xx_pos% y%yy_pos% w80 h20 v%col_cntt%br cE9E6E5x +Center -E0x200 -VScroll, Gate_%col_cntt%
    Gui, %guiId%:Add, Edit, x%xx_pos% y%yy_pos% w80 h20 v%col_cntt%br cE9E6E5x +Center -E0x200 -VScroll, 
    xx_pos += %xx_next_pos%
    col_cntt += 1
    }

;=================================================================================================================================== picture

xx_pos  := first_xx_pos + 20
yy_pos  := yy_pos + 25
col_cntt = 1
loop, %total_hs_number%
    {
    Gui, %guiId%:Add, Picture, x%xx_pos% y%yy_pos% w50 h50 v%col_cntt%pic, 
    xx_pos += %xx_next_pos%
    col_cntt += 1
    }

;=================================================================================================================================== issueBox

; Gui, %guiId%:Font, s10 wbold, Arial
; xx_pos  := 5
; yy_pos  := yy_pos + 55
; col_cntt = 1
; loop, %total_hs_number%
;     {
;     Gui, %guiId%:Add, Edit, x%xx_pos% y%yy_pos% w80 h18 v%col_cntt%issueBox cblack +Center -E0x200 -VScroll, ???
;     xx_pos += %xx_next_pos%
;     col_cntt += 1
;     }

;=================================================================================================================================== jerseyNum

Gui, %guiId%:Font, s16 wbold, Arial
xx_pos  := first_xx_pos + 5
; yy_pos  := yy_pos + 20
yy_pos  := yy_pos + 55
col_cntt = 1
loop, %total_hs_number%
    {
    Gui, %guiId%:Add, Edit, x%xx_pos% y%yy_pos% w80 h20 v%col_cntt%jerseyNum cAqua +Center -E0x200 -VScroll,
    xx_pos += %xx_next_pos%
    col_cntt += 1
    }

;=================================================================================================================================== ttl_tkt

; Gui, %guiId%:Font, s10 wbold, Arial
; xx_pos  := 5
; yy_pos  := yy_pos + 22
; col_cntt = 1
; loop, %total_hs_number%
;     {
;     Gui, %guiId%:Add, Edit, x%xx_pos% y%yy_pos% w80 h17 v%col_cntt%ttl_tkt cA9F2A9 +Center -E0x200 -VScroll,
;     xx_pos += %xx_next_pos%
;     col_cntt += 1
;     }

;=================================================================================================================================== rider

Gui, %guiId%:Font, s10
xx_pos  := first_xx_pos + 5
; yy_pos  := yy_pos + 15
yy_pos  := yy_pos + 22
col_cntt = 1
loop, %total_hs_number%
    {
    Gui, %guiId%:Add, Edit, x%xx_pos% y%yy_pos% w80 h15 v%col_cntt%rider cwhite +Center -E0x200 -VScroll, 
    xx_pos += %xx_next_pos%
    col_cntt += 1
    }

;=================================================================================================================================== horseSpeed

Gui, %guiId%:Font, s10
xx_pos  := first_xx_pos + 5
yy_pos  := yy_pos + 17
col_cntt = 1
loop, %total_hs_number%
    {
    Gui, %guiId%:Add, Edit, x%xx_pos% y%yy_pos% w80 v%col_cntt%speedbox cwhite +Center -E0x200 -VScroll, 
    xx_pos += %xx_next_pos%
    col_cntt += 1
    }

;=================================================================================================================================== Gui display location

; Gui +OwnDialogs    
Gui, %guiId%:+AlwaysOnTop 
Gui, %guiId%: -Caption
Gui, %guiId%: Show, x%gui_xpos% y%gui_ypos% h%gui_height% w%gui_width%, jersey_only    ;show 12

return


;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

get_hk_data:

Gui, %guiId%:Submit, nohide

;=================================================================================================================================== get source code from SCMP.COM

url_get := "https://www.scmp.com/sport/racing/racecard/@"
StringReplace, url_get, url_get, @ , %site_race%

InOutData :=
WinHttpRequest(url_get, InOutData := "", InOutHeaders := Headers(), "Timeout: 1`nNO_AUTO_REDIRECT")
InOutData := RegExReplace(InOutData, "<script>.*DATA>")
url_venue := 
url_venue := InOutData
; msgbox,,url_get, % url_venue

if (url_venue = "")
    {
    url_venue := URLDownloadToVar(url_get)
   ;  MsgBox % url_venue
    }

RegExMatch(url_venue, "s)<div id=""race-table-header"" class=page-racecard>`n\s+<h1>(?P<ddd>\d+) (?P<mmm>.*) (?P<yyy>\d+) - (?P<vne>Happy Valley|Sha Tin)</h1>", field1_)
_yyy :=
_yyy := field1_yyy

month_ := {"January":"01","February":"02","March":"03","April":"04","May":"05","June":"06","July":"07","August":"08","September":"09","October":"10","November":"11","December":"12"}
_mmm := 
_mmm := month_[field1_mmm]

_ddd :=
if(field1_ddd <= 9)
   {
   _ddd .= 0 . field1_ddd
   GuiControl, %guiId%:, site_date, %_ddd%
   }
else
   {
   _ddd := field1_ddd
   GuiControl, %guiId%:, site_date, %_ddd%
   }

site_dd_mm_yy = %_ddd%-%_mmm%-%_yyy%
odd_yy_mmm_dd = %_yyy%-%_mmm%-%_ddd% 
; msgbox % _ddd " - " _mmm " - " _yyy "`n" site_dd_mm_yy

;=================================================================================================================================== get venue

If(field1_vne = "Happy Valley")
   {
   vneCode = HV
   ; msgbox HV
   GuiControl, %guiId%:, site_odd_venue, %vneCode%
   GuiControl, %guiId%:, tvpos1, %hv_tv%
   }
Else
   {
   vneCode = ST
   ; msgbox ST
   GuiControl, %guiId%:, site_odd_venue, %vneCode%
   GuiControl, %guiId%:, tvpos1, %st_tv%
   }

;=================================================================================================================================== get venue course

; RegExMatch(url_venue, "s)<h1>Race.*?</p>", data1)
; RegExMatch(data1, "s)<p>""(?P<course>.*)"" Course, (?P<dist>\d+)", field2_)
; IfInString, field2_, "All Weather Track"
;    {
;    field2_course := "AWT"
;    }

; courseDist .= vneCode "," field2_course "," field2_dist
; IfInString, courseDist, +
; StringReplace, courseDist, courseDist, +, \+

; courseDataURL := "https://script.google.com/macros/s/AKfycbzFrTLeUdGgf6yB80c4r2ernzdNqBCxXFnn-95Q-8T33cu3a6g9W68kRu_3QhjsPtwbpA/exec"
; whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
; whr.Open("GET", courseDataURL, true)
; whr.Send()
; whr.WaitForResponse()
; courseData := ""
; courseData := whr.ResponseText

; StringReplace, courseData, courseData, ",, all

; RegExMatch(courseData, "s)(" courseDist ")(.*?])", rc_data)
; StringReplace, rc_data, rc_data, ], 


; GuiControl, %guiId%:, tv_data, %rc_data%
; if (field2_dist >= 1600 && field2_dist < 1800) 
;    {
;    Gui, %guiId%:Font, s16 cff9900
;    GuiControl, %guiId%:Font, tv_data
;    }
; else if (field2_dist >= 1800) 
;    {
;    Gui, %guiId%:Font, s16 cred
;    GuiControl, %guiId%:Font, tv_data
;    }

;=================================================================================================================================== get horse speed

testurl01 := "https://script.google.com/macros/s/AKfycbzgDQM4WM6xJz1SYqE5TxDfwyekTVuymLPIcyeyLYU4iiJVjXsQwFBS3O4BilMqs3ELMA/exec"
testurl02 := "https://script.google.com/macros/s/AKfycbz6q_WDw6iiDJkpAuW11cvoF3Mi9FRxSm4BPlU5wm5T8FqxJ0psXPoy9i_u_65c8S8e/exec"
testurl03 := "https://script.google.com/macros/s/AKfycbzPDWKdbGpDJXeHo2frIub1gO7Zv7PzxKQYMilghNehljof3fJT-mAN2tCwndzIgOY1/exec"
testurl04 := "https://script.google.com/macros/s/AKfycbw0osWoyv0dU2R18HwInFPEjXZDBkLUwNiZKlrg58oXxv2DFAb5TsbOPQGd3-c9Nir6/exec"
testurl05 := "https://script.google.com/macros/s/AKfycbz8BC4MIx1eVI_QSXm8l2iFrv3lLiNqgviUG_wM4qaydTzueMq7vlFhNgTP3AlsxCsL/exec"
testurl06 := "https://script.google.com/macros/s/AKfycbw3rCBbar-nAMbe1JQJWkagZ6H_wHfQz9nTTWUu5xN_COiyoUIiNaIaYN6uqTbli89R/exec"
testurl07 := "https://script.google.com/macros/s/AKfycbwO8u5LjMuF71fHIJ53iOEly1wBO-EpvNXtBPpU9XgDGpEfJC5MPMvYnGzFAYlqJUHJXg/exec"
testurl08 := "https://script.google.com/macros/s/AKfycbxvzLIrGgMC0AtVOVaGY21MG3DEECbH0PdD8cfh1EMMyNzHEtP_uxUd_m-pYEaUvEDj9Q/exec"
testurl09 := "https://script.google.com/macros/s/AKfycbx2sce-54PXdAHOsb_k65N8uULuZY23xtJoIXo-Gpu8NL7d69ZBJXwF1Zc4NvS4EXA6/exec"
testurl010 := "https://script.google.com/macros/s/AKfycbyLOZeJKRxkhRtBLpvPgpvJ9V4wwznYfVoRZb6lje5x3SvcPkSxVtkqC0M1C-sGdMAgFg/exec"
testurl011 := "https://script.google.com/macros/s/AKfycbwFu2O_GOfQtj7oBjMsht3CuO1oZcOlBtsNKU7QcXxZWnUZOV-e4j9DDYRx_xJF3O4L/exec"

if (site_race = 1)
   {
   hseSpeedURL :=  testurl01
   }
else if (site_race = 2)
   {
   hseSpeedURL :=  testurl02
   }
else if (site_race = 3)
   {
   hseSpeedURL :=  testurl03
   }
else if (site_race = 4)
   {
   hseSpeedURL :=  testurl04
   }
else if (site_race = 5)
   {
   hseSpeedURL :=  testurl05
   }
else if (site_race = 6)
   {
   hseSpeedURL :=  testurl06
   }
else if (site_race = 7)
   {
   hseSpeedURL :=  testurl07
   }
else if (site_race = 8)
   {
   hseSpeedURL :=  testurl08
   }
else if (site_race = 9)
   {
   hseSpeedURL :=  testurl09
   }
else if (site_race = 10)
   {
   hseSpeedURL :=  testurl010
   }
else if (site_race = 11)
   {
   hseSpeedURL :=  testurl011
   }

whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
whr.Open("GET", hseSpeedURL, true)
whr.Send()
whr.WaitForResponse()
hseSpeedList := ""
hseSpeedList := whr.ResponseText

StringReplace, hseSpeedList, hseSpeedList, ",, all
; msgbox % hseSpeedList


loop, 14
   {
   RegExMatch(hseSpeedList, "s)\[(.*?\])", paceData)   
	StringReplace, hseSpeedList, hseSpeedList, %paceData%
	StringReplace, paceData, paceData, [,, all
	StringReplace, paceData, paceData, ],, all
   StringSplit, dataArray, paceData, `,

   ; MsgBox,  % hseSpeedList "`n`n`npaceData := " paceData
   ; . "`nhs : " dataArray1
   ; . "`ncode : " dataArray2
   ; . "`npace : " dataArray3
   ; . "`ncaller : " dataArray4
   ; . "`ngate : " dataArray5
   ; . "`nhs : " dataArray1
   ; . "`ncode : " dataArray3
   ; . "`npace : " dataArray4
   ; . "`ncaller : " dataArray2
   ; . "`ngate : " dataArray5


   ; . "`n`nhs : " dataArray1
   ; . "`ncaller : " dataArray2
   ; . "`npace : " dataArray3
   ; . "`ncode : " dataArray4
   ; . "`ngate : " dataArray5


   ; GuiControl, %guiId%:, %dataArray5%caller, %dataArray4% 
   ; GuiControl, %guiId%:, %dataArray5%jerseyNum, %dataArray1%
   ; GuiControl, %guiId%:, %dataArray5%speedbox, %dataArray3%

   GuiControl, %guiId%:, %dataArray1%caller, %dataArray2% 
   GuiControl, %guiId%:, %dataArray1%jerseyNum, %dataArray1%
   GuiControl, %guiId%:, %dataArray1%speedbox, %dataArray3%
   
         if (dataArray3 = "L1")
            {
            Gui, %guiId%:Font, s10 c00ff00
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            }
         else if (dataArray3 = "L2")
            {
            Gui, %guiId%:Font, s10 c00ff00
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
         else if (dataArray3 = "L3")
            {
            Gui, %guiId%:Font, s10 c00ff00
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
         else if dataArray3 contains Normal
            {
            Gui, %guiId%:Font, s10 cffff00
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            }   
         else if (dataArray3 = "Slow")
            {
            Gui, %guiId%:Font, s10 cff0000
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            }   
         else if (dataArray3 = "Slow_1") 
            {
            Gui, %guiId%:Font, s10 cff0000
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            }   
         else if (dataArray3 = "Slow_2") 
            {
            Gui, %guiId%:Font, s10 cff0000
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            }   
         else if (dataArray3 = "Slow_3") 
            {
            Gui, %guiId%:Font, s10 cff0000
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
         else if (dataArray3 = "V_Slow") 
            {
            Gui, %guiId%:Font, s10 cff0000
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
         else if (dataArray3 = "New") 
            {
            Gui, %guiId%:Font, s10 cffffff
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
         else if (dataArray3 = "New_X") 
            {
            Gui, %guiId%:Font, s10 cffffff
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
         else if (dataArray3 = "New_1") 
            {
            Gui, %guiId%:Font, s10 cffffff
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
         else if (dataArray3 = "New_2") 
            {
            Gui, %guiId%:Font, s10 cffffff
            GuiControl, %guiId%:Font, %dataArray1%speedbox
            } 
   }

;=================================================================================================================================== get jersey

RegExMatch(url_venue, "s)<div class=""race-table"">(.*)<table class=""remarks"">", data2)
FileCreateDir, Jersey

loop, %total_hs_number%
      {
      RegExMatch(data2, "s)""horse_number"">(?P<hseNum>" A_Index ")</td>", field3_)
      StringReplace, data2, data2, % field3_, 

      RegExMatch(data2, "s)<a href=""/sport/racing/stats/horses/(?P<hsCode>.\d+)/", field4_)
      StringReplace, data2, data2, % field4_, 
      if (field3_hseNum > 0)
         {
         URLDownloadToFile, https://racing.hkjc.com/racing/content/Images/RaceColor/%field4_hsCode%.gif, %A_ScriptDir%\jersey\jersey%field4_hsCode%.gif

         RegExMatch(data2, "s)<td align=""center"">(?P<br>\d+)</td><td align=""center"" class=""overnight_win_odds"">", field5_)
         StringReplace, data2, data2, % field5_, 


         GuiControl, %guiId%:, %field3_hseNum%pic, %A_ScriptDir%\jersey\jersey%field4_hsCode%.gif
         }

      RegExMatch(data2, "s)<a href=""/sport/racing/stats/jockey/\d+/(?P<rider>.*?)<", field5_)
      StringReplace, data2, data2, % field5_, 
      StringSplit, namefield, field5_rider, "
      GuiControl, %guiId%:, %field3_hseNum%rider, %namefield1%
      }

;===================================================================================================================================

return

;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

alt & esc::
rerun:
Reload
return

99GuiClose:
e_xit:
FileRemoveDir, Jersey, 1
ExitApp
return

;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

RButton::Send,{Click,Right}
RButton & LButton::
;!LButton::

CoordMode, Mouse  ; Switch to screen/absolute coordinates.
MouseGetPos, EWD_MouseStartX, EWD_MouseStartY, EWD_MouseWin
WinGetPos, EWD_OriginalPosX, EWD_OriginalPosY,,, ahk_id %EWD_MouseWin%
WinGet, EWD_WinState, MinMax, ahk_id %EWD_MouseWin% 
if EWD_WinState = 0  ; Only if the window isn't maximized 
    SetTimer, EWD_WatchMouse, 10 ; Track the mouse as the user drags it.
return

EWD_WatchMouse:
GetKeyState, EWD_LButtonState, LButton, P
if EWD_LButtonState = U  ; Button has been released, so drag is complete.
{
    SetTimer, EWD_WatchMouse, off
    return
}
GetKeyState, EWD_EscapeState, Escape, P
if EWD_EscapeState = D  ; Escape has been pressed, so drag is Destroyled.
{
    SetTimer, EWD_WatchMouse, off
    WinMove, ahk_id %EWD_MouseWin%,, %EWD_OriginalPosX%, %EWD_OriginalPosY%
    return
}
; Otherwise, reposition the window to match the change in mouse coordinates
; caused by the user having dragged the mouse:
CoordMode, Mouse
MouseGetPos, EWD_MouseX, EWD_MouseY
WinGetPos, EWD_WinX, EWD_WinY,,, ahk_id %EWD_MouseWin%
SetWinDelay, -1   ; Makes the below move faster/smoother.
WinMove, ahk_id %EWD_MouseWin%,, EWD_WinX + EWD_MouseX - EWD_MouseStartX, EWD_WinY + EWD_MouseY - EWD_MouseStartY
EWD_MouseStartX := EWD_MouseX  ; Update for the next timer-call to this subroutine.
EWD_MouseStartY := EWD_MouseY
return

;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

URLDownloadToVar(url){
	obj:=ComObjCreate("WinHttp.WinHttpRequest.5.1"),obj.Open("GET",url),obj.Send()
	return obj.status=200?obj.ResponseText:""
}

;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
