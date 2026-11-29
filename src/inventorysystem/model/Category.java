package inventorysystem.model;

public class Category {
    private int id;
    private String code;
    private String name;
    private String description;

    public Category() { }

    public Category(int id, String code, String name, String description) {
        this.id = id;
        this.code = code;
        this.name = name;
        this.description = description;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    /** Prefix used to build product codes, e.g. BEV gives BEV-001, BEV-002 ... */
    public String getCode() { return code; }
    public void setCode(String code) { this.code = code; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    @Override
    public String toString() { return name; }
}
