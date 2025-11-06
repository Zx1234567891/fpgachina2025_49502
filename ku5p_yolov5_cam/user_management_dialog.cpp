#include "user_management_dialog.h"
#include "ui_user_management_dialog.h"

UserManagementDialog::UserManagementDialog(QWidget *parent)
    : QDialog(parent)
    , ui(new Ui::UserManagementDialog)
    , selectedUserId(-1)
{
    ui->setupUi(this);
    
    // 设置窗口属性
    setWindowTitle("用户管理");
    setFixedSize(800, 600);
    setWindowFlags(Qt::Dialog | Qt::MSWindowsFixedSizeDialogHint);
    
    setupUI();
    initDatabase();
    loadUsers();
}

UserManagementDialog::~UserManagementDialog()
{
    delete ui;
}

void UserManagementDialog::setupUI()
{
    // 创建主布局
    mainLayout = new QVBoxLayout(this);
    mainLayout->setSpacing(10);
    mainLayout->setContentsMargins(20, 20, 20, 20);
    
    // 创建表格
    userTable = new QTableWidget(this);
    setupTable();
    mainLayout->addWidget(userTable);
    
    // 创建按钮布局
    buttonLayout = new QHBoxLayout();
    
    // 添加用户按钮
    addButton = new QPushButton("添加用户", this);
    addButton->setStyleSheet("QPushButton { background-color: #27ae60; color: white; padding: 8px 16px; font-size: 12px; font-weight: bold; border: none; border-radius: 4px; } QPushButton:hover { background-color: #229954; }");
    buttonLayout->addWidget(addButton);
    
    // 编辑用户按钮
    editButton = new QPushButton("编辑", this);
    editButton->setStyleSheet("QPushButton { background-color: #3498db; color: white; padding: 8px 16px; font-size: 12px; font-weight: bold; border: none; border-radius: 4px; } QPushButton:hover { background-color: #2980b9; }");
    editButton->setEnabled(false);
    buttonLayout->addWidget(editButton);
    
    // 删除用户按钮
    deleteButton = new QPushButton("删除", this);
    deleteButton->setStyleSheet("QPushButton { background-color: #e74c3c; color: white; padding: 8px 16px; font-size: 12px; font-weight: bold; border: none; border-radius: 4px; } QPushButton:hover { background-color: #c0392b; }");
    deleteButton->setEnabled(false);
    buttonLayout->addWidget(deleteButton);
    
    // 刷新按钮
    refreshButton = new QPushButton("刷新", this);
    refreshButton->setStyleSheet("QPushButton { background-color: #95a5a6; color: white; padding: 8px 16px; font-size: 12px; font-weight: bold; border: none; border-radius: 4px; } QPushButton:hover { background-color: #7f8c8d; }");
    buttonLayout->addWidget(refreshButton);
    
    // 关闭按钮
    closeButton = new QPushButton("关闭", this);
    closeButton->setStyleSheet("QPushButton { background-color: #34495e; color: white; padding: 8px 16px; font-size: 12px; font-weight: bold; border: none; border-radius: 4px; } QPushButton:hover { background-color: #2c3e50; }");
    buttonLayout->addWidget(closeButton);
    
    mainLayout->addLayout(buttonLayout);
    
    // 连接信号和槽
    connect(addButton, &QPushButton::clicked, this, &UserManagementDialog::onAddUser);
    connect(editButton, &QPushButton::clicked, this, &UserManagementDialog::onEditUser);
    connect(deleteButton, &QPushButton::clicked, this, &UserManagementDialog::onDeleteUser);
    connect(refreshButton, &QPushButton::clicked, this, &UserManagementDialog::refreshUserList);
    connect(closeButton, &QPushButton::clicked, this, &QDialog::accept);
    connect(userTable, &QTableWidget::itemSelectionChanged, this, &UserManagementDialog::onTableSelectionChanged);
}

void UserManagementDialog::setupTable()
{
    // 设置表格列
    QStringList headers;
    headers << "用户ID" << "用户名" << "密码";
    userTable->setColumnCount(3);
    userTable->setHorizontalHeaderLabels(headers);
    
    // 设置表格属性
    userTable->setAlternatingRowColors(true);
    userTable->setSelectionBehavior(QAbstractItemView::SelectRows);
    userTable->setSelectionMode(QAbstractItemView::SingleSelection);
    userTable->setEditTriggers(QAbstractItemView::NoEditTriggers);
    
    // 设置列宽
    userTable->horizontalHeader()->setStretchLastSection(true);
    userTable->setColumnWidth(0, 100);  // 用户ID
    userTable->setColumnWidth(1, 200);  // 用户名
    userTable->setColumnWidth(2, 200);  // 密码
    
    // 设置表格样式
    userTable->setStyleSheet(
        "QTableWidget { "
        "    gridline-color: #d0d0d0; "
        "    background-color: white; "
        "    alternate-background-color: #f8f9fa; "
        "} "
        "QTableWidget::item { "
        "    padding: 8px; "
        "    border-bottom: 1px solid #e0e0e0; "
        "} "
        "QTableWidget::item:selected { "
        "    background-color: #3498db; "
        "    color: white; "
        "} "
        "QHeaderView::section { "
        "    background-color: #34495e; "
        "    color: white; "
        "    padding: 8px; "
        "    font-weight: bold; "
        "    border: none; "
        "}"
    );
}

void UserManagementDialog::onTableSelectionChanged()
{
    updateButtonStates();
}

void UserManagementDialog::updateButtonStates()
{
    QList<QTableWidgetItem*> selectedItems = userTable->selectedItems();
    bool hasSelection = !selectedItems.isEmpty();
    
    editButton->setEnabled(hasSelection);
    deleteButton->setEnabled(hasSelection);
    
    if (hasSelection) {
        int row = selectedItems.first()->row();
        selectedUserId = userTable->item(row, 0)->text().toInt();
        selectedUsername = userTable->item(row, 1)->text();
    } else {
        selectedUserId = -1;
        selectedUsername = "";
    }
}

void UserManagementDialog::refreshUserList()
{
    loadUsers();
}

void UserManagementDialog::onAddUser()
{
    onAddUserDialog();
}

void UserManagementDialog::onEditUser()
{
    if (selectedUserId == -1) {
        QMessageBox::warning(this, "警告", "请先选择要编辑的用户！");
        return;
    }
    onEditUserDialog();
}

void UserManagementDialog::onDeleteUser()
{
    if (selectedUserId == -1) {
        QMessageBox::warning(this, "警告", "请先选择要删除的用户！");
        return;
    }
    
    int ret = QMessageBox::question(this, "确认删除", 
                                   QString("确定要删除用户 '%1' 吗？").arg(selectedUsername),
                                   QMessageBox::Yes | QMessageBox::No);
    
    if (ret == QMessageBox::Yes) {
        if (deleteUser(selectedUserId)) {
            QMessageBox::information(this, "成功", "用户删除成功！");
            loadUsers();
        } else {
            QMessageBox::critical(this, "错误", "删除用户失败！");
        }
    }
}

void UserManagementDialog::onAddUserDialog()
{
    QDialog dialog(this);
    dialog.setWindowTitle("添加用户");
    dialog.setFixedSize(300, 200);
    
    QVBoxLayout *layout = new QVBoxLayout(&dialog);
    
    // 用户名输入
    QLabel *usernameLabel = new QLabel("用户名:", &dialog);
    QLineEdit *usernameEdit = new QLineEdit(&dialog);
    usernameEdit->setPlaceholderText("请输入用户名");
    
    // 密码输入
    QLabel *passwordLabel = new QLabel("密码:", &dialog);
    QLineEdit *passwordEdit = new QLineEdit(&dialog);
    passwordEdit->setPlaceholderText("请输入密码");
    passwordEdit->setEchoMode(QLineEdit::Password);
    
    // 按钮
    QDialogButtonBox *buttonBox = new QDialogButtonBox(QDialogButtonBox::Ok | QDialogButtonBox::Cancel, &dialog);
    
    layout->addWidget(usernameLabel);
    layout->addWidget(usernameEdit);
    layout->addWidget(passwordLabel);
    layout->addWidget(passwordEdit);
    layout->addWidget(buttonBox);
    
    connect(buttonBox, &QDialogButtonBox::accepted, &dialog, &QDialog::accept);
    connect(buttonBox, &QDialogButtonBox::rejected, &dialog, &QDialog::reject);
    
    if (dialog.exec() == QDialog::Accepted) {
        QString username = usernameEdit->text().trimmed();
        QString password = passwordEdit->text();
        
        if (username.isEmpty() || password.isEmpty()) {
            QMessageBox::warning(this, "警告", "用户名和密码不能为空！");
            return;
        }
        
        if (username.length() < 3) {
            QMessageBox::warning(this, "警告", "用户名长度至少3个字符！");
            return;
        }
        
        if (password.length() < 6) {
            QMessageBox::warning(this, "警告", "密码长度至少6个字符！");
            return;
        }
        
        if (addUser(username, password)) {
            QMessageBox::information(this, "成功", "用户添加成功！");
            loadUsers();
        } else {
            QMessageBox::critical(this, "错误", "添加用户失败！用户名可能已存在。");
        }
    }
}

void UserManagementDialog::onEditUserDialog()
{
    QDialog dialog(this);
    dialog.setWindowTitle("编辑用户");
    dialog.setFixedSize(300, 200);
    
    QVBoxLayout *layout = new QVBoxLayout(&dialog);
    
    // 用户名输入
    QLabel *usernameLabel = new QLabel("用户名:", &dialog);
    QLineEdit *usernameEdit = new QLineEdit(&dialog);
    usernameEdit->setText(selectedUsername);
    
    // 密码输入
    QLabel *passwordLabel = new QLabel("密码:", &dialog);
    QLineEdit *passwordEdit = new QLineEdit(&dialog);
    passwordEdit->setPlaceholderText("请输入新密码（留空则不修改）");
    passwordEdit->setEchoMode(QLineEdit::Password);
    
    // 按钮
    QDialogButtonBox *buttonBox = new QDialogButtonBox(QDialogButtonBox::Ok | QDialogButtonBox::Cancel, &dialog);
    
    layout->addWidget(usernameLabel);
    layout->addWidget(usernameEdit);
    layout->addWidget(passwordLabel);
    layout->addWidget(passwordEdit);
    layout->addWidget(buttonBox);
    
    connect(buttonBox, &QDialogButtonBox::accepted, &dialog, &QDialog::accept);
    connect(buttonBox, &QDialogButtonBox::rejected, &dialog, &QDialog::reject);
    
    if (dialog.exec() == QDialog::Accepted) {
        QString username = usernameEdit->text().trimmed();
        QString password = passwordEdit->text();
        
        if (username.isEmpty()) {
            QMessageBox::warning(this, "警告", "用户名不能为空！");
            return;
        }
        
        if (username.length() < 3) {
            QMessageBox::warning(this, "警告", "用户名长度至少3个字符！");
            return;
        }
        
        if (!password.isEmpty() && password.length() < 6) {
            QMessageBox::warning(this, "警告", "密码长度至少6个字符！");
            return;
        }
        
        if (updateUser(selectedUserId, username, password)) {
            QMessageBox::information(this, "成功", "用户信息更新成功！");
            loadUsers();
        } else {
            QMessageBox::critical(this, "错误", "更新用户信息失败！");
        }
    }
}

bool UserManagementDialog::initDatabase()
{
    QSqlDatabase db = QSqlDatabase::addDatabase("QSQLITE");
    db.setDatabaseName("users.db");
    
    if (!db.open()) {
        qDebug() << "无法打开数据库:" << db.lastError().text();
        return false;
    }
    
    return true;
}

void UserManagementDialog::loadUsers()
{
    QSqlQuery query("SELECT id, username, password_hash FROM users ORDER BY id");
    
    userTable->setRowCount(0);
    
    int row = 0;
    while (query.next()) {
        userTable->insertRow(row);
        
        // 用户ID
        userTable->setItem(row, 0, new QTableWidgetItem(query.value(0).toString()));
        
        // 用户名
        userTable->setItem(row, 1, new QTableWidgetItem(query.value(1).toString()));
        
        // 密码（显示为星号）
        userTable->setItem(row, 2, new QTableWidgetItem("******"));
        
        row++;
    }
}

bool UserManagementDialog::addUser(const QString &username, const QString &password)
{
    QSqlQuery query;
    query.prepare("INSERT INTO users (username, password_hash) VALUES (?, ?)");
    query.addBindValue(username);
    query.addBindValue(hashPassword(password));
    
    if (!query.exec()) {
        qDebug() << "添加用户失败:" << query.lastError().text();
        return false;
    }
    
    return true;
}

bool UserManagementDialog::updateUser(int userId, const QString &username, const QString &password)
{
    QSqlQuery query;
    
    if (password.isEmpty()) {
        // 只更新用户名
        query.prepare("UPDATE users SET username = ? WHERE id = ?");
        query.addBindValue(username);
        query.addBindValue(userId);
    } else {
        // 更新用户名和密码
        query.prepare("UPDATE users SET username = ?, password_hash = ? WHERE id = ?");
        query.addBindValue(username);
        query.addBindValue(hashPassword(password));
        query.addBindValue(userId);
    }
    
    if (!query.exec()) {
        qDebug() << "更新用户失败:" << query.lastError().text();
        return false;
    }
    
    return true;
}

bool UserManagementDialog::deleteUser(int userId)
{
    QSqlQuery query;
    query.prepare("DELETE FROM users WHERE id = ?");
    query.addBindValue(userId);
    
    if (!query.exec()) {
        qDebug() << "删除用户失败:" << query.lastError().text();
        return false;
    }
    
    return true;
}

QString UserManagementDialog::hashPassword(const QString &password)
{
    QCryptographicHash hash(QCryptographicHash::Sha256);
    hash.addData(password.toUtf8());
    return hash.result().toHex();
}
