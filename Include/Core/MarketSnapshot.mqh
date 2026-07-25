#ifndef MARKET_SNAPSHOT_MQH
#define MARKET_SNAPSHOT_MQH

struct MarketSnapshot
{
   double Price;

   double ATR;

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

   int TotalScore;

   int Confidence;
};

#endif