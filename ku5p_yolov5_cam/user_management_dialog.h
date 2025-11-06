#ifndef USER_MANAGEMENT_DIALOG_H
#define USER_MANAGEMENT_DIALOG_H

#include <QDialog>
#include <QTableWidget>
#include <QPushButton>
#include <QVBoxLayout>
#include <QHBoxLayout>
#include <QHeaderView>
#include <QMessageBox>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QSqlError>
#include <QDebug>
#include <QLineEdit>
#include <QLabel>
#include <QDialogButtonBox>
#include <QCryptographicHash>

QT_BEGIN_NAMESPACE
namespace Ui { class UserManagementDialog; }
QT_END_NAMESPACE

class UserManagementDialog : public QDialog
{
    Q_OBJECT

public:
    explicit UserManagementDialog(QWidget *parent = nullptr);
    ~UserManagementDialog();

private slots:
    void refreshUserList();
    void onAddUser();
    void onEditUser();
    void onDeleteUser();
    void onTableSelectionChanged();
    void onAddUserDialog();
    void onEditUserDialog();

private:
    Ui::UserManagementDialog *ui;
    
    // UI 组件
    QTableWidget *userTable;
    QPushButton *addButton;
    QPushButton *editButton;
    QPushButton *deleteButton;
    QPushButton *refreshButton;
    QPushButton *closeButton;
    
    // 布局
    QVBoxLayout *mainLayout;
    QHBoxLayout *buttonLayout;
    
    // 数据库操作
    bool initDatabase();
    void loadUsers();
    bool addUser(const QString &username, const QString &password);
    bool updateUser(int userId, const QString &username, const QString &password);
    bool deleteUser(int userId);
    QString hashPassword(const QString &password);
    
    void setupUI();
    void setupTable();
    void updateButtonStates();
    
    int selectedUserId;
    QString selectedUsername;
};

#endif // USER_MANAGEMENT_DIALOG_H
