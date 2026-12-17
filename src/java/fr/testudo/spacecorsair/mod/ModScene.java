package fr.testudo.spacecorsair.mod;

/** Built-in captions also serve the model previews when a scene pack is unavailable. */
final class ModScene {
    final String key, art, faction, name, en, es;
    ModScene(String key, String art, String faction, String name, String en, String es) {
        this.key = key; this.art = art; this.faction = faction;
        this.name = name; this.en = en; this.es = es;
    }
    static final ModScene[] ALL = {
        new ModScene("bloodforge","cap_reaver","reaver","Bloodforge",
            "The Bloodforge has burned hundreds of ships. Its furnace still hungers for glory and blood.",
            "La Bloodforge ha quemado cientos de naves. Su horno sigue sediento de gloria y sangre."),
        new ModScene("leviathan","leviathan","spartan","Leviathan",
            "The last convoy clears the ring. Now the Lance can fire.",
            "El último convoy sale del anillo. Ahora la Lanza puede disparar."),
        new ModScene("throne","crimson_throne","reaver","Crimson Throne",
            "Each distress call brings another ship to feed the Throne.",
            "Cada llamada de auxilio trae otra nave para alimentar al Trono."),
        new ModScene("monolith","monolith","spartan","Monolith",
            "After the broadside, even the swarm falls silent.",
            "Tras la andanada, hasta el enjambre guarda silencio."),
        new ModScene("moth","moth","varn","Nebula Moth",
            "Its drones drift cold among the wrecks until a salvage crew draws near.",
            "Sus drones flotan apagados entre los restos hasta que se acerca un equipo de rescate."),
        new ModScene("imperator","imperator","ironclad","Imperator",
            "Deep in the belt, the harvesters pick up a second heartbeat.",
            "En lo profundo del cinturón, las cosechadoras detectan un segundo latido."),
        new ModScene("bastille","bastille","varn","Bastille",
            "The gate has gone dark. The fortress still stands watch.",
            "El portal se apagó. La fortaleza sigue de guardia."),
        new ModScene("tempest","tempest","ironclad","Tempest",
            "By the time you see the flash, the salvo is already on your hull.",
            "Cuando ves el destello, la descarga ya golpeó tu casco."),
        new ModScene("pillager","secret_reaver","reaver","Pillager's Due",
            "Three knocks on the airlock. The boarding party is inside.",
            "Tres golpes en la esclusa. Los asaltantes ya entraron."),
        new ModScene("wraith","wraith","varn","Wraith",
            "The convoy lost its escort in the mist. Something else took its place.",
            "El convoy perdió a su escolta en la niebla. Algo más ocupó su lugar."),
        new ModScene("mantis","mantis","spartan","Mantis",
            "Two blue scars across the dark mark the last course of a missing patrol.",
            "Dos cicatrices azules en la oscuridad marcan el último rumbo de una patrulla perdida.")
    };
    static final String[] KEYS = {"reaver","spartan","kretari","ironclad","varn","helion","warden"};
    static final String[] EN = {"Crimson Reavers","Spartan Republic","Kre'tari Brood","Ironclad Militia","Varn Syndicate","Helion Combine","Frontier Authority"};
    static final String[] ES = {"Saqueadores Carmesí","República Espartana","Prole Kre'tari","Milicia Ironclad","Sindicato Varn","Combinado Helion","Autoridad Fronteriza"};
    static final int[] TINT = {0xffff625b,0xff64baff,0xffc084ff,0xffffae49,0xff65dbbe,0xffffdc70,0xff8aabff};
    static int index(String faction) {
        for (int i = 0; i < KEYS.length; i++) if (KEYS[i].equals(faction)) return i;
        return -1;
    }
    int tint() { return TINT[index(faction)]; }
    String label() { return (ModLang.spanish() ? ES : EN)[index(faction)] + "   /   " + name; }
    String file() { return "covers/cover_" + key + ".webp"; }
}
