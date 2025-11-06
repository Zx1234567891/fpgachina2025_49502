#include "login_dialog.h"

LoginDialog::LoginDialog(QWidget *parent)
    : QDialog(parent)
    , loggedIn(false)
{
    // 设置窗口属性
    setWindowTitle("登录");
    setWindowFlags(Qt::Dialog | Qt::MSWindowsFixedSizeDialogHint);

    this->setFixedSize(900, 600);
    
    // 设置背景图片
    setStyleSheet("LoginDialog { border-image: url(:/icon/bg_login.jpg); }");
    
    setupUI();
    initDatabase();
}

LoginDialog::~LoginDialog()
{
}

void LoginDialog::setupUI()
{
    // 创建主布局
    mainLayout = new QVBoxLayout(this);
    mainLayout->setSpacing(20);
    mainLayout->setContentsMargins(460, 100, 60, 100);

    QWidget *widget = new QWidget();
    QVBoxLayout *widgetLayout = new QVBoxLayout(widget);
    widgetLayout->setSpacing(20);
    widgetLayout->setContentsMargins(20, 80, 20, 0);
    widget->setStyleSheet("QWidget { background-color: #FFFFFF; }");
    mainLayout->addWidget(widget);

    // 用户名输入框
    usernameEdit = new QLineEdit(this);
    usernameEdit->setPlaceholderText("用户名");
    usernameEdit->setStyleSheet("QLineEdit { padding: 10px; font-size: 14px; border: 2px solid #3498db; border-radius: 5px; background-color: rgba(255,255,255,0.9); }");
    widgetLayout->addWidget(usernameEdit);
    
    // 密码输入框
    passwordEdit = new QLineEdit(this);
    passwordEdit->setPlaceholderText("密码");
    passwordEdit->setEchoMode(QLineEdit::Password);
    passwordEdit->setStyleSheet("QLineEdit { padding: 10px; font-size: 14px; border: 2px solid #3498db; border-radius: 5px; background-color: rgba(255,255,255,0.9); }");
    widgetLayout->addWidget(passwordEdit);
    
    // 登录按钮
    loginButton = new QPushButton("登录", this);
    loginButton->setStyleSheet("QPushButton { background-color: #3498db; color: white; padding: 10px 20px; font-size: 14px; font-weight: bold; border: none; border-radius: 5px; } QPushButton:hover { background-color: #2980b9; }");
    widgetLayout->addWidget(loginButton);
    
    // 注册按钮
    registerButton = new QPushButton("注册账号", this);
    registerButton->setStyleSheet("QPushButton { background-color: #95a5a6; color: white; padding: 10px 20px; font-size: 14px; font-weight: bold; border: none; border-radius: 5px; } QPushButton:hover { background-color: #7f8c8d; }");
    widgetLayout->addWidget(registerButton);

    widgetLayout->addStretch();
    
    updateUI();
}

void LoginDialog::updateUI()
{
    loginButton->setText("登录");
    registerButton->setText("注册账号");
    
    // 重新连接信号
    disconnect(loginButton, &QPushButton::clicked, this, &LoginDialog::onRegisterClicked);
    disconnect(registerButton, &QPushButton::clicked, this, &LoginDialog::switchToLogin);
    
    connect(loginButton, &QPushButton::clicked, this, &LoginDialog::onLoginClicked);
    connect(registerButton, &QPushButton::clicked, this, &LoginDialog::onRegisterClicked);
}

void LoginDialog::onLoginClicked()
{
    QString username = usernameEdit->text().trimmed();
    QString password = passwordEdit->text();
    
    if (username.isEmpty() || password.isEmpty()) {
        QMessageBox::warning(this, "警告", "请输入用户名和密码！");
        return;
    }
    
    if (authenticateUser(username, password)) {
        currentUsername = username;
        loggedIn = true;
        QMessageBox::information(this, "成功", "登录成功！");
        accept();
    } else {
        QMessageBox::critical(this, "错误", "用户名或密码错误！");
    }
}

void LoginDialog::onRegisterClicked()
{
    QString username = usernameEdit->text().trimmed();
    QString password = passwordEdit->text();
    
    if (username.isEmpty() || password.isEmpty()) {
        QMessageBox::warning(this, "警告", "请输入用户名和密码！");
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
    
    if (registerUser(username, password)) {
        QMessageBox::information(this, "成功", "注册成功！请登录。");
        switchToLogin();
    } else {
        QMessageBox::critical(this, "错误", "注册失败！用户名可能已存在。");
    }
}

void LoginDialog::switchToRegister()
{
    usernameEdit->clear();
    passwordEdit->clear();
    updateUI();
}

void LoginDialog::switchToLogin()
{
    usernameEdit->clear();
    passwordEdit->clear();
    updateUI();
}

bool LoginDialog::initDatabase()
{
    QSqlDatabase db = QSqlDatabase::addDatabase("QSQLITE");
    db.setDatabaseName("users.db");
    
    if (!db.open()) {
        qDebug() << "无法打开数据库:" << db.lastError().text();
        return false;
    }
    
    return createUserTable();
}

bool LoginDialog::createUserTable()
{
    QSqlQuery query;
    QString createTableSQL = R"(
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE NOT NULL,
            password_hash TEXT NOT NULL,
            created_at DATETIME DEFAULT CURRENT_TIMESTAMP
        )
    )";
    
    if (!query.exec(createTableSQL)) {
        qDebug() << "创建用户表失败:" << query.lastError().text();
        return false;
    }
    
    return true;
}

bool LoginDialog::registerUser(const QString &username, const QString &password)
{
    QSqlQuery query;
    query.prepare("INSERT INTO users (username, password_hash) VALUES (?, ?)");
    query.addBindValue(username);
    query.addBindValue(hashPassword(password));
    
    if (!query.exec()) {
        qDebug() << "注册用户失败:" << query.lastError().text();
        return false;
    }
    
    return true;
}

bool LoginDialog::authenticateUser(const QString &username, const QString &password)
{
    QSqlQuery query;
    query.prepare("SELECT password_hash FROM users WHERE username = ?");
    query.addBindValue(username);
    
    if (!query.exec()) {
        qDebug() << "查询用户失败:" << query.lastError().text();
        return false;
    }
    
    if (query.next()) {
        QString storedHash = query.value(0).toString();
        QString inputHash = hashPassword(password);
        return storedHash == inputHash;
    }
    
    return false;
}

QString LoginDialog::hashPassword(const QString &password)
{
    QCryptographicHash hash(QCryptographicHash::Sha256);
    hash.addData(password.toUtf8());
    return hash.result().toHex();
}
