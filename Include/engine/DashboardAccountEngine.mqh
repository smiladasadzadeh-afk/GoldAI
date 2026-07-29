#ifndef GOLD_DASHBOARD_ACCOUNT_ENGINE_MQH
#define GOLD_DASHBOARD_ACCOUNT_ENGINE_MQH

#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardAccountEngine
{
public:

   void Update()
   {
      double balance     = AccountInfoDouble(ACCOUNT_BALANCE);
      double equity      = AccountInfoDouble(ACCOUNT_EQUITY);
      double margin      = AccountInfoDouble(ACCOUNT_MARGIN);
      double freeMargin  = AccountInfoDouble(ACCOUNT_MARGIN_FREE);
      double marginLevel = AccountInfoDouble(ACCOUNT_MARGIN_LEVEL);
      double profit      = AccountInfoDouble(ACCOUNT_PROFIT);

      DashboardData.Account.SetBalance(balance);
      DashboardData.Account.SetEquity(equity);
      DashboardData.Account.SetMargin(margin);
      DashboardData.Account.SetFreeMargin(freeMargin);
      DashboardData.Account.SetMarginLevel(marginLevel);
      DashboardData.Account.SetProfit(profit);
      DashboardData.Account.SetFloating(profit);

      double dd=0.0;

      if(balance>0.0)
         dd=((balance-equity)/balance)*100.0;

      if(dd<0.0)
         dd=0.0;

      DashboardData.Account.SetDrawdown(dd);

      if(dd<5)
      {
         DashboardData.Account.SetHealth("EXCELLENT");
         DashboardData.Account.SetSafe(true);
      }
      else
      if(dd<10)
      {
         DashboardData.Account.SetHealth("GOOD");
         DashboardData.Account.SetSafe(true);
      }
      else
      if(dd<20)
      {
         DashboardData.Account.SetHealth("WARNING");
         DashboardData.Account.SetSafe(false);
      }
      else
      {
         DashboardData.Account.SetHealth("DANGER");
         DashboardData.Account.SetSafe(false);
      }

      DashboardData.Account.SetRisk(dd);

      double exposure=0;

      if(equity>0)
         exposure=(margin/equity)*100.0;

      DashboardData.Account.SetExposure(exposure);
   }
};

#endif