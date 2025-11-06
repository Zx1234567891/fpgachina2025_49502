#ifndef LOGIN_DIALOG_H
#define LOGIN_DIALOG_H

#include <QDialog>
#include <QLineEdit>
#include <QPushButton>
#include <QLabel>
#include <QVBoxLayout>
#include <QHBoxLayout>
#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>
#include <QDebug>
#include <QCryptographicHash>

class LoginDialog : public QDialog
{
    Q_OBJECT

public:
    explicit LoginDialog(QWidget *parent = nullptr);
    ~LoginDialog();

    QString getCurrentUsername() const { return currentUsername; }
    bool isLoggedIn() const { return loggedIn; }

private slots:
    void onLoginClicked();
    void onRegisterClicked();
    void switchToRegister();
    void switchToLogin();

private:
    // UI 组件
    QLineEdit *usernameEdit;
    QLineEdit *passwordEdit;
    QPushButton *loginButton;
    QPushButton *registerButton;
    
    // 布局
    QVBoxLayout *mainLayout;
    QHBoxLayout *buttonLayout;
    
    // 状态
    bool loggedIn;
    QString currentUsername;
    
    // 数据库操作
    bool initDatabase();
    bool createUserTable();
    bool registerUser(const QString &username, const QString &password);
    bool authenticateUser(const QString &username, const QString &password);
    QString hashPassword(const QString &password);
    
    void setupUI();
    void updateUI();
};

#endif // LOGIN_DIALOG_H
