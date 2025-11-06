#include "mainwindow.h"
#include "login_dialog.h"

#include <QApplication>

int main(int argc, char *argv[])
{
    QApplication a(argc, argv);
    
    // 显示登录对话框
    LoginDialog loginDialog;
    if (loginDialog.exec() == QDialog::Accepted) {
        MainWindow w;
        w.setCurrentUser(loginDialog.getCurrentUsername());
        w.show();
        return a.exec();
    }
    
    return 0;
}
