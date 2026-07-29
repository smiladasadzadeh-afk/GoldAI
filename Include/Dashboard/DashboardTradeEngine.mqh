#ifndef GOLD_DASHBOARD_TRADE_ENGINE_MQH
#define GOLD_DASHBOARD_TRADE_ENGINE_MQH

#include "DashboardData.mqh"
#include "DashboardContext.mqh"

extern CDashboardData DashboardData;

class CDashboardTradeEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Trade.SetPositions(ctx.Positions);

      DashboardData.Trade.SetBuyPositions(ctx.BuyPositions);

      DashboardData.Trade.SetSellPositions(ctx.SellPositions);

      DashboardData.Trade.SetLot(ctx.Lot);

      DashboardData.Trade.SetSL(ctx.SL);

      DashboardData.Trade.SetTP(ctx.TP);

      DashboardData.Trade.SetFloating(ctx.FloatingProfit);

      DashboardData.Trade.SetDaily(ctx.DailyProfit);

      DashboardData.Trade.SetDailyLoss(ctx.DailyLoss);

      DashboardData.Trade.SetDrawdown(ctx.Drawdown);

      DashboardData.Trade.SetWinRate(ctx.WinRate);

      DashboardData.Trade.SetProfitFactor(ctx.ProfitFactor);

      DashboardData.Trade.SetSignal(ctx.Signal);
   }
};

#endif