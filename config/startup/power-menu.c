#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define COLOR_FILE "/home/unknowen/.cache/wal/colors"
#define CMD_BUF 512

int main() {
    // Read wal colors
    FILE *fp = fopen(COLOR_FILE, "r");
    if (!fp) {
        perror("fopen (colors)");
        return 1;
    }

    char color0[16], color1[16], color4[16];
    if (!fgets(color0, sizeof(color0), fp) ||
        !fgets(color1, sizeof(color1), fp) ||
        !fgets(color4, sizeof(color4), fp)) {
        fprintf(stderr, "Failed to read colors.\n");
        fclose(fp);
        return 1;
    }
    color0[strcspn(color0, "\n")] = 0;
    color1[strcspn(color1, "\n")] = 0;
    color4[strcspn(color4, "\n")] = 0;
    fclose(fp);

    // Menu options with icons (Nerd Font)
    const char *options = " Poweroff\n Reboot\n󰿅 Exit";

    // Build dmenu command
    char dmenu_cmd[CMD_BUF];
    snprintf(dmenu_cmd, sizeof(dmenu_cmd),
        "echo \"%s\" | dmenu "
        "-fn 'CaskaydiaMonoNerdFontMono-Bold:size=15' "
        "-nb '%s' -nf '%s' -sb '%s' -sf '%s' "
        "-i -p 'Power menu:'",
        options, color0, color1, color4, color0);

    // Run dmenu and get selection
    FILE *menu = popen(dmenu_cmd, "r");
    if (!menu) {
        perror("popen (dmenu)");
        return 1;
    }

    char selection[64];
    if (!fgets(selection, sizeof(selection), menu)) {
        pclose(menu);
        return 0;
    }
    pclose(menu);
    selection[strcspn(selection, "\n")] = 0; // Strip newline

    // Match selection and act
    if (strcmp(selection, " Poweroff") == 0) {
        system("sudo poweroff");
    } else if (strcmp(selection, " Reboot") == 0) {
        system("sudo reboot");
    } else if (strcmp(selection, "󰿅 Exit") == 0 || selection[0] == '\0') {
        return 0;
    } else {
        fprintf(stderr, "Unknown selection: %s\n", selection);
        return 1;
    }

    return 0;
}

