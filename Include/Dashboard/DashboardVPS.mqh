#ifndef GOLD_DASHBOARD_VPS_MQH
#define GOLD_DASHBOARD_VPS_MQH

class CDashboardVPS
{

private:

double m_ping;

double m_lastTickDelay;

double m_connectionQuality;

datetime m_lastTick;

datetime m_lastTrade;

bool m_connected;

bool m_serverAlive;

bool m_terminalOnline;

bool m_vpsDetected;

string m_status;

string m_quality;

public:

CDashboardVPS()
{

Reset();

}

void Reset()
{

m_ping=0;

m_lastTickDelay=0;

m_connectionQuality=0;

m_lastTick=0;

m_lastTrade=0;

m_connected=false;

m_serverAlive=false;

m_terminalOnline=false;

m_vpsDetected=false;

m_status="OFFLINE";

m_quality="UNKNOWN";

}

void SetPing(double value){m_ping=value;}

void SetLastTickDelay(double value){m_lastTickDelay=value;}

void SetConnectionQuality(double value){m_connectionQuality=value;}

void SetLastTick(datetime value){m_lastTick=value;}

void SetLastTrade(datetime value){m_lastTrade=value;}

void SetConnected(bool value){m_connected=value;}

void SetServerAlive(bool value){m_serverAlive=value;}

void SetTerminalOnline(bool value){m_terminalOnline=value;}

void SetVPSDetected(bool value){m_vpsDetected=value;}

void SetStatus(string value){m_status=value;}

void SetQuality(string value){m_quality=value;}

double Ping(){return m_ping;}

double LastTickDelay(){return m_lastTickDelay;}

double ConnectionQuality(){return m_connectionQuality;}

datetime LastTick(){return m_lastTick;}

datetime LastTrade(){return m_lastTrade;}

bool Connected(){return m_connected;}

bool ServerAlive(){return m_serverAlive;}

bool TerminalOnline(){return m_terminalOnline;}

bool VPSDetected(){return m_vpsDetected;}

string Status(){return m_status;}

string Quality(){return m_quality;}

};

#endif