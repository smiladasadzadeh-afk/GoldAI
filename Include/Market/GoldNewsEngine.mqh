#ifndef GOLD_NEWS_ENGINE_MQH
#define GOLD_NEWS_ENGINE_MQH

class CGoldNewsEngine
{

private:

bool m_news;

public:

CGoldNewsEngine()
{
   m_news=false;
}

void SetHighImpact(bool value)
{
   m_news=value;
}

bool HighImpact()
{
   return m_news;
}

int Score()
{
   if(m_news)
      return -40;

   return 0;
}

string State()
{
   if(m_news)
      return "HIGH IMPACT";

   return "NORMAL";
}

};

#endif