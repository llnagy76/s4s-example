################################################################################
# Privilege Manager Profile: demo
#
# This profile permits any user from any host to submit the "id" and "whoami" commands 
# to be executed as the root user on the local host. 
################################################################################

pf_profiledescription= "Permit root access to id and whoami for demo purposes";

# Enable profile
pf_enableprofile= true;

# Enable Keystroke Logging
pf_enablekeystrokelogging= true;

# No authentication required 
pf_enableauthentication= false;

# Apply time restrictions 
pf_enabletimerestrictions= true;

# Only permit execution between 7am and 7pm
pf_restrictionhours= {"7:00","19:00"}; 

# No date restrictions
pf_restrictiondates= {"",""};

# Do not permit user to run remotely using pmrun -h
pf_enableremotecmds= false;

# Run these commands as root user
pf_authuser= "root";

# Run these commands as root's primary group on runhost
pf_authgroup= use_rungroup; 

################################################################################
# Profile Membership
################################################################################
# Allow all users to run these commands
pf_authusers={
ALL
};

#allow session to be requested from any host
pf_authsubmithosts={
ALL,
};

#allow session to run on any host
pf_authrunhosts={
ALL, 
};

# Only permit commands if run from /usr/bin or /bin
pf_authpaths={
"/usr/bin",
"/bin",
};

# permit id with any number of args (or none)
# permit whoami, only if run with no args
pf_authcmds={
"id **",
"whoami",
};
