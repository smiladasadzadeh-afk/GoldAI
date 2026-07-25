#ifndef GOLD_MEMORY_ENGINE_MQH
#define GOLD_MEMORY_ENGINE_MQH

//====================================================
// Memory Node
//====================================================

struct MemoryNode
{
   int      Bar;
   datetime Time;
   double   Price;
   bool     Valid;

   void Reset()
   {
      Bar   = -1;
      Time  = 0;
      Price = 0.0;
      Valid = false;
   }
};

//====================================================
// Memory Quality
//====================================================

enum MemoryQuality
{
   MEMORY_EMPTY=0,
   MEMORY_WEAK,
   MEMORY_NORMAL,
   MEMORY_GOOD,
   MEMORY_EXCELLENT
};

//====================================================
// Gold Memory Engine
//====================================================

class CGoldMemoryEngine
{
private:

//----------------------------------------------------
// Structure
//----------------------------------------------------

MemoryNode BullBOS;
MemoryNode BearBOS;

MemoryNode BullCHoCH;
MemoryNode BearCHoCH;

//----------------------------------------------------
// Liquidity
//----------------------------------------------------

MemoryNode BuySweep;
MemoryNode SellSweep;

//----------------------------------------------------
// OrderBlock
//----------------------------------------------------

MemoryNode BullOB;
MemoryNode BearOB;

//----------------------------------------------------
// Fair Value Gap
//----------------------------------------------------

MemoryNode BullFVG;
MemoryNode BearFVG;

//----------------------------------------------------
// Counters
//----------------------------------------------------

int BOSCounter;
int CHoCHCounter;
int SweepCounter;
int OBCounter;
int FVGCounter;

int PatternCounter;

int FakeBreakCounter;

//----------------------------------------------------
// Status
//----------------------------------------------------

int m_strength;

MemoryQuality m_quality;

bool m_ready;

datetime m_lastUpdate;

//----------------------------------------------------
// Internal
//----------------------------------------------------

int CurrentBar()
{
   int bars=Bars(_Symbol,_Period);

   if(bars<=0)
      return 0;

   return bars-1;
}

//----------------------------------------------------

int CalcAge(const MemoryNode &node)
{
   if(!node.Valid)
      return 999;

   return CurrentBar()-node.Bar;
}

//----------------------------------------------------

void ResetNode(MemoryNode &node)
{
   node.Reset();
}

public:

//====================================================

CGoldMemoryEngine()
{
   Reset();
}

//====================================================

void Reset()
{
   ResetNode(BullBOS);
   ResetNode(BearBOS);

   ResetNode(BullCHoCH);
   ResetNode(BearCHoCH);

   ResetNode(BuySweep);
   ResetNode(SellSweep);

   ResetNode(BullOB);
   ResetNode(BearOB);

   ResetNode(BullFVG);
   ResetNode(BearFVG);

   BOSCounter=0;
   CHoCHCounter=0;
   SweepCounter=0;
   OBCounter=0;
   FVGCounter=0;

   PatternCounter=0;

   FakeBreakCounter=0;

   m_strength=0;

   m_quality=MEMORY_EMPTY;

   m_ready=false;

   m_lastUpdate=0;
}

//====================================================
// SAVE FUNCTIONS
//====================================================

private:

void SaveNode(MemoryNode &node,double price)
{
   node.Bar   = CurrentBar();
   node.Time  = TimeCurrent();
   node.Price = price;
   node.Valid = true;

   PatternCounter++;
}

//====================================================

public:

void SaveBullBOS(double price)
{
   SaveNode(BullBOS,price);
   BOSCounter++;
}

void SaveBearBOS(double price)
{
   SaveNode(BearBOS,price);
   BOSCounter++;
}

//----------------------------------------------------

void SaveBullCHoCH(double price)
{
   SaveNode(BullCHoCH,price);
   CHoCHCounter++;
}

void SaveBearCHoCH(double price)
{
   SaveNode(BearCHoCH,price);
   CHoCHCounter++;
}

//----------------------------------------------------

void SaveBuySweep(double price)
{
   SaveNode(BuySweep,price);
   SweepCounter++;
}

void SaveSellSweep(double price)
{
   SaveNode(SellSweep,price);
   SweepCounter++;
}

//----------------------------------------------------

void SaveBullOB(double price)
{
   SaveNode(BullOB,price);
   OBCounter++;
}

void SaveBearOB(double price)
{
   SaveNode(BearOB,price);
   OBCounter++;
}

//----------------------------------------------------

void SaveBullFVG(double price)
{
   SaveNode(BullFVG,price);
   FVGCounter++;
}

void SaveBearFVG(double price)
{
   SaveNode(BearFVG,price);
   FVGCounter++;
}

//====================================================

void AddFakeBreak()
{
   FakeBreakCounter++;
}

//====================================================

void ClearBullBOS()
{
   ResetNode(BullBOS);
}

void ClearBearBOS()
{
   ResetNode(BearBOS);
}

void ClearBullCHoCH()
{
   ResetNode(BullCHoCH);
}

void ClearBearCHoCH()
{
   ResetNode(BearCHoCH);
}

void ClearBuySweep()
{
   ResetNode(BuySweep);
}

void ClearSellSweep()
{
   ResetNode(SellSweep);
}

void ClearBullOB()
{
   ResetNode(BullOB);
}

void ClearBearOB()
{
   ResetNode(BearOB);
}

void ClearBullFVG()
{
   ResetNode(BullFVG);
}

void ClearBearFVG()
{
   ResetNode(BearFVG);
}


//====================================================
// AGE FUNCTIONS
//====================================================

int BullBOSAge()      { return CalcAge(BullBOS);      }
int BearBOSAge()      { return CalcAge(BearBOS);      }

int BullCHoCHAge()    { return CalcAge(BullCHoCH);    }
int BearCHoCHAge()    { return CalcAge(BearCHoCH);    }

int BuySweepAge()     { return CalcAge(BuySweep);     }
int SellSweepAge()    { return CalcAge(SellSweep);    }

int BullOBAge()       { return CalcAge(BullOB);       }
int BearOBAge()       { return CalcAge(BearOB);       }

int BullFVGAge()      { return CalcAge(BullFVG);      }
int BearFVGAge()      { return CalcAge(BearFVG);      }

//====================================================
// INTERNAL SCORE
//====================================================

private:

int ScoreAge(int age)
{
   if(age>=999)
      return 0;

   if(age<=5)
      return 10;

   if(age<=10)
      return 8;

   if(age<=20)
      return 6;

   if(age<=30)
      return 4;

   if(age<=50)
      return 2;

   return 1;
}

//====================================================

int CalculateStrength()
{
   int score=0;

   score+=ScoreAge(BullBOSAge());
   score+=ScoreAge(BearBOSAge());

   score+=ScoreAge(BullCHoCHAge());
   score+=ScoreAge(BearCHoCHAge());

   score+=ScoreAge(BuySweepAge());
   score+=ScoreAge(SellSweepAge());

   score+=ScoreAge(BullOBAge());
   score+=ScoreAge(BearOBAge());

   score+=ScoreAge(BullFVGAge());
   score+=ScoreAge(BearFVGAge());

   score+=MathMin(PatternCounter,20);

   score-=MathMin(FakeBreakCounter*3,20);

   if(score<0)
      score=0;

   if(score>100)
      score=100;

   return score;
}

//====================================================

MemoryQuality CalculateQuality(int strength)
{
   if(PatternCounter==0)
      return MEMORY_EMPTY;

   if(strength>=85)
      return MEMORY_EXCELLENT;

   if(strength>=70)
      return MEMORY_GOOD;

   if(strength>=50)
      return MEMORY_NORMAL;

   return MEMORY_WEAK;
}

//====================================================

public:

void Update()
{
   m_strength=CalculateStrength();

   m_quality=CalculateQuality(m_strength);

   m_ready=
   (
      PatternCounter>=5 &&
      FakeBreakCounter<3 &&
      m_strength>=70
   );

   m_lastUpdate=TimeCurrent();
}


//====================================================
// RAW MEMORY NODES
//====================================================

MemoryNode GetBullBOS()      const { return BullBOS;      }
MemoryNode GetBearBOS()      const { return BearBOS;      }

MemoryNode GetBullCHoCH()    const { return BullCHoCH;    }
MemoryNode GetBearCHoCH()    const { return BearCHoCH;    }

MemoryNode GetBuySweep()     const { return BuySweep;     }
MemoryNode GetSellSweep()    const { return SellSweep;    }

MemoryNode GetBullOB()       const { return BullOB;       }
MemoryNode GetBearOB()       const { return BearOB;       }

MemoryNode GetBullFVG()      const { return BullFVG;      }
MemoryNode GetBearFVG()      const { return BearFVG;      }

//====================================================
// LAST BAR
//====================================================

int LastBullBOS()      const { return BullBOS.Bar;      }
int LastBearBOS()      const { return BearBOS.Bar;      }

int LastBullCHoCH()    const { return BullCHoCH.Bar;    }
int LastBearCHoCH()    const { return BearCHoCH.Bar;    }

int LastBuySweep()     const { return BuySweep.Bar;     }
int LastSellSweep()    const { return SellSweep.Bar;    }

int LastBullOB()       const { return BullOB.Bar;       }
int LastBearOB()       const { return BearOB.Bar;       }

int LastBullFVG()      const { return BullFVG.Bar;      }
int LastBearFVG()      const { return BearFVG.Bar;      }

//====================================================
// LAST PRICE
//====================================================

double LastBullBOSPrice()      const { return BullBOS.Price;      }
double LastBearBOSPrice()      const { return BearBOS.Price;      }

double LastBullCHoCHPrice()    const { return BullCHoCH.Price;    }
double LastBearCHoCHPrice()    const { return BearCHoCH.Price;    }

double LastBuySweepPrice()     const { return BuySweep.Price;     }
double LastSellSweepPrice()    const { return SellSweep.Price;    }

double LastBullOBPrice()       const { return BullOB.Price;       }
double LastBearOBPrice()       const { return BearOB.Price;       }

double LastBullFVGPrice()      const { return BullFVG.Price;      }
double LastBearFVGPrice()      const { return BearFVG.Price;      }

//====================================================
// COUNTERS
//====================================================

int BOSCount()         const { return BOSCounter;        }
int CHoCHCount()       const { return CHoCHCounter;      }
int SweepCount()       const { return SweepCounter;      }
int OBCount()          const { return OBCounter;         }
int FVGCount()         const { return FVGCounter;        }

int PatternCount()     const { return PatternCounter;    }

int FakeBreaks()       const { return FakeBreakCounter;  }

//====================================================
// STATUS
//====================================================

int Strength()         const { return m_strength;        }

MemoryQuality QualityEnum() const
{
   return m_quality;
}

string Quality()
{
   switch(m_quality)
   {
      case MEMORY_EXCELLENT:
         return "EXCELLENT";

      case MEMORY_GOOD:
         return "GOOD";

      case MEMORY_NORMAL:
         return "NORMAL";

      case MEMORY_WEAK:
         return "WEAK";

      default:
         return "EMPTY";
   }
}

bool Ready() const
{
   return m_ready;
}

datetime LastUpdate() const
{
   return m_lastUpdate;
}



};

#endif