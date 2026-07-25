#ifndef GOLD_DASHBOARD_AI_MQH
#define GOLD_DASHBOARD_AI_MQH

class CDashboardAI
{
private:

int    m_score;
int    m_confidence;

string m_signal;
string m_state;

string m_trend;
string m_session;

string m_structure;
string m_reason;

public:

CDashboardAI()
{
   Reset();
}

void Reset()
{
   m_score=0;
   m_confidence=0;

   m_signal="WAIT";
   m_state="IDLE";

   m_trend="UNKNOWN";
   m_session="UNKNOWN";

   m_structure="-";
   m_reason="-";
}

void SetScore(int v){m_score=v;}
void SetConfidence(int v){m_confidence=v;}

void SetSignal(string v){m_signal=v;}
void SetState(string v){m_state=v;}

void SetTrend(string v){m_trend=v;}
void SetSession(string v){m_session=v;}

void SetStructure(string v){m_structure=v;}
void SetReason(string v){m_reason=v;}

int Score(){return m_score;}
int Confidence(){return m_confidence;}

string Signal(){return m_signal;}
string State(){return m_state;}

string Trend(){return m_trend;}
string Session(){return m_session;}

string Structure(){return m_structure;}
string Reason(){return m_reason;}

};

#endif