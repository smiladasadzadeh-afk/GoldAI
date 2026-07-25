#ifndef GOLD_SCORE_MQH
#define GOLD_SCORE_MQH

enum GoldMarketState
{
   GOLD_STATE_UNKNOWN = 0,
   GOLD_STATE_TREND,
   GOLD_STATE_RANGE,
   GOLD_STATE_EXPANSION,
   GOLD_STATE_REVERSAL,
   GOLD_STATE_MANIPULATION
};

struct GoldScore
{
   int Session;
   int Volatility;
   int ATR;
   int Trend;
   int trendScore;

   int Liquidity;
   int liquidityScore;

   int FVG;
   int OrderBlock;
   int FVDL;

   int News;
   int KillZone;

   int Manipulation;
   int Expansion;
   int EqualLevel;
   int Sequence;

   int Total;

   GoldMarketState state;

   string reason;
};

#endif