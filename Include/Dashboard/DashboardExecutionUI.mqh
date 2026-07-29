#ifndef GOLD_DASHBOARD_EXECUTION_UI_MQH
#define GOLD_DASHBOARD_EXECUTION_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardExecutionUI
{
public:

void Create()
{
int x = COL2;
int y = ROW2;

CreateTitle("EXEC_TITLE",x,y,"EXECUTION");

y+=22;

CreateLabel("EXEC_L1",x,y,"Spread");
CreateValue("EXEC_V1",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L2",x,y,"Avg Spread");
CreateValue("EXEC_V2",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L3",x,y,"Slippage");
CreateValue("EXEC_V3",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L4",x,y,"Avg Slip");
CreateValue("EXEC_V4",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L5",x,y,"Execution");
CreateValue("EXEC_V5",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L6",x,y,"Speed");
CreateValue("EXEC_V6",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L7",x,y,"Ping");
CreateValue("EXEC_V7",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L8",x,y,"Requotes");
CreateValue("EXEC_V8",x+105,y,"---");

y+=18;

CreateLabel("EXEC_L9",x,y,"Fill");
CreateValue("EXEC_V9",x+105,y,"---");
}


void Update()
{
   UpdateValue(
      "EXEC_V1",
      DashboardData.Execution.ExecutionState()
   );

   UpdateValue(
      "EXEC_V2",
      DoubleToString(
         DashboardData.Execution.Spread(),
         1
      )
   );

   UpdateValue(
      "EXEC_V3",
      DashboardData.Execution.FillQuality()
   );

   UpdateValue(
      "EXEC_V4",
      IntegerToString(
         (int)DashboardData.Execution.Slippage()
      )
   );

   UpdateValue(
      "EXEC_V5",
      IntegerToString(
         (int)DashboardData.Execution.Latency()
      )+" ms"
   );

   UpdateValue(
      "EXEC_V6",
      DashboardData.Execution.ServerConnected()
      ?
      "ONLINE"
      :
      "OFFLINE"
   );

   UpdateValue(
      "EXEC_V7",
      DashboardData.Execution.TradeAllowed()
      ?
      "YES"
      :
      "NO"
   );

   UpdateValue(
      "EXEC_V8",
      DashboardData.Execution.MarketOpen()
      ?
      "OPEN"
      :
      "CLOSED"
   );

   UpdateValue(
      "EXEC_V9",
      DashboardData.Execution.SymbolReady()
      ?
      "READY"
      :
      "ERROR"
   );
}

};

#endif
