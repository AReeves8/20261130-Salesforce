// can grab custom settings at all levels
Cobalt_Ridge_Settings__c orgLevel = Cobalt_Ridge_Settings__c.getOrgDefaults();                      // grab the org value
Cobalt_Ridge_Settings__c profLevel = Cobalt_Ridge_Settings__c.getInstance(UserInfo.getProfileId()); // check profile first, default to org
Cobalt_Ridge_Settings__c userLevel = Cobalt_Ridge_Settings__c.getInstance();                        // user -> profile -> org

System.debug('Org Level: ' + orgLevel.Max_Fee_Waiver__c);
System.debug('Profile Level: ' + profLevel.Max_Fee_Waiver__c);
System.debug('User Level: ' + userLevel.Max_Fee_Waiver__c);