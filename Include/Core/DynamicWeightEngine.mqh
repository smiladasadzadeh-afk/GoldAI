#ifndef GOLD_DYNAMIC_WEIGHT_ENGINE_MQH
#define GOLD_DYNAMIC_WEIGHT_ENGINE_MQH

class CDynamicWeightEngine
{

public:

double SessionWeight(int score)
{

   if(score>=20)
      return 1.30;

   return 1.00;

}

double TrendWeight(int score)
{

   if(score>=40)
      return 1.50;

   if(score>=20)
      return 1.20;

   return 1.00;

}

double LiquidityWeight(int score)
{

   if(score>=30)
      return 1.40;

   return 1.00;

}

double FVGWeight(int score)
{

   if(score>=20)
      return 1.25;

   return 1.00;

}

double OrderBlockWeight(int score)
{

   if(score>=25)
      return 1.35;

   return 1.00;

}

double SequenceWeight(int score)
{

   if(score>=50)
      return 1.70;

   return 1.00;

}

};
#endif