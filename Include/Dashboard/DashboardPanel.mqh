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
   780,
   C'22,22,22'      // Dark Background
);






//=========================
// AI SIGNAL
//=========================

//CreateRectangle(
//   "GD_FRAME",
//   10,
//   25,
//   740,
//   775,
//   C'28,28,28'
//);
//
//ObjectSetInteger(0,"GD_FRAME",OBJPROP_BORDER_COLOR,C'70,70,70');

//=========================
// SCORE SECTION
//=========================



//=========================
// FOOTER
//=========================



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
