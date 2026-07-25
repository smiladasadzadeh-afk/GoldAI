#ifndef GOLD_DASHBOARD_DNA_MQH
#define GOLD_DASHBOARD_DNA_MQH

class CDashboardDNA
{

private:

int m_session;
int m_volatility;
int m_atr;
int m_killzone;
int m_trend;
int m_liquidity;
int m_ob;
int m_fvg;
int m_sequence;
int m_news;
int m_total;

int    m_score;
int    m_confidence;
string m_state;
string m_reason;

public:

void SetSession(int v){m_session=v;}
void SetVolatility(int v){m_volatility=v;}
void SetATR(int v){m_atr=v;}
void SetKillZone(int v){m_killzone=v;}
void SetTrend(int v){m_trend=v;}
void SetLiquidity(int v){m_liquidity=v;}
void SetOB(int v){m_ob=v;}
void SetFVG(int v){m_fvg=v;}
void SetSequence(int v){m_sequence=v;}
void SetNews(int v){m_news=v;}
void SetTotal(int v){m_total=v;}
void SetScore(int v){m_score=v;}

void SetConfidence(int v){m_confidence=v;}

void SetState(string s){m_state=s;}

void SetReason(string s){m_reason=s;}


int Session(){return m_session;}
int Volatility(){return m_volatility;}
int ATR(){return m_atr;}
int KillZone(){return m_killzone;}
int Trend(){return m_trend;}
int Liquidity(){return m_liquidity;}
int OB(){return m_ob;}
int FVG(){return m_fvg;}
int Sequence(){return m_sequence;}
int News(){return m_news;}
int Total(){return m_total;}

int Score(){return m_score;}

int Confidence(){return m_confidence;}

string State(){return m_state;}

string Reason(){return m_reason;}

};

#endif