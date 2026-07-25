#ifndef MARKET_CONTEXT_MQH
#define MARKET_CONTEXT_MQH

struct MarketContext
{
   
int SessionScore;
int VolatilityScore;
int ATRScore;
int KillZoneScore;

int TrendScore;
int LiquidityScore;
int OrderBlockScore;
int FVGScore;
int FVDLScore;

int ManipulationScore;
int ExpansionScore;
int NewsScore;
int EqualLevelScore;
int SequenceScore;
   

   
   double Price;

   double Open;

   double High;

   double Low;

   double Close;

   double ATR;

   datetime Time;

   bool BOSBull;

   bool BOSBear;

   bool CHoCHBull;

   bool CHoCHBear;

   bool FVGBull;

   bool FVGBear;

   bool OBBull;

   bool OBBear;

   bool BuySweep;

   bool SellSweep;
};

#endif