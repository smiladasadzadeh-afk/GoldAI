#ifndef GOLD_CONFIDENCE_ENGINE_MQH
#define GOLD_CONFIDENCE_ENGINE_MQH

class CConfidenceEngine
{

public:

int Calculate(int score)
{
   int confidence = MathAbs(score);

   if(confidence > 100)
      confidence = 100;

   return confidence;
}

};

#endif