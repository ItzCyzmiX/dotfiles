-- Look and feel configuration

hl.config({
    general = {
        gaps_in = 8,
        gaps_out = 14,
        border_size = 2,
        extend_border_grab_area = 10,
        resize_on_border = true,
        col = {
            active_border = "rgba(0, 1, 0, 1)",
            inactive_border = "rgba(0, 0, 100, 0.8)",
        },
    },
    group = {
        col = {
            border_active = CACHYGRAY,
            border_inactive = CACHYGRAY,
            border_locked_active = CACHYDBLUE,
            border_locked_inactive = CACHYGRAY,
        },
        groupbar = {
            col = {
                active = CACHYLGREEN,
                inactive = CACHYGRAY,
                locked_active = CACHYDBLUE,
                locked_inactive = CACHYGRAY,
            },
        },
    },
    decoration = {
        dim_special = 0.3,
        rounding = 8,
        active_opacity = 1,
        inactive_opacity = 0.75,
        fullscreen_opacity = 1,
        blur = {
            size = 5,
            passes = 3,

        },
    },
})
