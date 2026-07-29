#ifndef GOLD_DASHBOARD_PERFORMANCE_UI_MQH
#define GOLD_DASHBOARD_PERFORMANCE_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardPerformanceUI
{
public:

void Create()
{
   int x=COL2;
   int y=ROW4;

   CreateTitle("PERF_TITLE",x,y,"PERFORMANCE");

   y+=22;

   CreateLabel("PERF_L1",x,y,"Today");
   CreateValue("PERF_V1",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L2",x,y,"Week");
   CreateValue("PERF_V2",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L3",x,y,"Month");
   CreateValue("PERF_V3",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L4",x,y,"Win Rate");
   CreateValue("PERF_V4",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L5",x,y,"Profit");
   CreateValue("PERF_V5",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L6",x,y,"Loss");
   CreateValue("PERF_V6",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L7",x,y,"PF");
   CreateValue("PERF_V7",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L8",x,y,"Expectancy");
   CreateValue("PERF_V8",x+105,y,"---");

   y+=18;

   CreateLabel("PERF_L9",x,y,"Score");
   CreateValue("PERF_V9",x+105,y,"---");
}

};

#endif