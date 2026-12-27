K_DLAE_MAX_CONTACTS = 80

K_DLAE_INCOMMING_CONTACT_PARAM_NAMES = {}
for i = 1, K_DLAE_MAX_CONTACTS do
  K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i] = {
	ID      = string.format("K_DLAE_CONTACT_%02d_ID", i),
	X      = string.format("K_DLAE_CONTACT_%02d_X", i),
	ALT    = string.format("K_DLAE_CONTACT_%02d_ALT", i),
	Z      = string.format("K_DLAE_CONTACT_%02d_Z", i),
	HEADING = string.format("K_DLAE_CONTACT_%02d_HEADING", i),
	CLIMB_ANGLE = string.format("K_DLAE_CONTACT_%02d_CLIMB_ANGLE", i),
	SPEED   = string.format("K_DLAE_CONTACT_%02d_SPEED", i),
	CLIMB_RATE = string.format("K_DLAE_CONTACT_%02d_CLIMB_RATE", i),
	LAST_SEEN = string.format("K_DLAE_CONTACT_%02d_LAST_SEEN", i),
	SIDE    = string.format("K_DLAE_CONTACT_%02d_SIDE", i),
  }
end

K_DLAE_INCOMMING_CONTACT_PARAM_HANDLES = {}
for i = 1, K_DLAE_MAX_CONTACTS do
  K_DLAE_INCOMMING_CONTACT_PARAM_HANDLES[i] = {
    ID      = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].ID),
    X       = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].X),
    ALT     = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].ALT),
    Z       = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].Z),
    HEADING = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].HEADING),
    CLIMB_ANGLE = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].CLIMB_ANGLE),
    SPEED   = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].SPEED),
    CLIMB_RATE = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].CLIMB_RATE),
    LAST_SEEN = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].LAST_SEEN),
    SIDE    = get_param_handle(K_DLAE_INCOMMING_CONTACT_PARAM_NAMES[i].SIDE),
  }
end

K_DLAE_OUTGOING_CONTACT_PARAM_NAMES = {}
for i = 1, K_DLAE_MAX_CONTACTS do
  K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i] = {
	ID      = string.format("K_DLAE_CONTACT_%02d_ID", i),
	X      = string.format("K_DLAE_CONTACT_%02d_X", i),
	ALT    = string.format("K_DLAE_CONTACT_%02d_ALT", i),
	Z      = string.format("K_DLAE_CONTACT_%02d_Z", i),
	HEADING = string.format("K_DLAE_CONTACT_%02d_HEADING", i),
	CLIMB_ANGLE = string.format("K_DLAE_CONTACT_%02d_CLIMB_ANGLE", i),
	SPEED   = string.format("K_DLAE_CONTACT_%02d_SPEED", i),
	CLIMB_RATE = string.format("K_DLAE_CONTACT_%02d_CLIMB_RATE", i),
	LAST_SEEN = string.format("K_DLAE_CONTACT_%02d_LAST_SEEN", i),
	SIDE    = string.format("K_DLAE_CONTACT_%02d_SIDE", i),
  }
end

K_DLAE_OUTGOING_CONTACT_PARAM_HANDLES = {}
for i = 1, K_DLAE_MAX_CONTACTS do
  K_DLAE_OUTGOING_CONTACT_PARAM_HANDLES[i] = {
    ID      = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].ID),
    X       = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].X),
    ALT     = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].ALT),
    Z       = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].Z),
    HEADING = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].HEADING),
    CLIMB_ANGLE = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].CLIMB_ANGLE),
    SPEED   = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].SPEED),
    CLIMB_RATE = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].CLIMB_RATE),
    LAST_SEEN = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].LAST_SEEN),
    SIDE    = get_param_handle(K_DLAE_OUTGOING_CONTACT_PARAM_NAMES[i].SIDE),
  }
end
