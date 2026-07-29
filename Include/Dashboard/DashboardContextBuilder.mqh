#ifndef GOLD_DASHBOARD_CONTEXT_BUILDER_MQH
#define GOLD_DASHBOARD_CONTEXT_BUILDER_MQH

#include "DashboardContext.mqh"
#include "DashboardBrainRef.mqh"

#include "../Core/StatisticsEngine.mqh"
#include "../Market/MarketEngine.mqh"

#include "../Market/GoldMemoryEngine.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;


class CDashboardContextBuilder
{

private:

   CStatisticsEngine *m_statistics;


public:


   CDashboardContextBuilder()
   {
      m_statistics=NULL;
   }


   void SetStatisticsEngine(CStatisticsEngine &engine)
   {
      m_statistics=&engine;
   }



   void Build(CDashboardContext &ctx)
   {

      //----------------------------------
      // AI / BRAIN
      //----------------------------------

      ctx.Score = Brain.Score();


      switch(Brain.Decide())
      {

         case DECISION_BUY:
            ctx.Signal="BUY";
            break;


         case DECISION_SELL:
            ctx.Signal="SELL";
            break;


         default:
            ctx.Signal="WAIT";
            break;

      }



      ctx.Confidence =
      MathMin(MathAbs(ctx.Score),100);



      ctx.TradeAllowed =
      (ctx.Score>=50 || ctx.Score<=-50);



ctx.Reason = "-";

ctx.DNAScore =
DashboardData.DNA.Score();

ctx.DNAConfidence =
DashboardData.DNA.Confidence();

ctx.DNAState =
DashboardData.DNA.State();

ctx.DNAReason =
DashboardData.DNA.Reason();

      
      //----------------------------------
// MARKET STATE
//----------------------------------

ctx.Trend =
DashboardData.Market.Trend();

ctx.Session =
DashboardData.Market.Session();

ctx.Structure =
DashboardData.AI.Structure();

ctx.Volatility =
DashboardData.Market.Volatility();

ctx.KillZone =
DashboardData.Market.KillZone();

ctx.MarketState =
DashboardData.Market.State();




      //----------------------------------
      // ACCOUNT
      //----------------------------------

      ctx.Balance =
      AccountInfoDouble(ACCOUNT_BALANCE);


      ctx.Equity =
      AccountInfoDouble(ACCOUNT_EQUITY);


      ctx.Margin =
      AccountInfoDouble(ACCOUNT_MARGIN);


      ctx.FreeMargin =
      AccountInfoDouble(ACCOUNT_MARGIN_FREE);


      ctx.Profit =
      AccountInfoDouble(ACCOUNT_PROFIT);



      //----------------------------------
      // SYMBOL / MARKET
      //----------------------------------

      ctx.Bid =
      SymbolInfoDouble(_Symbol,SYMBOL_BID);


      ctx.Ask =
      SymbolInfoDouble(_Symbol,SYMBOL_ASK);


      ctx.Spread =
      (ctx.Ask-ctx.Bid)/_Point;



      ctx.Digits =
      (int)SymbolInfoInteger(_Symbol,SYMBOL_DIGITS);



      ctx.TickSize =
      SymbolInfoDouble(_Symbol,SYMBOL_TRADE_TICK_SIZE);


      ctx.TickValue =
      SymbolInfoDouble(_Symbol,SYMBOL_TRADE_TICK_VALUE);


      ctx.ContractSize =
      SymbolInfoDouble(_Symbol,SYMBOL_TRADE_CONTRACT_SIZE);



      //----------------------------------
      // STATISTICS
      //----------------------------------

      if(m_statistics!=NULL)
      {

         m_statistics.Update();


         ctx.Trades =
         m_statistics.TotalTrades();


         ctx.Wins =
         m_statistics.TotalWins();


         ctx.Losses =
         m_statistics.TotalLosses();


         ctx.WinRate =
         m_statistics.WinRate();


         ctx.ProfitFactor =
         m_statistics.ProfitFactor();


         ctx.NetProfit =
         m_statistics.NetProfit();


         ctx.StatisticsDrawdown =
         m_statistics.Drawdown();


      }



      //----------------------------------
      // TERMINAL
      //----------------------------------

      ctx.Company =
      AccountInfoString(ACCOUNT_COMPANY);


      ctx.Server =
      AccountInfoString(ACCOUNT_SERVER);


      ctx.Connected =
      TerminalInfoInteger(TERMINAL_CONNECTED);


      ctx.TradeAllowedTerminal =
      TerminalInfoInteger(TERMINAL_TRADE_ALLOWED);



   }


};


#endif