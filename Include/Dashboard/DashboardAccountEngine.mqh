#ifndef GOLD_DASHBOARD_ACCOUNT_ENGINE_MQH
#define GOLD_DASHBOARD_ACCOUNT_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardAccountEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Account.SetBalance(ctx.Balance);

      DashboardData.Account.SetEquity(ctx.Equity);

      DashboardData.Account.SetMargin(ctx.Margin);

      DashboardData.Account.SetFreeMargin(ctx.FreeMargin);

      DashboardData.Account.SetProfit(ctx.Profit);

      DashboardData.Account.SetDrawdown(ctx.Drawdown);

      //DashboardData.Account.SetDailyProfit(ctx.DailyProfit);
   }

};

#endif