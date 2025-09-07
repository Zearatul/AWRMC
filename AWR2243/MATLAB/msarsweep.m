%一次完整的二维扫描过程
%采用逐行扫描的方式
%每行扫描完返回时不采样
%默认运动方向为远离步进电机，若要反向扫描则把距离设为负数即可

RSTD_DLL_Path = 'T:\\TI\\mmwave_studio_03_00_00_14\\mmWaveStudio\\Clients\\RtttNetClientController\\RtttNetClientAPI.dll';

ErrStatus = Init_RSTD_Connection(RSTD_DLL_Path);
lua_config = '"T:\\TI\\mmwave_studio_03_00_00_14\\mmWaveStudio\\Scripts\\2243_tst.lua"';%到雷达采集路径的路径
adc_path = '"T:\\TI\\mmwave_studio_03_00_00_14\\mmWaveStudio\\PostProc\\data\\adc_data_';%采集到的数据的存储路径，建议每次采集单独建一个文件夹
d0_path = [adc_path, '0000_Raw_0.bin'];%数据格式adc_data_xxxx_Raw_0.bin
d0_path(d0_path == '"') = [];
ystep = 1;%每行之间的间隔，单位mm
vy = 1.0;%竖直方向移动的速度，单位mm，不要太大
yall  = 200;%竖直方向采样总距离，单位mm
xlen = 300;%水平方向采样总距离，单位mm
vx = 60;%水平方向运动速度，单位mm/s
ii = 0;
%正式开始采集
for ycu = 1 : ystep : yall%这里没考虑从下往上扫描，有待后人改进
    fullp = [adc_path, num2str(ii, '%04d'), '.bin"'];%获取当前数据文件名称
    ii = ii + 1;
    RtttNetClientAPI.RtttNetClient.SendCommand(['adc_data_path = ', fullp]);%发送采集指令到雷达
    pause(0.25);
    RtttNetClientAPI.RtttNetClient.SendCommand(['ar1.CaptureCardConfig_StartRecord(', fullp, ', 0)']);
    pause(1);
    RtttNetClientAPI.RtttNetClient.SendCommand('ar1.StartFrame()');
    
    amc_mov('x', vx, xlen, 1);%发送运动指令

    amc_mov('y', vy, ystep, 0);
    pause(0.5);
    amc_mov('x', 150, -xlen, 1);

end
