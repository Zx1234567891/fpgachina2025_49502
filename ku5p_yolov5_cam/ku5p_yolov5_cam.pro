QT       += core gui sql

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++17

# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    event_thread.cpp \
    load_img_thread.cpp \
    login_dialog.cpp \
    main.cpp \
    mainwindow.cpp \
    sendimage.cpp \
    start_calc_thread.cpp \
    user_management_dialog.cpp \
    xdma.cpp

HEADERS += \
    event_thread.h \
    load_img_thread.h \
    login_dialog.h \
    mainwindow.h \
    sendimage.h \
    start_calc_thread.h \
    user_management_dialog.h \
    xdma.h \
    xdma_public.h

FORMS += \
    mainwindow.ui \
    user_management_dialog.ui

LIBS += -lSetupAPI

# 路径替换成自己的
INCLUDEPATH+= D:\OpenCV-MinGW-Build-OpenCV-4.5.5-x64\include\
              D:\OpenCV-MinGW-Build-OpenCV-4.5.5-x64\include\opencv\
              D:\OpenCV-MinGW-Build-OpenCV-4.5.5-x64\include\opencv2
LIBS+=D:/OpenCV-MinGW-Build-OpenCV-4.5.5-x64/x64/mingw/bin/libopencv_*.dll

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

RESOURCES += \
    res.qrc
