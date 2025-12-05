################################################################################
# Privilege Manager Profile: helpdesk
#
# This profile permits any member of the "helpdesk" unix group, on any host, to reset 
# any user's password on the local host, by running the passwd command as root
#
################################################################################
pf_profiledescription= "Permit password change as root ";

# Enable this profile
pf_enableprofile= false;

# Enable keystroke logging
pf_enablekeystrokelogging= true;

# User must authenticate 
pf_enableauthentication= true;

# Enable time restrictions
pf_enabletimerestrictions= true;

# Only permit commands between 7am and 7pm
pf_restrictionhours= {"7:00","19:00"};

# No date restrictions
pf_restrictiondates= {"",""};

# Do not permit to run command remotely using pmrun -h
pf_enableremotecmds= false;

# Run the command as root
pf_authuser= "root";

# Run the command as root's primary group on runhost
pf_authgroup= use_rungroup;

################################################################################
# Profile Membership
################################################################################
# Permit any user in the helpdesk group 
pf_authgroups={
"helpdesk"
};

# Allow session to be requested from any host
pf_authsubmithosts={
ALL,
};

# Allow session to be executed on any host
pf_authrunhosts={
ALL,
};

# Commands can only be executed from /usr/bin 
pf_authpaths={
"/usr/bin",
};

#allow /usr/bin/passwd with a single arg
pf_authcmds={
"/usr/bin/passwd *",
};
