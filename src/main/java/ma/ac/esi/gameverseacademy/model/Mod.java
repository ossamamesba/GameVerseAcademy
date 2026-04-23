package ma.ac.esi.gameverseacademy.model;

public class Mod {
    private int id;
    private String title;
    private String author;
    private String category;
    private String description;
    private double price;
    private int downloads;
    private String version;
    private String gameTarget;  // le jeu cible (ex: Skyrim, GTA V...)
    private String status;      // "pending", "approved", "rejected"

    public Mod() {}

    public Mod(int id, String title, String author, String category,
               String description, double price, int downloads,
               String version, String gameTarget, String status) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.category = category;
        this.description = description;
        this.price = price;
        this.downloads = downloads;
        this.version = version;
        this.gameTarget = gameTarget;
        this.status = status;
    }

    // --- Getters ---
    public int    getId()          { return id; }
    public String getTitle()       { return title; }
    public String getAuthor()      { return author; }
    public String getCategory()    { return category; }
    public String getDescription() { return description; }
    public double getPrice()       { return price; }
    public int    getDownloads()   { return downloads; }
    public String getVersion()     { return version; }
    public String getGameTarget()  { return gameTarget; }
    public String getStatus()      { return status; }

    // --- Setters ---
    public void setId(int id)                  { this.id = id; }
    public void setTitle(String title)         { this.title = title; }
    public void setAuthor(String author)       { this.author = author; }
    public void setCategory(String category)   { this.category = category; }
    public void setDescription(String desc)    { this.description = desc; }
    public void setPrice(double price)         { this.price = price; }
    public void setDownloads(int downloads)    { this.downloads = downloads; }
    public void setVersion(String version)     { this.version = version; }
    public void setGameTarget(String game)     { this.gameTarget = game; }
    public void setStatus(String status)       { this.status = status; }
}

