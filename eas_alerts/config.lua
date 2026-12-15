Config = {}

Config.Command = 'eas'
Config.MenuLanguage = 'en' -- 'en' or 'de'
Config.AlertDurationSeconds = 150
Config.MaximumMessageLength = 500
Config.CooldownSeconds = 15

-- Add agencies and their Qbox job / grade permissions here.
Config.Agencies = {
    {
        id = 'police',
        label = 'Los Santos Police Department',
        jobs = { police = 0 }, -- job name = minimum grade level
    },
    {
        id = 'fire',
        label = 'Fire & Rescue',
        jobs = { ambulance = 0 },
    },
}

-- Circular map zones; tune the centers and radii to your server's map/MLO layout.
Config.Areas = {
    { id = 'city', label = 'Los Santos (All)', labelDe = 'Los Santos (gesamte Stadt)', coords = vec3(215.76, -810.12, 30.73), radius = 4200.0 },
    { id = 'county', label = 'Blaine County (All)', labelDe = 'Blaine County (gesamter Landkreis)', coords = vec3(1690.0, 3585.0, 35.6), radius = 4300.0 },
    { id = 'downtown', label = 'Downtown Los Santos', labelDe = 'Innenstadt von Los Santos', coords = vec3(195.0, -934.0, 30.0), radius = 1500.0 },
    { id = 'vespucci', label = 'Vespucci & Del Perro', labelDe = 'Vespucci & Del Perro', coords = vec3(-1190.0, -1250.0, 4.0), radius = 1700.0 },
    { id = 'rockford', label = 'Rockford Hills', labelDe = 'Rockford Hills', coords = vec3(-830.0, -220.0, 37.0), radius = 1250.0 },
    { id = 'vinewood', label = 'Vinewood', labelDe = 'Vinewood', coords = vec3(650.0, 200.0, 80.0), radius = 1650.0 },
    { id = 'east_ls', label = 'East Los Santos', labelDe = 'Ost-Los Santos', coords = vec3(1120.0, -1450.0, 34.0), radius = 1450.0 },
    { id = 'south_ls', label = 'South Los Santos & Davis', labelDe = 'Süd-Los Santos & Davis', coords = vec3(275.0, -1810.0, 26.0), radius = 1350.0 },
    { id = 'airport_port', label = 'LS Airport & Port', labelDe = 'Flughafen & Hafen von LS', coords = vec3(-1040.0, -2730.0, 13.0), radius = 1550.0 },
    { id = 'sandy_shores', label = 'Sandy Shores', labelDe = 'Sandy Shores', coords = vec3(1840.0, 3680.0, 34.0), radius = 1250.0 },
    { id = 'grapeseed', label = 'Grapeseed', labelDe = 'Grapeseed', coords = vec3(1700.0, 4800.0, 41.0), radius = 1050.0 },
    { id = 'paleto', label = 'Paleto Bay', labelDe = 'Paleto Bay', coords = vec3(-130.0, 6350.0, 31.0), radius = 1200.0 },
    { id = 'zancudo', label = 'Fort Zancudo Military Base', labelDe = 'Militärbasis Fort Zancudo', coords = vec3(-2047.4, 3132.0, 32.8), radius = 900.0 },
}

Config.AlertTypes = {
    { code = 'TOR', label = 'Tornado Warning', labelDe = 'Tornadowarnung' },
    { code = 'SVR', label = 'Severe Weather Warning', labelDe = 'Unwetterwarnung' },
    { code = 'TOE', label = 'Emergency / Evacuation', labelDe = 'Notfall- und Evakuierungswarnung' },
    { code = 'CAE', label = 'Child Abduction Emergency', labelDe = 'Kindesentführungswarnung' },
    { code = 'CEM', label = 'Civil Emergency Message', labelDe = 'Zivile Gefahrenwarnung' },
    { code = 'LEW', label = 'Law Enforcement Warning', labelDe = 'Polizeiliche Warnung' },
    { code = 'RWT', label = 'Required Weekly Test', labelDe = 'Wöchentlicher Systemtest' },
    { code = 'RMT', label = 'Required Monthly Test', labelDe = 'Monatlicher Systemtest' },
}

Config.Audio = {
    enabled = true,
    -- Add the supplied siren file at this path, or change it to another path under web/.
    siren = 'assets/siren.ogg',
    volume = 0.8,
}

Config.Voice = {
    enabled = true,
    rate = 0.80,
    pitch = 0.76,
    volume = 1.0,
    pauseAfterTypeSeconds = 1.5,
    messageRepeatIntervalSeconds = 5.0,
}
Config.Overlay = { title = 'EMERGENCY ALERT SYSTEM', accent = '#f2d13d' }
