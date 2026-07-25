#ifndef GOLD_DASHBOARD_PANEL_MQH
#define GOLD_DASHBOARD_PANEL_MQH

#include "DashboardLayout.mqh"
#include "DashboardTheme.mqh"
#include "DashboardWidgets.mqh"

class CDashboardPanel
{
public:

void Create()
{

//=========================
// MAIN PANEL
//=========================

CreateRectangle(
   "GD_BG",
   5,
   20,
   750,
   720,
   C'22,22,22'      // Dark Background
);

CreateRectangle("GD_BORDER_TOP",5,20,750,2,clrGold);
CreateRectangle("GD_BORDER_BOTTOM",5,738,750,2,clrGold);
CreateRectangle("GD_BORDER_LEFT",5,20,2,720,clrGold);
CreateRectangle("GD_BORDER_RIGHT",753,20,2,720,clrGold);


//=========================
// HEADER
//=========================

CreateRectangle(
"GD_HEADER",
5,
20,
365,
40,
CLR_PANEL
);

CreateRectangle(
"GD_LINE_TOP",
5,
20,
750,
2,
clrGold
);

CreateLabel(
"GD_TITLE",
18,
30,
"GOLD AI PRO 3.0",
clrGold,
14
);

CreateLabel(
"GD_VER",
285,
31,
"BUILD 3.0",
clrSilver,
9
);

//=========================
// AI SIGNAL
//=========================

CreateRectangle(
"GD_SIGNAL",
15,
68,
340,
28,
C'45,45,45'
);

CreateLabel(
"GD_SIGNAL_TEXT",
25,
75,
"AI SIGNAL : WAIT",
clrOrange,
11
);

CreateLabel(
"GD_STATE",
250,
75,
"SCANNING...",
clrDeepSkyBlue,
10
);

CreateLabel(
"GD_CLOCK",
250,
92,
"--:--:--",
clrWhite,
9
);

//=========================
// SCORE SECTION
//=========================

CreateLabel(
"GD_SEC_SCORE",
18,
103,
"AI ANALYSIS",
clrSilver,
9
);

CreateRectangle("GD_SEC1",15,118,340,2,C'70,70,70');

//=========================
// STATUS SECTION
//=========================

CreateLabel(
"GD_SEC_STATUS",
18,
190,
"MARKET STRUCTURE",
clrSilver,
9
);

CreateRectangle("GD_SEC2",15,118,340,2,C'70,70,70');

//=========================
// INFO SECTION
//=========================

CreateLabel(
"GD_SEC_INFO",
18,
380,
"MARKET INFORMATION",
clrSilver,
9
);

CreateRectangle("GD_SEC3",15,118,340,2,C'70,70,70');

//=========================
// FOOTER
//=========================

CreateRectangle(
"GD_BOTTOM",
5,
738,
750,
2,
clrGold
);

}


void SetSignal(string signal)
{

color clr=clrOrange;

if(signal=="BUY")
clr=clrLime;

else if(signal=="SELL")
clr=clrTomato;

ObjectSetString(
0,
"GD_SIGNAL_TEXT",
OBJPROP_TEXT,
"AI SIGNAL : "+signal
);

ObjectSetInteger(
0,
"GD_SIGNAL_TEXT",
OBJPROP_COLOR,
clr
);

}

void SetState(string state,color clr)
{

ObjectSetString(
0,
"GD_STATE",
OBJPROP_TEXT,
state
);

ObjectSetInteger(
0,
"GD_STATE",
OBJPROP_COLOR,
clr
);

}

void SetClock()
{

datetime t=TimeCurrent();

string txt=TimeToString(
t,
TIME_SECONDS
);

ObjectSetString(
0,
"GD_CLOCK",
OBJPROP_TEXT,
txt
);

}
private:

void CreateRectangle(
string name,
int x,
int y,
int w,
int h,
color clr
)
{
   ObjectDelete(0,name);

   ObjectCreate(
      0,
      name,
      OBJ_RECTANGLE_LABEL,
      0,
      0,
      0
   );

   ObjectSetInteger(0,name,OBJPROP_XDISTANCE,x);
   ObjectSetInteger(0,name,OBJPROP_YDISTANCE,y);
   ObjectSetInteger(0,name,OBJPROP_XSIZE,w);
   ObjectSetInteger(0,name,OBJPROP_YSIZE,h);

   ObjectSetInteger(0,name,OBJPROP_BGCOLOR,clr);
   ObjectSetInteger(0,name,OBJPROP_BORDER_COLOR,CLR_BORDER);
   ObjectSetInteger(0,name,OBJPROP_BACK,false);
   ObjectSetInteger(0,name,OBJPROP_SELECTABLE,false);
}

void CreateLabel(
string name,
int x,
int y,
string text,
color clr,
int size
)
{
   ObjectDelete(0,name);

   ObjectCreate(
      0,
      name,
      OBJ_LABEL,
      0,
      0,
      0
   );

   ObjectSetInteger(0,name,OBJPROP_XDISTANCE,x);
   ObjectSetInteger(0,name,OBJPROP_YDISTANCE,y);
   ObjectSetInteger(0,name,OBJPROP_COLOR,clr);
   ObjectSetInteger(0,name,OBJPROP_FONTSIZE,size);

   ObjectSetString(
      0,
      name,
      OBJPROP_FONT,
      "Segoe UI Semibold"
   );

   ObjectSetString(
      0,
      name,
      OBJPROP_TEXT,
      text
   );

   ObjectSetInteger(0,name,OBJPROP_SELECTABLE,false);
}



};

#endif