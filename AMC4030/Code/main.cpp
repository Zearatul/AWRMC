//#include <libloaderapi.h>
//#include <tchar.h>
#include <Windows.h>
#include "ComInterface.h"
#include <stdio.h>

int main(int argc, char * argv[])
{
	//printf("%d", argc);
	// 与AMC4030建立联系
	COM_API_SetComType(2);
	COM_API_OpenLink(3, 115200);
	if (argc == 1)
	{
		COM_API_StopAll();	//如果没有传入参数，停止一切操作
	}
	if (argc == 4)
	{
		/*传入三个参数，分别为：移动的控制器的ID、速度（单位mm/s）、运动长度（mm）*/
		int aid = atoi(argv[1]);
		float speed = atof(argv[2]);
		float len = atof(argv[3]);
		COM_API_Jog(aid, len, speed);
	}
	return 0;
}
