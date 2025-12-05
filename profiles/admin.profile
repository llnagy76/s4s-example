################################################################################
# Privilege Manager Profile:admin 
################################################################################
#
# This profile permits the root user on any host to submit any standard 
# (ie. not a privilege manager shell program) command to be executed as 
# the root user on the local host. 
#
###############################################################################
pf_profiledescription= "Permit full root access";

#Enable this profile
pf_enableprofile= true;

# Enable Keystroke Logging
pf_enablekeystrokelogging= true;

#No authentication required 
pf_enableauthentication= false;

#Apply time restrictions 
pf_enabletimerestrictions= true;

#Only permit between 7am and 7
pf_restrictionhours= {"7:00","19:00"}; 

#No date restrictions
pf_restrictiondates= {"",""};

# Do not permit user to run remotely using pmrun -h
pf_enableremotecmds= false;

# Run these commands as root user
pf_authuser= "root";

# Run these commands as root's primary 
pf_authgroup= use_rungroup;


# group on runhost
###############################################################################
# Profile Membership
###############################################################################
# Only permit root to run these commands
pf_authusers={
"root"
};

# Allow session to be requested from any host
pf_authsubmithosts={ 
ALL,
};

# Allow commands to be run on any hosts
pf_authrunhosts={
ALL,
};
# Allow root to run any command
pf_authcmds={
ALL
};

