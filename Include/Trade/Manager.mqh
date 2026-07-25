#ifndef GOLD_MANAGER_MQH
#define GOLD_MANAGER_MQH

#include <Trade/Trade.mqh>

class CManager
{
private:

   CTrade trade;

public:

   void Manage()
   {
      for(int i=PositionsTotal()-1; i>=0; i--)
      {
         ulong ticket = PositionGetTicket(i);

         if(!PositionSelectByTicket(ticket))
            continue;

         ENUM_POSITION_TYPE type =
            (ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE);

         double open =
            PositionGetDouble(POSITION_PRICE_OPEN);

         double current =
            PositionGetDouble(POSITION_PRICE_CURRENT);

         double sl =
            PositionGetDouble(POSITION_SL);

         // BUY
         if(type==POSITION_TYPE_BUY)
         {
            if(current>=open+100*_Point && sl<open)
            {
               trade.PositionModify(ticket,open,0);
            }
         }

         // SELL
         if(type==POSITION_TYPE_SELL)
         {
            if(current<=open-100*_Point &&
               (sl>open || sl==0))
            {
               trade.PositionModify(ticket,open,0);
            }
         }
      }
   }
};

#endif