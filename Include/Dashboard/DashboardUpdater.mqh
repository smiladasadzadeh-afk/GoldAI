#ifndef GOLD_DASHBOARD_UPDATER_MQH
#define GOLD_DASHBOARD_UPDATER_MQH

#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardUpdater
{

public:

void Update()
{
   UpdateAccount();

   UpdateBroker();

   UpdateExecution();

   UpdateAI();

   UpdateVPS();

   UpdateConfidence();

   UpdateAuto();
}

private:

   void UpdateAuto()
   {
   }

   void UpdateAI()
   {
   }

   void UpdateAccount()
   {
   }

   void UpdateExecution()
   {
   }

   void UpdateBroker()
   {
   }

   void UpdateVPS()
   {
   }

   void UpdateConfidence()
   {
   }

};

#endif