package ma.ac.esi.gameverseacademy.service;

import ma.ac.esi.gameverseacademy.model.Mod;
import ma.ac.esi.gameverseacademy.repository.ModRepository;
import java.util.ArrayList;
import java.util.List;

public class ModService {

    private ModRepository modRepository = new ModRepository();

    // ── Retourne tous les mods ───────────────────────────────────
    public List<Mod> getAllMods() {
        return modRepository.getAllMods();
    }

    // ── Retourne un mod par son ID ───────────────────────────────
    public Mod getModById(int id) {
        return modRepository.getModById(id);
    }

    // ── Recherche par mot-clé ────────────────────────────────────
    public List<Mod> searchMods(String keyword) {
        return modRepository.searchMods(keyword);
    }

    // ── Filtre par catégorie ─────────────────────────────────────
    public List<Mod> getModsByCategory(String category) {
        List<Mod> all      = modRepository.getAllMods();
        List<Mod> filtered = new ArrayList<>();
        for (Mod mod : all) {
            if (mod.getCategory() != null &&
                mod.getCategory().equalsIgnoreCase(category)) {
                filtered.add(mod);
            }
        }
        return filtered;
    }

    // ── Filtre par statut ────────────────────────────────────────
    public List<Mod> getModsByStatus(String status) {
        return modRepository.getModsByStatus(status);
    }

    // ── Ajouter / Soumettre un mod ───────────────────────────────
    public boolean submitMod(Mod mod) {
        if (mod.getTitle() == null || mod.getTitle().trim().isEmpty()) {
            return false;
        }
        return modRepository.addMod(mod);
    }

    // ── Modifier un mod ──────────────────────────────────────────
    public boolean updateMod(Mod mod) {
        if (mod.getTitle() == null || mod.getTitle().trim().isEmpty()) {
            return false;
        }
        return modRepository.updateMod(mod);
    }

    // ── Supprimer un mod ─────────────────────────────────────────
    public boolean deleteMod(int id) {
        return modRepository.deleteMod(id);
    }

    // ── Incrémenter les téléchargements ──────────────────────────
    public boolean incrementDownloads(int id) {
        return modRepository.incrementDownloads(id);
    }

    // ── Nombre total de mods ─────────────────────────────────────
    public int countMods() {
        return modRepository.countMods();
    }
}
