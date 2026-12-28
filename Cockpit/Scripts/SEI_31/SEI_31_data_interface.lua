-- SEI_31 Data Interface
-- Maximum number of contacts for SEI_31
SEI_31_MAX_CONTACTS = 80
-- Contact parameter names for SEI_31
-- This table holds the parameter names for each contact, indexed by contact number.
-- Parameters are used to store values which will be used to render contacts.
SEI_31_CONTACT_PARAM_NAMES = {}
for i = 1, SEI_31_MAX_CONTACTS do
  SEI_31_CONTACT_PARAM_NAMES[i] = {
    NAME     = string.format("SEI_31_CONTACT_%02d", i),
    BEARING  = string.format("SEI_31_CONTACT_%02d_BEARING", i),
    RANGE    = string.format("SEI_31_CONTACT_%02d_RANGE", i),
    ALTITUDE = string.format("SEI_31_CONTACT_%02d_ALTITUDE", i),
    SPEED    = string.format("SEI_31_CONTACT_%02d_SPEED", i),
    HEADING  = string.format("SEI_31_CONTACT_%02d_HEADING", i),
    IFF      = string.format("SEI_31_CONTACT_%02d_IFF", i),
    TARGET_DONOR = string.format("SEI_31_CONTACT_%02d_TARGET_DONOR", i),
    TARGET_ATTACKER = string.format("SEI_31_CONTACT_%02d_TARGET_ATTACKER", i),
    TARGET_NUMBER = string.format("SEI_31_CONTACT_%02d_TARGET_NUMBER", i),
    VISIBLE  = string.format("SEI_31_CONTACT_%02d_VISIBLE", i),
  }
end

SEI_31_CONTACT_PARAM_HANDLES = {}
for i = 1, SEI_31_MAX_CONTACTS do
  SEI_31_CONTACT_PARAM_HANDLES[i] = {
    NAME     = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].NAME),
    BEARING  = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].BEARING),
    RANGE    = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].RANGE),
    ALTITUDE = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].ALTITUDE),
    SPEED    = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].SPEED),
    HEADING  = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].HEADING),
    IFF      = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].IFF),
    TARGET_DONOR = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].TARGET_DONOR),
    TARGET_ATTACKER = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].TARGET_ATTACKER),
    TARGET_NUMBER = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].TARGET_NUMBER),
    VISIBLE  = get_param_handle(SEI_31_CONTACT_PARAM_NAMES[i].VISIBLE),
  }
end
