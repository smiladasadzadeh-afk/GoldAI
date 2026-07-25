#ifndef GOLD_DNA_ENGINE_MQH
#define GOLD_DNA_ENGINE_MQH

#include "GoldScore.mqh"

class CGoldDNAEngine
{
private:
   GoldScore Scores;
   int m_score;

   GoldMarketState m_state;

   string m_reason;
   int m_confidence;
   
   bool m_initialized;

   datetime m_lastUpdate;

public:

CGoldDNAEngine()
{
   Reset();

   m_confidence=0;

   m_initialized=false;

   m_lastUpdate=0;
}

   //---------------------------------------------------------

   void Reset()
   {
      ZeroMemory(Scores);
      m_score=0;

     

      m_state=GOLD_STATE_UNKNOWN;

      m_reason="NONE";
      
      m_initialized=false;

m_lastUpdate=0;
   }

   //---------------------------------------------------------

   void SetSessionScore(int value)
   {
      Scores.Session=value;
   }

   void SetVolatilityScore(int value)
   {
      Scores.Volatility=value;
   }
   
   void SetATRScore(int value)
{
   Scores.ATR=value;
}

void SetTrendScore(int value)
{
   Scores.Trend=value;
}
   
   void SetKillZoneScore(int value)
{
   Scores.KillZone=value;
}
void SetTrendQualityScore(int value)
{
   Scores.Trend=value;
}


void SetLiquidityQualityScore(int value)
{
   Scores.Liquidity=value;
}

void SetLiquidityScore(int value)
{
   Scores.liquidityScore=value;
}
   
   void SetOrderBlockQualityScore(int value)
{
   Scores.OrderBlock=value;
}

void SetFVGQualityScore(int value)
{
   Scores.FVG=value;
}

void SetFVDLScore(int value)
{
   Scores.FVDL=value;
}

void SetNewsScore(int value)
{
   Scores.News=value;
}

void SetManipulationScore(int value)
{
   Scores.Manipulation=value;
}

void SetExpansionScore(int value)
{
   Scores.Expansion=value;
}

void SetEqualLevelScore(int value)
{
   Scores.EqualLevel=value;
}

void SetSequenceScore(int value)
{
   Scores.Sequence=value;
}
   //---------------------------------------------------------

   void SetState(GoldMarketState state)
   {
     Scores.state=state;
   }

   void SetReason(string reason)
   {
      Scores.reason=reason;
   }

   //---------------------------------------------------------

   void Update()
   {
      datetime now=TimeCurrent();

if(now==m_lastUpdate)
   return;

m_lastUpdate=now;

m_initialized=true;
      
      m_score=0;

Scores.Total=0;

Scores.Total+=Scores.Session;

Scores.Total+=Scores.Volatility;

Scores.Total+=Scores.ATR;

Scores.Total+=Scores.KillZone;

Scores.Total+=Scores.Trend;

Scores.Total+=Scores.Liquidity;

Scores.Total+=Scores.OrderBlock;

Scores.Total+=Scores.FVG;

Scores.Total+=Scores.FVDL;

Scores.Total+=Scores.News;

Scores.Total+=Scores.Manipulation;

Scores.Total+=Scores.Expansion;

Scores.Total+=Scores.EqualLevel;

Scores.Total+=Scores.Sequence;

      m_score=Scores.Total;
   }

   //---------------------------------------------------------

   int Score()
   {
      return m_score;
   }
   
   int Confidence()
   {
   return m_confidence;
   }

   //---------------------------------------------------------

GoldMarketState State()
{
   return Scores.state;
}

   //---------------------------------------------------------

string Reason()
{
   return Scores.reason;
}

   //---------------------------------------------------------

string StateName()
{
   switch(Scores.state)
   {
      case GOLD_STATE_TREND:
         return "TREND";

      case GOLD_STATE_RANGE:
         return "RANGE";

      case GOLD_STATE_EXPANSION:
         return "EXPANSION";

      case GOLD_STATE_REVERSAL:
         return "REVERSAL";

      case GOLD_STATE_MANIPULATION:
         return "MANIPULATION";

      default:
         return "UNKNOWN";
   }
}
   bool Initialized()
{
   return m_initialized;
}

datetime LastUpdate()
{
   return m_lastUpdate;
}

};

#endif