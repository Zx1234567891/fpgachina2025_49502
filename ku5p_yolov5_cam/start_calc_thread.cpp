#include "start_calc_thread.h"

start_calc_thread::start_calc_thread(XDMA *xdma, SendImage *sendImg) {
    this->xdma = xdma;
    this->sendImg = sendImg;
}

void start_calc_thread::run(){
    while(this->sendImg->getImgCnt() <= 0){
        usleep(1);
    }
    this->sendImg->popImg();
    // qDebug() << "get img end";
    unsigned char* a = this->sendImg->img4.data;
    xdma->writeData(0x10000000, a, 640 * 640 * 4);
    // qDebug() << "load img end";
    uint32_t data;
    data = 1;
    xdma->writeUser(0xc, &data);
    // qDebug() << "start calc";
}
