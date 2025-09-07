%移动导轨函数
%axis：移动哪条导轨，默认0为横向导轨1为纵向导轨
%speed：速度，单位mm/s
%length：移动长度，单位mm
%flg_pause：是否阻塞，若为1则MATLAB会停留在当前函数一段时间，等待移动完成
function[] = amc_mov(axis, speed, length, flg_pause)
    if axis == 'x'
        aid = 0;
    end
    if axis == 'y'
        aid = 1;
    end
    system(['YOUR\PATH\TO\AWRMC.exe ', num2str(aid),' ', num2str(speed),' ', num2str(length)]);%调用命令行执行exe程序
    if flg_pause ~= 0
        pause(abs(length) / speed + 0.5);
        sss;
    end
end