#ifndef GOLD_DASHBOARD_MEMORY_MQH
#define GOLD_DASHBOARD_MEMORY_MQH

class CDashboardMemory
{
private:

//=============================
// AGE
//=============================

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

//=============================
// COUNTERS
//=============================

int m_patternCount;

int m_fakeBreaks;

//=============================
// HEALTH
//=============================

int m_strength;

string m_quality;

bool m_ready;

public:

CDashboardMemory()
{
   m_bullBOSAge=999;
   m_bearBOSAge=999;

   m_bullCHoCHAge=999;
   m_bearCHoCHAge=999;

   m_buySweepAge=999;
   m_sellSweepAge=999;

   m_bullOBAge=999;
   m_bearOBAge=999;

   m_bullFVGAge=999;
   m_bearFVGAge=999;

   m_patternCount=0;

   m_fakeBreaks=0;

   m_strength=0;

   m_quality="UNKNOWN";

   m_ready=false;
}

//=============================
// SETTERS
//=============================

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

//=============================
// GETTERS
//=============================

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