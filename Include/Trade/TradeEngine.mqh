#ifndef GOLD_TRADE_ENGINE_MQH
#define GOLD_TRADE_ENGINE_MQH


#include <Trade/Trade.mqh>

#include "../Core/EntryEngine.mqh"
#include "../Risk/RiskManager.mqh"
#include "../Risk/StopLossEngine.mqh"



class CTradeEngine
{


private:

CTrade Trade;

CEntryEngine *EntryEngine;

CRiskManager *RiskManager;

CStopLossEngine *StopLoss;



public:


CTradeEngine(
CEntryEngine &entry,
CRiskManager &risk,
CStopLossEngine &sl
)
{

EntryEngine=&entry;
RiskManager=&risk;
StopLoss=&sl;

}



void Execute()
{


EntrySignal signal =
EntryEngine.Check();


double lot =
RiskManager.GetLot(0.25);



if(signal==ENTRY_BUY)
{


double price =
SymbolInfoDouble(
_Symbol,
SYMBOL_ASK
);


double sl =
StopLoss.BuySL();


double tp =
StopLoss.BuyTP(price,sl);



if(signal==ENTRY_BUY)
{
   double price =
   SymbolInfoDouble(
      _Symbol,
      SYMBOL_ASK
   );

   double sl =
   StopLoss.BuySL();

   double tp =
   StopLoss.BuyTP(price,sl);

   if(!Trade.Buy(
      lot,
      _Symbol,
      price,
      sl,
      tp
   ))
   {
      Print("BUY FAILED : ",Trade.ResultRetcodeDescription());
   }
}




}



if(signal==ENTRY_SELL)
{


double price =
SymbolInfoDouble(
_Symbol,
SYMBOL_BID
);


double sl =
StopLoss.SellSL();


double tp =
StopLoss.SellTP(price,sl);



if(signal==ENTRY_SELL)
{
   double price =
   SymbolInfoDouble(
      _Symbol,
      SYMBOL_BID
   );

   double sl =
   StopLoss.SellSL();

   double tp =
   StopLoss.SellTP(price,sl);

   if(!Trade.Sell(
      lot,
      _Symbol,
      price,
      sl,
      tp
   ))
   {
      Print("SELL FAILED : ",Trade.ResultRetcodeDescription());
   }
}

}



}



};


#endif