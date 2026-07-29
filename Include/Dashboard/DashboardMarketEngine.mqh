#ifndef GOLD_DASHBOARD_MARKET_ENGINE_MQH
#define GOLD_DASHBOARD_MARKET_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardMarketEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Market.SetBid(ctx.Bid);

      DashboardData.Market.SetAsk(ctx.Ask);

      DashboardData.Market.SetSpread(ctx.Spread);

      DashboardData.Market.SetATR(ctx.ATR);

      DashboardData.Market.SetTrend(ctx.Trend);

      DashboardData.Market.SetSession(ctx.Session);

      DashboardData.Market.SetKillZone(ctx.KillZone);

      DashboardData.Market.SetVolatility(ctx.Volatility);

      DashboardData.Market.SetState(ctx.MarketState);
   }

};

#endif