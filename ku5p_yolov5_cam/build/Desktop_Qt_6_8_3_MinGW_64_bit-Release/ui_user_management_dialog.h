/********************************************************************************
** Form generated from reading UI file 'user_management_dialog.ui'
**
** Created by: Qt User Interface Compiler version 6.8.3
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_USER_MANAGEMENT_DIALOG_H
#define UI_USER_MANAGEMENT_DIALOG_H

#include <QtCore/QVariant>
#include <QtWidgets/QApplication>
#include <QtWidgets/QDialog>

QT_BEGIN_NAMESPACE

class Ui_UserManagementDialog
{
public:

    void setupUi(QDialog *UserManagementDialog)
    {
        if (UserManagementDialog->objectName().isEmpty())
            UserManagementDialog->setObjectName("UserManagementDialog");
        UserManagementDialog->resize(800, 600);

        retranslateUi(UserManagementDialog);

        QMetaObject::connectSlotsByName(UserManagementDialog);
    } // setupUi

    void retranslateUi(QDialog *UserManagementDialog)
    {
        UserManagementDialog->setWindowTitle(QCoreApplication::translate("UserManagementDialog", "\347\224\250\346\210\267\347\256\241\347\220\206", nullptr));
    } // retranslateUi

};

namespace Ui {
    class UserManagementDialog: public Ui_UserManagementDialog {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_USER_MANAGEMENT_DIALOG_H
