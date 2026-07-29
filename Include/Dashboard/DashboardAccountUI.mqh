#ifndef GOLD_DASHBOARD_ACCOUNT_UI_MQH
#define GOLD_DASHBOARD_ACCOUNT_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;


class CDashboardAccountUI
{
public:

void Create()
{

int x = COL4;
int y = ROW2;

CreateTitle(
"ACC_TITLE",
x,
y,
"ACCOUNT"
);

y+=22;

CreateLabel("ACC_L1",x,y,"Balance");
CreateValue("ACC_V1",x+105,y,"---");

y+=18;

CreateLabel("ACC_L2",x,y,"Equity");
CreateValue("ACC_V2",x+105,y,"---");

y+=18;

CreateLabel("ACC_L3",x,y,"Free Margin");
CreateValue("ACC_V3",x+105,y,"---");

y+=18;

CreateLabel("ACC_L4",x,y,"Margin");
CreateValue("ACC_V4",x+105,y,"---");

y+=18;

CreateLabel("ACC_L5",x,y,"Floating");
CreateValue("ACC_V5",x+105,y,"---");

y+=18;

CreateLabel("ACC_L6",x,y,"Daily P/L");
CreateValue("ACC_V6",x+105,y,"---");

y+=18;

CreateLabel("ACC_L7",x,y,"Leverage");
CreateValue("ACC_V7",x+105,y,"---");

y+=18;

CreateLabel("ACC_L8",x,y,"Account");
CreateValue("ACC_V8",x+105,y,"---");

y+=18;

CreateLabel("ACC_L9",x,y,"Health");
CreateValue("ACC_V9",x+105,y,"---");

}

void Update()
{
   UpdateValue("ACC_V1",
      DoubleToString(DashboardData.Account.Balance(),2));

   UpdateValue("ACC_V2",
      DoubleToString(DashboardData.Account.Equity(),2));

   UpdateValue("ACC_V3",
      DoubleToString(DashboardData.Account.FreeMargin(),2));

   UpdateValue("ACC_V4",
      DoubleToString(DashboardData.Account.Margin(),2));

   UpdateValue("ACC_V5",
      DoubleToString(DashboardData.Account.Floating(),2));

   UpdateValue("ACC_V6",
      DoubleToString(DashboardData.Account.Daily(),2));

   UpdateValue("ACC_V7",
      DoubleToString(AccountInfoInteger(ACCOUNT_LEVERAGE),0));

   UpdateValue("ACC_V8",
      AccountInfoString(ACCOUNT_NAME));

   UpdateValue("ACC_V9",
      DashboardData.Account.Health());
}



};

#endif
