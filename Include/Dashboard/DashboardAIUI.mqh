#ifndef GOLD_DASHBOARD_AI_UI_MQH
#define GOLD_DASHBOARD_AI_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardAIUI
{
public:

void Create()
{
   int x = COL1;
   int y = ROW1;



   CreateTitle("AI_TITLE",x,y,"AI ENGINE");
   
   
   
   y+=26;

CreateLabel("AI_TIME_L",x,y,"Server Time");
CreateValue("AI_TIME_V",x+105,y,"--:--:--");

y+=18;

CreateLabel("AI_STATE_L",x,y,"State");
CreateValue("AI_STATE_V",x+105,y,"SCANNING");




   y+=22;
   
CreateLabel("AI_L1",x,y,"Signal");
CreateValue("AI_V1",x+105,y,"---");

y+=18;

CreateLabel("AI_L3",x,y,"Score");
CreateValue("AI_V3",x+105,y,"0");

y+=18;

CreateLabel("AI_L4",x,y,"Confidence");
CreateValue("AI_V4",x+105,y,"0%");


   y+=18;

   CreateLabel("AI_L3",x,y,"Score");
   CreateValue("AI_V3",x+105,y,"0");

   y+=18;

   CreateLabel("AI_L4",x,y,"Confidence");
   CreateValue("AI_V4",x+105,y,"0%");

   y+=18;

   CreateLabel("AI_L5",x,y,"Trend");
   CreateValue("AI_V5",x+105,y,"---");

   y+=18;

   CreateLabel("AI_L6",x,y,"Session");
   CreateValue("AI_V6",x+105,y,"---");

   y+=18;

   CreateLabel("AI_L7",x,y,"Structure");
   CreateValue("AI_V7",x+105,y,"---");

   y+=18;

   CreateLabel("AI_L8",x,y,"Reason");
   CreateValue("AI_V8",x+105,y,"---");
}


void Update()
{

ObjectSetString(
0,
"AI_TIME_V",
OBJPROP_TEXT,
TimeToString(TimeCurrent(),TIME_SECONDS)
);

ObjectSetString(
0,
"AI_STATE_V",
OBJPROP_TEXT,
DashboardData.AI.State()
);

   UpdateValue(
      "AI_V1",
      DashboardData.AI.Signal()
   );

   UpdateValue(
      "AI_V2",
      DashboardData.AI.State()
   );

   UpdateValue(
      "AI_V3",
      IntegerToString(
         DashboardData.AI.Score()
      )
   );

   UpdateValue(
      "AI_V4",
      IntegerToString(
         DashboardData.AI.Confidence()
      )+"%"
   );

   UpdateValue(
      "AI_V5",
      DashboardData.AI.Trend()
   );

   UpdateValue(
      "AI_V6",
      DashboardData.AI.Session()
   );

   UpdateValue(
      "AI_V7",
      DashboardData.AI.Structure()
   );

   UpdateValue(
      "AI_V8",
      DashboardData.AI.Reason()
   );
}

};

#endif