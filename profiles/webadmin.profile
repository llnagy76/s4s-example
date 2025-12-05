################################################################################
# Privilege Manager Profile: webadmin
#
# This profile permits any member of the "webadmin" unix group to start and stop the
# apache webserver on the local host.
#
################################################################################
pf_profiledescription= "Permit webserver control";

#Enable this profile
pf_enableprofile= false;

#Enable Keystroke Logging
pf_enablekeystrokelogging= true;

#User must authenticate 
pf_enableauthentication= true;

#Apply time restrictions
pf_enabletimerestrictions= true;

#Only permit between 7am and 7pm
pf_restrictionhours= {"7:00","19:00"};

#No date restrictions
pf_restrictiondates= {"",""};

#User cannot run commands remotely using pmrun -h
pf_enableremotecmds= false;


#Run these commands as root user
pf_authuser= "root";

#Run these commands as root's primary group on runhost
pf_authgroup= use_rungroup;

################################################################################
# Profile Membership
################################################################################
#Permit any user in the webadmin group
pf_authgroups={
"webadmin"
};

#Allow session to be requested from any host
pf_authsubmithosts={
ALL,
};

#Allow session to be executed on any host
pf_authrunhosts={
ALL,
};

#webadmin users can start and stop apache webserver
pf_authcmds={
"/sbin/service httpd start",
"/sbin/service httpd stop"
};
