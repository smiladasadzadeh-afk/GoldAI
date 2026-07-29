#ifndef GOLD_DASHBOARD_NEWS_UI_MQH
#define GOLD_DASHBOARD_NEWS_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardNewsUI
{
public:

void Create()
{
   int x=COL2;
   int y=ROW3;

   CreateTitle("NEWS_TITLE",x,y,"NEWS");

   y+=22;

   CreateLabel("NEWS_L1",x,y,"High Impact");
   CreateValue("NEWS_V1",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L2",x,y,"Medium");
   CreateValue("NEWS_V2",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L3",x,y,"Low");
   CreateValue("NEWS_V3",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L4",x,y,"Next News");
   CreateValue("NEWS_V4",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L5",x,y,"Countdown");
   CreateValue("NEWS_V5",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L6",x,y,"Filter");
   CreateValue("NEWS_V6",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L7",x,y,"Trading");
   CreateValue("NEWS_V7",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L8",x,y,"Block");
   CreateValue("NEWS_V8",x+105,y,"---");

   y+=18;

   CreateLabel("NEWS_L9",x,y,"Status");
   CreateValue("NEWS_V9",x+105,y,"---");
}

};

#endif