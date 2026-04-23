package ma.ac.esi.gameverseacademy.repository;

import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ModRepository {

    // ── Helper : hydrate un Mod depuis un ResultSet ──────────────────────────
    private Mod mapRow(ResultSet rs) throws SQLException {
        Mod m = new Mod();
        m.setId(rs.getInt("id"));
        m.setTitle(rs.getString("title"));
        m.setAuthor(rs.getString("author"));
        m.setCategory(rs.getString("category"));
        m.setDescription(rs.getString("description"));
        m.setPrice(rs.getDouble("price"));
        m.setDownloads(rs.getInt("downloads"));
        m.setVersion(rs.getString("version"));
        m.setGameTarget(rs.getString("game_target"));
        m.setStatus(rs.getString("status"));
        return m;
    }

    // ── CREATE ───────────────────────────────────────────────────────────────
    public boolean addMod(Mod mod) {
        String sql = "INSERT INTO mods (title, author, category, description, price, downloads, version, game_target, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, mod.getTitle());
            ps.setString(2, mod.getAuthor());
            ps.setString(3, mod.getCategory());
            ps.setString(4, mod.getDescription());
            ps.setDouble(5, mod.getPrice());
            ps.setInt   (6, 0);
            ps.setString(7, mod.getVersion());
            ps.setString(8, mod.getGameTarget());
            ps.setString(9, mod.getStatus() != null ? mod.getStatus() : "pending");

            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) mod.setId(keys.getInt(1));
            }
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ── READ — tous les mods ─────────────────────────────────────────────────
    public List<Mod> getAllMods() {
        List<Mod> list = new ArrayList<>();
        String sql = "SELECT * FROM mods ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // ── READ — un mod par id ─────────────────────────────────────────────────
    public Mod getModById(int id) {
        String sql = "SELECT * FROM mods WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    // ── READ — recherche par titre ou auteur ─────────────────────────────────
    public List<Mod> searchMods(String keyword) {
        List<Mod> list = new ArrayList<>();
        String sql = "SELECT * FROM mods WHERE LOWER(title) LIKE ? OR LOWER(author) LIKE ? ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String kw = "%" + keyword.toLowerCase() + "%";
            ps.setString(1, kw);
            ps.setString(2, kw);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // ── READ — filtre par catégorie ──────────────────────────────────────────
    public List<Mod> getModsByCategory(String category) {
        List<Mod> list = new ArrayList<>();
        String sql = "SELECT * FROM mods WHERE category = ? ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, category);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // ── READ — filtre par statut ─────────────────────────────────────────────
    public List<Mod> getModsByStatus(String status) {
        List<Mod> list = new ArrayList<>();
        String sql = "SELECT * FROM mods WHERE status = ? ORDER BY id DESC";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // ── UPDATE ───────────────────────────────────────────────────────────────
    public boolean updateMod(Mod mod) {
        String sql = "UPDATE mods SET title=?, author=?, category=?, description=?, "
                   + "price=?, version=?, game_target=?, status=? WHERE id=?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, mod.getTitle());
            ps.setString(2, mod.getAuthor());
            ps.setString(3, mod.getCategory());
            ps.setString(4, mod.getDescription());
            ps.setDouble(5, mod.getPrice());
            ps.setString(6, mod.getVersion());
            ps.setString(7, mod.getGameTarget());
            ps.setString(8, mod.getStatus());
            ps.setInt   (9, mod.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // ── UPDATE — incrémenter downloads ──────────────────────────────────────
    public boolean incrementDownloads(int id) {
        String sql = "UPDATE mods SET downloads = downloads + 1 WHERE id=?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // ── DELETE ───────────────────────────────────────────────────────────────
    public boolean deleteMod(int id) {
        String sql = "DELETE FROM mods WHERE id=?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // ── STATS ────────────────────────────────────────────────────────────────
    public int countMods() {
        String sql = "SELECT COUNT(*) FROM mods";
        try (Connection con = DBUtil.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}