#ifndef GOLD_DASHBOARD_AUTO_ENGINE_MQH
#define GOLD_DASHBOARD_AUTO_ENGINE_MQH

#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardAutoEngine
{
public:

   void Update()
   {
      bool trading = TerminalInfoInteger(TERMINAL_TRADE_ALLOWED);

      DashboardData.Auto.SetTrading(trading);
      DashboardData.Auto.SetPermission(trading);
      DashboardData.Auto.SetSession(true);
      DashboardData.Auto.SetFilters(true);
      DashboardData.Auto.SetNews(true);

      if(!trading)
         DashboardData.Auto.SetStatus("BLOCKED");
      else
         DashboardData.Auto.SetStatus("SCANNING");
   }

};

#endif