#ifndef GOLD_DASHBOARD_CONFIDENCE_MQH
#define GOLD_DASHBOARD_CONFIDENCE_MQH

class CDashboardConfidence
{

private:

int m_confidence;

int m_signalStrength;

int m_entryQuality;

int m_marketQuality;

int m_tradeQuality;

int m_score;

string m_level;

string m_reason;

bool m_tradeAllowed;

public:

CDashboardConfidence()
{

Reset();

}

void Reset()
{

m_confidence=0;

m_signalStrength=0;

m_entryQuality=0;

m_marketQuality=0;

m_tradeQuality=0;

m_score=0;

m_level="NONE";

m_reason="";

m_tradeAllowed=false;

}

void SetConfidence(int value)
{

if(value<0)
value=0;

if(value>100)
value=100;

m_confidence=value;

}

void SetSignalStrength(int value)
{
m_signalStrength=value;
}

void SetEntryQuality(int value)
{
m_entryQuality=value;
}

void SetMarketQuality(int value)
{
m_marketQuality=value;
}

void SetTradeQuality(int value)
{
m_tradeQuality=value;
}

void SetScore(int value)
{
m_score=value;
}

void SetReason(string value)
{
m_reason=value;
}

void SetTradeAllowed(bool value)
{
m_tradeAllowed=value;
}

void UpdateLevel()
{

if(m_confidence<20)
m_level="VERY LOW";

else
if(m_confidence<40)
m_level="LOW";

else
if(m_confidence<60)
m_level="MEDIUM";

else
if(m_confidence<80)
m_level="HIGH";

else
if(m_confidence<95)
m_level="VERY HIGH";

else
m_level="EXTREME";

}

int Confidence()
{
return m_confidence;
}

int SignalStrength()
{
return m_signalStrength;
}

int EntryQuality()
{
return m_entryQuality;
}

int MarketQuality()
{
return m_marketQuality;
}

int TradeQuality()
{
return m_tradeQuality;
}

int Score()
{
return m_score;
}

string Level()
{
return m_level;
}

string Reason()
{
return m_reason;
}

bool TradeAllowed()
{
return m_tradeAllowed;
}

};

#endif