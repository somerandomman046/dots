#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <dirent.h>
#include <time.h>
#include <limits.h>

#define WALLPAPER_DIR "/home/unknowen/Downloads/wallpapers"
#define MAX_FILES 1024
#define CMD_BUF 8192

int has_image_ext(const char *filename) {
    const char *exts[] = {".jpg", ".jpeg", ".png", ".webp"};
    for (int i = 0; i < 4; ++i) {
        if (strcasestr(filename, exts[i])) return 1;
    }
    return 0;
}

int main() {
    char *file_paths[MAX_FILES];
    char *file_names[MAX_FILES];
    int count = 0;

    DIR *dir = opendir(WALLPAPER_DIR);
    if (!dir) {
        perror("opendir");
        return 1;
    }

    struct dirent *entry;
    while ((entry = readdir(dir)) && count < MAX_FILES) {
        if (entry->d_type == DT_REG && has_image_ext(entry->d_name)) {
            char *full_path = malloc(PATH_MAX);
            char *filename = strdup(entry->d_name);
            if (!full_path || !filename) {
                fprintf(stderr, "Memory allocation failed.\n");
                closedir(dir);
                return 1;
            }
            snprintf(full_path, PATH_MAX, "%s/%s", WALLPAPER_DIR, filename);
            file_paths[count] = full_path;
            file_names[count] = filename;
            count++;
        }
    }
    closedir(dir);

    if (count == 0) {
        fprintf(stderr, "No image files found in %s.\n", WALLPAPER_DIR);
        return 1;
    }

    // Load walrs colors for dmenu
    const char *color_file = "/home/unknowen/.cache/wal/colors";
    FILE *color_fp = fopen(color_file, "r");
    if (!color_fp) {
        perror("fopen (colors)");
        return 1;
    }

    char *colors[5]; // 0=bg, 1=fg, 2=cursor, 3=selected bg, 4=selected fg
    for (int i = 0; i < 5; ++i) {
        colors[i] = malloc(16);
        if (!colors[i] || !fgets(colors[i], 16, color_fp)) {
            fprintf(stderr, "Failed to read wal color %d\n", i);
            fclose(color_fp);
            return 1;
        }
        colors[i][strcspn(colors[i], "\n")] = 0; // Strip newline
    }
    fclose(color_fp);

    // Build dmenu input string
    char dmenu_command[CMD_BUF];
    snprintf(dmenu_command, sizeof(dmenu_command), "printf 'Random\\n");
    for (int i = 0; i < count; ++i) {
        strncat(dmenu_command, file_names[i], CMD_BUF - strlen(dmenu_command) - 1);
        strncat(dmenu_command, "\\n", CMD_BUF - strlen(dmenu_command) - 1);
    }
    strncat(dmenu_command,
        "' | dmenu -fn 'CaskaydiaMonoNerdFontMono-Bold:size=15' "
        "-nb '", CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, colors[0], CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, "' -nf '", CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, colors[1], CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, "' -sb '", CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, colors[4], CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, "' -sf '", CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, colors[0], CMD_BUF - strlen(dmenu_command) - 1);
    strncat(dmenu_command, "' -i -l 15 -p 'Select wallpaper:'", CMD_BUF - strlen(dmenu_command) - 1);

    // Run dmenu and get selection
    FILE *fp = popen(dmenu_command, "r");
    if (!fp) {
        perror("popen");
        return 1;
    }

    char selection[PATH_MAX];
    if (!fgets(selection, sizeof(selection), fp)) {
        fprintf(stderr, "No selection.\n");
        pclose(fp);
        return 1;
    }
    pclose(fp);
    selection[strcspn(selection, "\n")] = 0; // Strip newline

    // Determine selected file
    char *selected_file = NULL;
    if (strcmp(selection, "Random") == 0) {
        srand(time(NULL));
        int index = rand() % count;
        selected_file = file_paths[index];
    } else {
        for (int i = 0; i < count; ++i) {
            if (strcmp(file_names[i], selection) == 0) {
                selected_file = file_paths[i];
                break;
            }
        }
    }

    if (!selected_file) {
        fprintf(stderr, "Invalid selection.\n");
        return 1;
    }

    // Apply wallpaper using walrs
    char cmd[CMD_BUF];
    snprintf(cmd, sizeof(cmd), "walrs -i \"%s\"", selected_file);
    system(cmd);

    // Save selected wallpaper path
    FILE *wp_fp = fopen("/home/unknowen/.cache/wallpaper", "w");
    if (wp_fp) {
        fprintf(wp_fp, "%s\n", selected_file);
        fclose(wp_fp);
    } else {
        perror("fopen (save wallpaper)");
    }

    // Run extra color scheme script (if exists)
    system("/home/unknowen/.config/startup/color_scheme");

    // Free all memory
    for (int i = 0; i < count; ++i) {
        free(file_paths[i]);
        free(file_names[i]);
    }

    for (int i = 0; i < 5; ++i) {
        free(colors[i]);
    }

    return 0;
}

