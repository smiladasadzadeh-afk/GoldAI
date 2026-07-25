#ifndef GOLD_ENTRY_ENGINE_MQH
#define GOLD_ENTRY_ENGINE_MQH


#include "Brain.mqh"
#include "Decision.mqh"



enum EntrySignal
{

ENTRY_NONE,
ENTRY_BUY,
ENTRY_SELL

};



class CEntryEngine
{


private:

CGoldBrain *Brain;



public:


CEntryEngine(
CGoldBrain &brain
)
{

Brain=&brain;

}




EntrySignal Check()
{


TradeDecision decision =
Brain.Decide();



if(decision==DECISION_BUY)
return ENTRY_BUY;



if(decision==DECISION_SELL)
return ENTRY_SELL;



return ENTRY_NONE;


}



};


#endif