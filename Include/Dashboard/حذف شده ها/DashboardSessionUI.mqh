#ifndef GOLD_DASHBOARD_SESSION_UI_MQH
#define GOLD_DASHBOARD_SESSION_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardSessionUI
{
public:

void Create()
{
   int x=COL1;
   int y=ROW3;

   CreateTitle("SESSION_TITLE",x,y,"SESSION");

   y+=22;

   CreateLabel("SESSION_L1",x,y,"Current");
   CreateValue("SESSION_V1",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L2",x,y,"Next");
   CreateValue("SESSION_V2",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L3",x,y,"London");
   CreateValue("SESSION_V3",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L4",x,y,"New York");
   CreateValue("SESSION_V4",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L5",x,y,"Tokyo");
   CreateValue("SESSION_V5",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L6",x,y,"Sydney");
   CreateValue("SESSION_V6",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L7",x,y,"Overlap");
   CreateValue("SESSION_V7",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L8",x,y,"Market");
   CreateValue("SESSION_V8",x+105,y,"---");

   y+=18;

   CreateLabel("SESSION_L9",x,y,"State");
   CreateValue("SESSION_V9",x+105,y,"---");
}

};

#endif