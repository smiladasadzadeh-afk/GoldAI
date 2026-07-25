#ifndef GOLD_DASHBOARD_DATA_MQH
#define GOLD_DASHBOARD_DATA_MQH

#include "DashboardAuto.mqh"
#include "DashboardAI.mqh"
#include "DashboardAccount.mqh"
#include "DashboardExecution.mqh"
#include "DashboardBroker.mqh"
#include "DashboardVPS.mqh"
#include "DashboardConfidence.mqh"
#include "DashboardMarket.mqh"
#include "DashboardTrade.mqh"
#include "DashboardMemory.mqh"
#include "DashboardStatistics.mqh"
#include "DashboardDNA.mqh"
#include "DashboardNews.mqh"

class CDashboardData
{

private:

int m_bullBOSAge;
int m_bearBOSAge;

int m_bullCHoCHAge;
int m_bearCHoCHAge;

int m_buySweepAge;
int m_sellSweepAge;

int m_bullOBAge;
int m_bearOBAge;

int m_bullFVGAge;
int m_bearFVGAge;

int m_patternCount;
int m_fakeBreaks;

int m_strength;

string m_quality;

bool m_ready;


public:

CDashboardAuto Auto;

CDashboardAI AI;

CDashboardAccount Account;

CDashboardExecution Execution;

CDashboardBroker Broker;

CDashboardVPS VPS;

CDashboardConfidence Confidence;

CDashboardMarket Market;

CDashboardTrade Trade;

CDashboardMemory Memory;

CDashboardStatistics Statistics;

CDashboardDNA DNA;

CDashboardNews News;

void SetBullBOSAge(int v){m_bullBOSAge=v;}
void SetBearBOSAge(int v){m_bearBOSAge=v;}

void SetBullCHoCHAge(int v){m_bullCHoCHAge=v;}
void SetBearCHoCHAge(int v){m_bearCHoCHAge=v;}

void SetBuySweepAge(int v){m_buySweepAge=v;}
void SetSellSweepAge(int v){m_sellSweepAge=v;}

void SetBullOBAge(int v){m_bullOBAge=v;}
void SetBearOBAge(int v){m_bearOBAge=v;}

void SetBullFVGAge(int v){m_bullFVGAge=v;}
void SetBearFVGAge(int v){m_bearFVGAge=v;}

void SetPatternCount(int v){m_patternCount=v;}
void SetFakeBreaks(int v){m_fakeBreaks=v;}

void SetStrength(int v){m_strength=v;}

void SetQuality(string v){m_quality=v;}

void SetReady(bool v){m_ready=v;}


int BullBOSAge(){return m_bullBOSAge;}
int BearBOSAge(){return m_bearBOSAge;}

int BullCHoCHAge(){return m_bullCHoCHAge;}
int BearCHoCHAge(){return m_bearCHoCHAge;}

int BuySweepAge(){return m_buySweepAge;}
int SellSweepAge(){return m_sellSweepAge;}

int BullOBAge(){return m_bullOBAge;}
int BearOBAge(){return m_bearOBAge;}

int BullFVGAge(){return m_bullFVGAge;}
int BearFVGAge(){return m_bearFVGAge;}

int PatternCount(){return m_patternCount;}
int FakeBreaks(){return m_fakeBreaks;}

int Strength(){return m_strength;}

string Quality(){return m_quality;}

bool Ready(){return m_ready;}




};

#endif