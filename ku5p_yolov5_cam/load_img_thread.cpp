#include "load_img_thread.h"

load_img_thread::load_img_thread(SendImage *sendImage){
    this->sendImage = sendImage;
}

void load_img_thread::run(){
    int x = this->sendImage->getImgCnt();
    // qDebug() << x;
    if(x < 10){
        // qDebug() << x;
        this->sendImage->pushImg();
    }
}
