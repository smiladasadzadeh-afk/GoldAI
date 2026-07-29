#ifndef GOLD_DASHBOARD_STATISTICS_ENGINE_MQH
#define GOLD_DASHBOARD_STATISTICS_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardStatisticsEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Statistics.SetTrades(ctx.Trades);

      DashboardData.Statistics.SetWins(ctx.Wins);

      DashboardData.Statistics.SetLosses(ctx.Losses);

      DashboardData.Statistics.SetWinRate(ctx.WinRate);

      DashboardData.Statistics.SetProfitFactor(ctx.ProfitFactor);

      DashboardData.Statistics.SetNetProfit(ctx.NetProfit);

      DashboardData.Statistics.SetDrawdown(ctx.StatisticsDrawdown);
   }
};

#endif