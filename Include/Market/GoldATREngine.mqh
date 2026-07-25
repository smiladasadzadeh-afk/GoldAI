#ifndef GOLD_ATR_ENGINE_MQH
#define GOLD_ATR_ENGINE_MQH

class CGoldATREngine
{
private:

   double m_history[100];
   int    m_index;
   bool   m_ready;

   int m_period;

public:

CGoldATREngine(int period=14)
{
   m_period=period;

   ArrayInitialize(m_history,0);

   m_index=0;

   m_ready=false;
}

void UpdateHistory()
{

double atr=Value();

m_history[m_index]=atr;

m_index++;

if(m_index>=100)
{
   m_index=0;
   m_ready=true;
}

}

double Value()
{
   static int handle = INVALID_HANDLE;

   if(handle==INVALID_HANDLE)
      handle=iATR(_Symbol,PERIOD_CURRENT,m_period);

   double buffer[];

   if(CopyBuffer(handle,0,0,1,buffer)<=0)
      return 0;

   return buffer[0];
}

int Score()
{
   double atr=Value();

   if(atr>=25)
      return 35;

   if(atr>=18)
      return 25;

   if(atr>=12)
      return 15;

   if(atr>=8)
      return 5;

   return -20;
}

double AverageATR()
{

int total=m_ready ? 100 : m_index;

if(total<=0)
return(Value());

double sum=0;

for(int i=0;i<total;i++)
sum+=m_history[i];

return(sum/total);

}



int ATRScore()
{

   UpdateHistory();

   int total = m_ready ? 100 : m_index;

   if(total<10)
      return 50;

   double minATR = m_history[0];
   double maxATR = m_history[0];

   for(int i=1;i<total;i++)
   {
      if(m_history[i]<minATR)
         minATR=m_history[i];

      if(m_history[i]>maxATR)
         maxATR=m_history[i];
   }

   double atr = Value();

   if(maxATR-minATR<0.00001)
      return 50;

   double score =
      ((atr-minATR)/(maxATR-minATR))*100.0;

   return(int)MathRound(score);

}

};

#endif