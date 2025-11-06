#include "sendimage.h"

SendImage::SendImage() {}

int SendImage::getImgCnt(){
    QMutexLocker locker(&mutex);
    return img_vector.size();
}

void SendImage::pushImg(){
    QMutexLocker locker(&mutex);
    //auto start = std::chrono::high_resolution_clock::now();
    this->img1 = this->capture.clone();
    // qDebug() << 1;
    if(this->img1.empty()){
        return;
    }
    // qDebug() << 2;
    // this->img1 = cv::imread("1.jpg");
    cv::resize(this->img1, this->img2, cv::Size(640, 640));
    this->img2.convertTo(this->img2, -1, 1.0/255/0.0079);
    int srcChannels = this->img2.channels();
    std::vector<cv::Mat> channels(srcChannels);
    cv::split(this->img2, channels);

    for (int i = srcChannels; i < 4; ++i) {
        channels.push_back(cv::Mat(this->img2.size(), this->img2.depth(), cv::Scalar(0)));
    }
    cv::merge(channels, this->img2);
    //emit this->load_img_sucess();
    //auto stop = std::chrono::high_resolution_clock::now();
    //auto duration = std::chrono::duration_cast<std::chrono::microseconds>(stop - start).count();
    //qDebug() << "0 Elapsed time: " << duration / 1000.0 << " ms\n";
    std::vector<cv::Mat> temp = {this->img1, this->img2};
    this->img_vector.push_back(temp);
}

void SendImage::popImg(){
    QMutexLocker locker(&mutex);

    this->img3 = this->img_vector.front().at(0);
    this->img4 = this->img_vector.front().at(1);
    // std::cout << this->img3.cols << " " << this->img3.rows << std::endl;
    // std::cout << this->img4.cols << " " << this->img4.rows << std::endl;
    this->img_vector.erase(this->img_vector.begin());

}
