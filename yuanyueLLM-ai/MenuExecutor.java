import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * 菜单执行工具类
 * 只执行添加会话管理菜单操作
 */
public class MenuExecutor {
    
    // 数据库连接信息
    private static final String URL = "jdbc:mysql://127.0.0.1:3306/ruoyi-ai?useUnicode=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&useSSL=true&serverTimezone=GMT%2B8";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "root";
    
    public static void main(String[] args) {
        MenuExecutor executor = new MenuExecutor();
        
        System.out.println("开始添加会话管理菜单...");
        
        try {
            executor.addConversationMenu();
            System.out.println("✓ 会话管理菜单添加完成！");
        } catch (Exception e) {
            System.err.println("❌ 执行失败: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    /**
     * 添加会话管理菜单
     */
    public void addConversationMenu() {
        String currentTime = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
        
        try (Connection conn = getConnection()) {
            // 首先检查菜单是否已存在
            String checkSql = "SELECT COUNT(*) FROM sys_menu WHERE menu_name = '会话管理' AND parent_id = 1942145283536908289";
            try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                var rs = checkStmt.executeQuery();
                if (rs.next() && rs.getInt(1) > 0) {
                    System.out.println("⚠ 会话管理菜单已存在，跳过创建");
                    return;
                }
            }
            
            conn.setAutoCommit(false); // 开启事务
            
            try {
                // 生成菜单ID
                long mainMenuId = System.currentTimeMillis();
                
                // 添加会话管理主菜单
                String mainMenuSql = "INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark) " +
                    "VALUES (?, '会话管理', 1942145283536908289, 3, 'conversation', 'system/conversation/index', 'C', '0', '0', 'system:conversation:list', 'tabler:messages', 1, ?, 1, ?, '会话管理菜单')";
                
                try (PreparedStatement mainStmt = conn.prepareStatement(mainMenuSql)) {
                    mainStmt.setLong(1, mainMenuId);
                    mainStmt.setString(2, currentTime);
                    mainStmt.setString(3, currentTime);
                    mainStmt.executeUpdate();
                    System.out.println("✓ 会话管理主菜单创建成功 (ID: " + mainMenuId + ")");
                }
                
                // 添加权限菜单
                String[] permissionNames = {"会话查询", "会话详情", "会话删除", "会话导出"};
                String[] permissionCodes = {"system:conversation:query", "system:conversation:detail", 
                                          "system:conversation:remove", "system:conversation:export"};
                
                for (int i = 0; i < permissionNames.length; i++) {
                    long permMenuId = mainMenuId + i + 1;
                    String permSql = "INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark) " +
                        "VALUES (?, ?, ?, ?, '', '', 'F', '0', '0', ?, '#', 1, ?, 1, ?, '')";
                    
                    try (PreparedStatement permStmt = conn.prepareStatement(permSql)) {
                        permStmt.setLong(1, permMenuId);
                        permStmt.setString(2, permissionNames[i]);
                        permStmt.setLong(3, mainMenuId);
                        permStmt.setInt(4, i + 1);
                        permStmt.setString(5, permissionCodes[i]);
                        permStmt.setString(6, currentTime);
                        permStmt.setString(7, currentTime);
                        permStmt.executeUpdate();
                        System.out.println("✓ 权限菜单创建成功: " + permissionNames[i] + " (ID: " + permMenuId + ")");
                    }
                }
                
                conn.commit(); // 提交事务
                System.out.println("✓ 所有菜单创建完成");
                
            } catch (SQLException e) {
                conn.rollback(); // 回滚事务
                throw new RuntimeException("添加菜单失败，已回滚", e);
            }
            
        } catch (SQLException e) {
            throw new RuntimeException("添加会话管理菜单失败", e);
        }
    }
    
    /**
     * 获取数据库连接
     */
    private Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USERNAME, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL驱动未找到", e);
        }
    }
}