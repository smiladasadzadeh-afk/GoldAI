#ifndef GOLD_DASHBOARD_BROKER_UI_MQH
#define GOLD_DASHBOARD_BROKER_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardBrokerUI
{



public:

void Create()
{
int x = COL3;
int y = ROW2;

CreateTitle("BROKER_TITLE",x,y,"BROKER");

y+=22;

CreateLabel("BROKER_L1",x,y,"Broker");
CreateValue("BROKER_V1",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L2",x,y,"Server");
CreateValue("BROKER_V2",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L3",x,y,"Connection");
CreateValue("BROKER_V3",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L4",x,y,"Latency");
CreateValue("BROKER_V4",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L5",x,y,"Spread");
CreateValue("BROKER_V5",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L6",x,y,"Commission");
CreateValue("BROKER_V6",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L7",x,y,"Swap");
CreateValue("BROKER_V7",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L8",x,y,"Digits");
CreateValue("BROKER_V8",x+105,y,"---");

y+=18;

CreateLabel("BROKER_L9",x,y,"Status");
CreateValue("BROKER_V9",x+105,y,"---");
}

void Update()
{
   UpdateValue(
      "BROKER_V1",
      DashboardData.Broker.Company()
   );

   UpdateValue(
      "BROKER_V2",
      DashboardData.Broker.Server()
   );

   UpdateValue(
      "BROKER_V3",
      DashboardData.Broker.Connected() ? "ONLINE" : "OFFLINE"
   );

   UpdateValue(
      "BROKER_V4",
      DashboardData.Broker.TradeAllowed() ? "YES" : "NO"
   );

   UpdateValue(
      "BROKER_V5",
      DashboardData.Broker.MarketOpen() ? "OPEN" : "CLOSED"
   );

   UpdateValue(
      "BROKER_V6",
      IntegerToString(DashboardData.Broker.Digits())
   );

   UpdateValue(
      "BROKER_V7",
      DoubleToString(DashboardData.Broker.TickSize(),_Digits)
   );

   UpdateValue(
      "BROKER_V8",
      DoubleToString(DashboardData.Broker.TickValue(),2)
   );

   UpdateValue(
      "BROKER_V9",
      DoubleToString(DashboardData.Broker.ContractSize(),0)
   );
}


};

#endif
