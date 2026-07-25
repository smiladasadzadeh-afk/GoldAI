#ifndef GOLD_DASHBOARD_STRUCTURE_UI_MQH
#define GOLD_DASHBOARD_STRUCTURE_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardStructureUI
{
public:

void Create()
{
   int x=COL4;
   int y=ROW3;

   CreateTitle("STR_TITLE",x,y,"MARKET STRUCTURE");

   y+=22;

   CreateLabel("STR_L1",x,y,"Trend");
   CreateValue("STR_V1",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L2",x,y,"Swing");
   CreateValue("STR_V2",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L3",x,y,"Internal");
   CreateValue("STR_V3",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L4",x,y,"External");
   CreateValue("STR_V4",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L5",x,y,"Impulse");
   CreateValue("STR_V5",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L6",x,y,"Correction");
   CreateValue("STR_V6",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L7",x,y,"ATR State");
   CreateValue("STR_V7",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L8",x,y,"Volume");
   CreateValue("STR_V8",x+105,y,"---");

   y+=18;

   CreateLabel("STR_L9",x,y,"Strength");
   CreateValue("STR_V9",x+105,y,"---");
}

};

#endif